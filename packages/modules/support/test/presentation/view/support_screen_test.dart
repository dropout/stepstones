import 'package:core/core.dart';
import 'package:support/support.dart';
import 'package:support/src/domain/entity/support_product_entity.dart';
import 'package:support/src/domain/entity/supporter_status_entity.dart';
import 'package:support/src/domain/enum/support_product_kind.dart';
import 'package:support/src/presentation/viewmodel/support_cubit.dart';
import 'package:support/src/presentation/widget/support_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:provider/provider.dart';

import '../../support_mock_definitions.dart';

const _tip = SupportProductEntity(id: 'tip_small', kind: SupportProductKind.tip, priceLabel: '€1.99', price: 1.99);
const _monthly = SupportProductEntity(
  id: 'supporter_monthly',
  kind: SupportProductKind.monthlySubscription,
  priceLabel: '€2.99',
  price: 2.99,
);

void main() {
  late MockSupportCubit cubit;
  late RemoteSettingsCubit remoteSettingsCubit;
  late MockServices services;

  setUp(() {
    cubit = MockSupportCubit();
    services = MockServices();
    when(() => services.hapticsService).thenReturn(MockHapticsService());
    final remoteSettingsService = MockRemoteSettingsService();
    when(() => remoteSettingsService.onRemoteSettingsChanged).thenAnswer((_) => const Stream.empty());
    remoteSettingsCubit = RemoteSettingsCubit(
      initialRemoteSettings: RemoteSettings(),
      remoteSettingsService: remoteSettingsService,
      crashlyticsService: MockCrashlyticsService(),
    );
  });

  tearDown(() => remoteSettingsCubit.close());

  Future<void> pumpScreen(WidgetTester tester, SupportState state) async {
    when(() => cubit.state).thenReturn(state);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: [...CoreTestHelper.getLocalizationDelegates(), SupportLocalizations.delegate],
        supportedLocales: SupportLocalizations.supportedLocales,
        home: Provider<Services>.value(
          value: services,
          child: MultiBlocProvider(
            providers: [
              BlocProvider<SupportCubit>.value(value: cubit),
              BlocProvider<RemoteSettingsCubit>.value(value: remoteSettingsCubit),
            ],
            child: ShaderRenderingScope(enabled: false, child: const SupportScreenContent()),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('shows a loading indicator', (tester) async {
    await pumpScreen(tester, const SupportState.loading());
    expect(find.byType(AppLoadingDisplay), findsOneWidget);
  });

  testWidgets('offers a retry when the store is unavailable', (tester) async {
    when(() => cubit.load()).thenAnswer((_) async {});
    await pumpScreen(tester, const SupportState.unavailable());

    await tester.tap(find.byType(AppButton));

    verify(() => cubit.load()).called(1);
  });

  testWidgets('shows store prices and the subscription terms', (tester) async {
    await pumpScreen(tester, const SupportState.loaded(tips: [_tip], subscription: _monthly));

    expect(find.text('€1.99'), findsOneWidget);
    expect(find.textContaining('€2.99 per month'), findsOneWidget);
    expect(find.byKey(const Key('support_screen_subscribe_button')), findsOneWidget);
    expect(find.byKey(const Key('support_screen_status')), findsNothing);
  });

  testWidgets('lets an active supporter manage the subscription', (tester) async {
    await pumpScreen(
      tester,
      const SupportState.loaded(
        tips: [_tip],
        subscription: _monthly,
        status: SupporterStatusEntity(hasActiveSubscription: true, managementUrl: 'https://example.test'),
      ),
    );

    expect(find.byKey(const Key('support_screen_manage_button')), findsOneWidget);
    expect(find.byKey(const Key('support_screen_subscribe_button')), findsNothing);
    expect(find.text("You're a monthly supporter. Thank you."), findsOneWidget);
  });

  testWidgets('selecting a tip goes through the cubit', (tester) async {
    await pumpScreen(tester, const SupportState.loaded(tips: [_tip]));

    await tester.tap(find.text('€1.99'));

    verify(() => cubit.selectTip('tip_small')).called(1);
  });
}
