import 'package:core/core.dart';
import 'package:social/src/domain/entity/presence_entity.dart';
import 'package:social/src/domain/entity/social_profile_entity.dart';
import 'package:social/src/domain/usecase/show_presence_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../social_mock_definitions.dart';

void main() {
	late MockPresenceRepository presenceRepository;
	late MockSocialAppPort socialAppPort;
	late ShowPresenceUseCase useCase;

	setUp(() {
		presenceRepository = MockPresenceRepository();
		socialAppPort = MockSocialAppPort();
		when(() => socialAppPort.getPresenceRetention()).thenAnswer((_) async => null);
		useCase = ShowPresenceUseCase(
			presenceRepository: presenceRepository,
			socialAppPort: socialAppPort,
		);
	});

	group('ShowPresenceUseCase.getRetention', () {
		test('defaults to 24 hours when not configured', () async {
			expect(await useCase.getRetention(), const Duration(hours: 24));
		});

		test('uses the configured value within 3 to 24 hours', () async {
			when(() => socialAppPort.getPresenceRetention()).thenAnswer((_) async => const Duration(hours: 6));
			expect(await useCase.getRetention(), const Duration(hours: 6));
		});

		test('clamps configured values outside 3 to 24 hours', () async {
			when(() => socialAppPort.getPresenceRetention()).thenAnswer((_) async => const Duration(hours: 1));
			expect(await useCase.getRetention(), const Duration(hours: 3));
			when(() => socialAppPort.getPresenceRetention()).thenAnswer((_) async => const Duration(hours: 48));
			expect(await useCase.getRetention(), const Duration(hours: 24));
		});
	});

	group('ShowPresenceUseCase.execute', () {
		test('creates presence with location and photo blurhash', () async {
			const profileId = 'profile-1';
			final startedAt = DateTime(2026, 1, 10, 7, 30);
			const location = Location(
				name: 'Lisbon',
				latLng: LatLng(latitude: 38.7223, longitude: -9.1393),
				geoHash: 'ez3fh4',
			);
			final expected = PresenceEntity(
				id: profileId,
				profile: SocialProfileEntity(
					id: profileId,
					firstName: 'Ada',
					lastName: 'Lovelace',
					photoBlurhash: 'L5H2EC=PM+yV0g-mq.wG9c010J}I',
					location: location,
				),
				startedAt: startedAt,
				expireAt: startedAt.add(const Duration(hours: 24)),
				location: location,
			);

			when(() => presenceRepository.create(expected)).thenAnswer((_) async {});

			await useCase.execute(
				profileId: profileId,
				firstName: 'Ada',
				lastName: 'Lovelace',
				photoBlurhash: 'L5H2EC=PM+yV0g-mq.wG9c010J}I',
				location: location,
				startedAt: startedAt,
			);

			verify(() => presenceRepository.create(expected)).called(1);
			verifyNoMoreInteractions(presenceRepository);
		});

		test('creates presence with null optional fields and configured retention', () async {
			when(() => socialAppPort.getPresenceRetention()).thenAnswer((_) async => const Duration(hours: 6));
			const profileId = 'profile-2';
			final startedAt = DateTime(2026, 1, 11, 9, 0);
			final expected = PresenceEntity(
				id: profileId,
				profile: const SocialProfileEntity(
					id: profileId,
					firstName: 'Grace',
					lastName: 'Hopper',
					photoBlurhash: null,
					location: null,
				),
				startedAt: startedAt,
				expireAt: startedAt.add(const Duration(hours: 6)),
				location: null,
			);

			when(() => presenceRepository.create(expected)).thenAnswer((_) async {});

			await useCase.execute(
				profileId: profileId,
				firstName: 'Grace',
				lastName: 'Hopper',
				startedAt: startedAt,
			);

			verify(() => presenceRepository.create(expected)).called(1);
			verifyNoMoreInteractions(presenceRepository);
		});

		test('forwards repository create errors', () async {
			const profileId = 'profile-3';
			final startedAt = DateTime(2026, 1, 12, 11, 0);
			final expected = PresenceEntity(
				id: profileId,
				profile: const SocialProfileEntity(
					id: profileId,
					firstName: 'Katherine',
					lastName: 'Johnson',
					photoBlurhash: null,
					location: null,
				),
				startedAt: startedAt,
				expireAt: startedAt.add(const Duration(hours: 24)),
				location: null,
			);
			final error = Exception('create failed');

			when(() => presenceRepository.create(expected)).thenThrow(error);

			expect(
				() => useCase.execute(
					profileId: profileId,
					firstName: 'Katherine',
					lastName: 'Johnson',
					startedAt: startedAt,
				),
				throwsA(same(error)),
			);
		});
	});
}
