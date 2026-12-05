import admin from "firebase-admin";
import readline from "node:readline";

const PASSWORD_ENV = "STEPSTONES_NEW_PASSWORD";
// Firebase Auth rejects shorter passwords.
const MIN_PASSWORD_LENGTH = 6;

function printUsageAndExit(message) {
	console.error(message);
	console.error(
		"Usage: node src/set_user_password.mjs --project=<firebase-project-id> (--email=<email>|--uid=<uid>) (--confirm|--dry-run)",
	);
	console.error(
		`The password is read from ${PASSWORD_ENV} or prompted for; it is never taken as an argument.`,
	);
	process.exit(1);
}

function parseCliArgs(argv) {
	const options = {
		project: "",
		email: "",
		uid: "",
		dryRun: false,
		confirm: false,
	};

	for (let index = 0; index < argv.length; index += 1) {
		const arg = argv[index];

		if (arg === "--dry-run") {
			options.dryRun = true;
			continue;
		}
		if (arg === "--confirm") {
			options.confirm = true;
			continue;
		}

		const readValue = (key) => {
			if (arg === `--${key}` && argv[index + 1]) {
				index += 1;
				return argv[index];
			}
			if (arg.startsWith(`--${key}=`)) {
				return arg.slice(`--${key}=`.length);
			}
			return null;
		};

		let matched = false;
		for (const key of ["project", "email", "uid"]) {
			const value = readValue(key);
			if (value !== null) {
				options[key] = value.trim();
				matched = true;
				break;
			}
		}
		if (!matched) {
			printUsageAndExit(`Unknown argument: ${arg}`);
		}
	}

	if (!options.confirm && !options.dryRun) {
		printUsageAndExit("Pass --confirm to write, or --dry-run to preview.");
	}
	if (options.confirm && options.dryRun) {
		printUsageAndExit("Use only one of --confirm or --dry-run.");
	}
	if (!options.project) {
		printUsageAndExit("Missing required argument: --project");
	}
	if (Boolean(options.email) === Boolean(options.uid)) {
		printUsageAndExit("Pass exactly one of --email or --uid.");
	}

	return options;
}

function initFirebase(projectId) {
	const serviceAccountEnv = process.env.FIREBASE_SERVICE_ACCOUNT;
	if (serviceAccountEnv) {
		const serviceAccount = JSON.parse(serviceAccountEnv);
		return admin.initializeApp({
			credential: admin.credential.cert({
				projectId: serviceAccount.project_id,
				clientEmail: serviceAccount.client_email,
				privateKey: serviceAccount.private_key.replace(/\\n/g, "\n"),
			}),
			projectId,
		});
	}

	// Use Application Default Credentials if service account JSON is not supplied.
	return admin.initializeApp({projectId});
}

function promptHidden(question) {
	if (!process.stdin.isTTY) {
		printUsageAndExit(`No TTY to prompt on; set ${PASSWORD_ENV} instead.`);
	}

	return new Promise((resolve) => {
		const rl = readline.createInterface({
			input: process.stdin,
			output: process.stdout,
			terminal: true,
		});
		// Suppress echo of typed characters; only the prompt itself is written.
		rl._writeToOutput = (text) => {
			if (text.includes(question)) {
				process.stdout.write(question);
			}
		};
		rl.question(question, (answer) => {
			rl.close();
			process.stdout.write("\n");
			resolve(answer);
		});
	});
}

async function readPassword() {
	const fromEnv = process.env[PASSWORD_ENV];
	if (fromEnv) {
		return fromEnv;
	}

	const password = await promptHidden("New password: ");
	const repeated = await promptHidden("Repeat password: ");
	if (password !== repeated) {
		printUsageAndExit("Passwords do not match.");
	}
	return password;
}

async function main() {
	const options = parseCliArgs(process.argv.slice(2));
	const auth = admin.auth(initFirebase(options.project));

	const user = options.email ?
		await auth.getUserByEmail(options.email) :
		await auth.getUser(options.uid);

	const hasPasswordProvider = user.providerData.some(
		(provider) => provider.providerId === "password",
	);

	console.log(`Project: ${options.project}`);
	console.log(`User: ${user.uid} (${user.email ?? "no email"})`);
	console.log(`Has password sign-in: ${hasPasswordProvider}`);

	if (options.dryRun) {
		console.log("Dry-run: would set a new password for this user.");
		if (!hasPasswordProvider) {
			console.log("Note: this also links email/password sign-in to the account.");
		}
		return;
	}

	const password = await readPassword();
	if (password.length < MIN_PASSWORD_LENGTH) {
		printUsageAndExit(`Password must be at least ${MIN_PASSWORD_LENGTH} characters.`);
	}

	await auth.updateUser(user.uid, {password});
	console.log("Done: password updated.");
}

main().catch((error) => {
	console.error("Failed to set user password");
	console.error(error);
	process.exit(1);
});
