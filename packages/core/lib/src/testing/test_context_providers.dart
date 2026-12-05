import 'package:core/core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

List<LocalizationsDelegate> getLocalizationDelegates() {
  return const [
    CoreLocalizations.delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];
}

Widget withLocalizationProvider(
  Widget child, {
  Locale locale = const Locale('hu', 'HU'),
}) {
  return Localizations(
    delegates: getLocalizationDelegates(),
    locale: locale,
    child: child,
  );
}

Widget getAppTestProviders(Widget child) {
  return MultiProvider(
    providers: [
      Provider<AnalyticsService>(create: (_) => LoggingAnalyticsService()),
      Provider<CrashlyticsService>(create: (_) => LoggingCrashlyticsService()),
    ],
    child: child,
  );
}

Widget withAllContextProviders(
  Widget child, {
  Locale locale = const Locale('hu', 'HU'),
}) => withLocalizationProvider(getAppTestProviders(child), locale: locale);








class CoreTestHelper {

  static List<LocalizationsDelegate> getLocalizationDelegates() {
    return const [
      CoreLocalizations.delegate,
      ...GlobalMaterialLocalizations.delegates,
    ];
  }

  static Widget withLocalizationProvider(Widget child, {
    Locale locale = const Locale('hu', 'HU'),
  }) {
    return Localizations(
      delegates: getLocalizationDelegates(),
      locale: locale,
      child: child,
    );
  }

}