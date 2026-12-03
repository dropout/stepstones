import {after, before, beforeEach, test} from "node:test";
import {readFileSync} from "node:fs";
import {
  assertFails,
  assertSucceeds,
  initializeTestEnvironment,
} from "@firebase/rules-unit-testing";
import {
  deleteDoc,
  doc,
  getDoc,
  getDocs,
  collection,
  setDoc,
  Timestamp,
  updateDoc,
  writeBatch,
} from "firebase/firestore";
import {getBytes, ref, uploadBytes} from "firebase/storage";

const rulesDir = new URL("../", import.meta.url);
const chant = {id: "heart-sutra", name: "Heart Sutra", order: 0};
const bytes = new Uint8Array([1, 2, 3]);

let env;
let anonymous;
let user;
let admin;

before(async () => {
  env = await initializeTestEnvironment({
    projectId: "demo-stepstones-rules",
    firestore: {
      rules: readFileSync(new URL("firestore.rules", rulesDir), "utf8"),
    },
    storage: {
      rules: readFileSync(new URL("storage.rules", rulesDir), "utf8"),
    },
  });
  anonymous = env.unauthenticatedContext();
  user = env.authenticatedContext("user-1");
  admin = env.authenticatedContext("admin-1", {admin: true});
});

beforeEach(async () => {
  await env.clearFirestore();
  await env.clearStorage();
  await env.withSecurityRulesDisabled(async (context) => {
    const db = context.firestore();
    await setDoc(doc(db, "chants/seeded"),
      {id: "seeded", name: "Seeded", order: 1, playCount: 5});
    await setDoc(doc(db, "global_stats/all_time/shards/0"),
      {totalSessions: 3});
    await uploadBytes(ref(context.storage(), "chants/seeded/chant.mp3"),
      bytes);
  });
});

after(async () => {
  await env.cleanup();
});

test("chants are readable by signed-in users only", async () => {
  await assertSucceeds(getDoc(doc(user.firestore(), "chants/seeded")));
  await assertFails(getDoc(doc(anonymous.firestore(), "chants/seeded")));
});

test("only admins can create, update and delete chants", async () => {
  const path = `chants/${chant.id}`;
  await assertFails(setDoc(doc(user.firestore(), path), chant));
  await assertFails(
    updateDoc(doc(user.firestore(), "chants/seeded"), {name: "Hacked"}));
  await assertFails(deleteDoc(doc(user.firestore(), "chants/seeded")));

  await assertSucceeds(setDoc(doc(admin.firestore(), path), chant));
  await assertSucceeds(
    updateDoc(doc(admin.firestore(), "chants/seeded"), {name: "Renamed"}));
  await assertSucceeds(deleteDoc(doc(admin.firestore(), "chants/seeded")));
});

test("a false or missing admin claim grants nothing", async () => {
  const notAdmin = env.authenticatedContext("user-2", {admin: false});
  await assertFails(
    setDoc(doc(notAdmin.firestore(), `chants/${chant.id}`), chant));
});

test("admin chant writes cannot touch playCount or mismatch the id",
  async () => {
    const db = admin.firestore();
    await assertFails(
      setDoc(doc(db, `chants/${chant.id}`), {...chant, playCount: 10}));
    await assertFails(updateDoc(doc(db, "chants/seeded"), {playCount: 99}));
    await assertFails(
      setDoc(doc(db, "chants/other-id"), chant));
    await assertFails(updateDoc(doc(db, "chants/seeded"), {id: "renamed"}));
  });

test("global stats are admin read-only", async () => {
  const path = "global_stats/all_time/shards/0";
  await assertSucceeds(getDoc(doc(admin.firestore(), path)));
  await assertFails(getDoc(doc(user.firestore(), path)));
  await assertFails(setDoc(doc(admin.firestore(), path), {totalSessions: 0}));
});

test("the admin claim does not open other users' profiles", async () => {
  await assertFails(getDoc(doc(admin.firestore(), "profiles/user-1")));
  await assertSucceeds(getDoc(doc(user.firestore(), "profiles/user-1")));
});

test("chant assets are readable by users, writable by admins", async () => {
  const path = "chants/seeded/chant.mp3";
  await assertSucceeds(getBytes(ref(user.storage(), path)));
  await assertFails(getBytes(ref(anonymous.storage(), path)));
  await assertFails(uploadBytes(ref(user.storage(), path), bytes));
  await assertSucceeds(uploadBytes(ref(admin.storage(), path), bytes));
});

test("profile storage stays owner-writable", async () => {
  const path = "profiles/user-1/photo.jpg";
  await assertSucceeds(uploadBytes(ref(user.storage(), path), bytes));
  await assertFails(uploadBytes(ref(admin.storage(), path), bytes));
});

const profilePath = "profiles/user-1";
const changesPath = `${profilePath}/sessionStatsChanges`;
const recordPath = `${changesPath}/session-1`;
const record = () => ({
  before: {totalSessions: 1},
  after: {totalSessions: 2},
  appliedAt: Timestamp.now(),
});

async function seedProfileAndRecord() {
  await env.withSecurityRulesDisabled(async (context) => {
    const db = context.firestore();
    await setDoc(doc(db, profilePath), {stats: {totalSessions: 1}});
    await setDoc(doc(db, recordPath), record());
  });
}

test("the owner can create and read stats change records", async () => {
  const db = user.firestore();
  await assertSucceeds(setDoc(doc(db, recordPath), record()));
  await assertSucceeds(getDoc(doc(db, recordPath)));
  await assertSucceeds(getDocs(collection(db, changesPath)));
});

test("stats change records must have the expected shape", async () => {
  const db = user.firestore();
  await assertFails(setDoc(doc(db, recordPath), {...record(), extra: 1}));
  await assertFails(setDoc(doc(db, recordPath),
    {before: {}, after: {}}));
  await assertFails(setDoc(doc(db, recordPath),
    {...record(), appliedAt: "2026-01-01"}));
});

test("stats change records cannot be overwritten, updated or deleted",
  async () => {
    await seedProfileAndRecord();
    const db = user.firestore();
    await assertFails(setDoc(doc(db, recordPath), record()));
    await assertFails(
      updateDoc(doc(db, recordPath), {after: {totalSessions: 3}}));
    await assertFails(deleteDoc(doc(db, recordPath)));
  });

test("other users and signed-out clients cannot touch stats change records",
  async () => {
    await seedProfileAndRecord();
    const other = env.authenticatedContext("user-2").firestore();
    const path = `${changesPath}/session-2`;
    await assertFails(getDoc(doc(other, recordPath)));
    await assertFails(getDocs(collection(other, changesPath)));
    await assertFails(setDoc(doc(other, path), record()));
    await assertFails(getDoc(doc(anonymous.firestore(), recordPath)));
    await assertFails(setDoc(doc(anonymous.firestore(), path), record()));
  });

test("a batch with an existing stats change record is rejected as a whole",
  async () => {
    await seedProfileAndRecord();
    const db = user.firestore();
    const batch = writeBatch(db);
    batch.update(doc(db, profilePath), {"stats.totalSessions": 2});
    batch.set(doc(db, recordPath), record());
    await assertFails(batch.commit());

    await env.withSecurityRulesDisabled(async (context) => {
      const profile = await getDoc(doc(context.firestore(), profilePath));
      if (profile.data().stats.totalSessions !== 1) {
        throw new Error("profile was updated by a rejected batch");
      }
    });
  });

test("a batch with a new stats change record updates the profile",
  async () => {
    await seedProfileAndRecord();
    const db = user.firestore();
    const batch = writeBatch(db);
    batch.update(doc(db, profilePath), {"stats.totalSessions": 2});
    batch.set(doc(db, `${changesPath}/session-2`), record());
    await assertSucceeds(batch.commit());
    const profile = await getDoc(doc(db, profilePath));
    if (profile.data().stats.totalSessions !== 2) {
      throw new Error("profile was not updated by the batch");
    }
  });
