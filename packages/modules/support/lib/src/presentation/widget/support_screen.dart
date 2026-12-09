import 'package:core/core.dart';
import 'package:support/l10n/support_localizations.dart';
import 'package:support/src/domain/enum/supporter_level.dart';
import 'package:support/src/presentation/viewmodel/support_cubit.dart';
import 'package:support/src/presentation/widget/amount_selector.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetIt.I.get<SupportCubit>()..load(),
      child: const SupportScreenContent(),
    );
  }
}

class SupportScreenContent extends StatelessWidget {
  const SupportScreenContent({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = SupportLocalizations.of(context);
    return Scaffold(
      key: const Key('support_screen'),
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(leading: const CustomBackButton()),
      body: ParchmentBackground(
        seed: DateTime.now().millisecondsSinceEpoch + l10n.supportTipTitle.hashCode.toDouble(),
        child: BlocConsumer<SupportCubit, SupportState>(
          listenWhen: (previous, current) =>
              current is SupportLoadedState &&
              current.outcome != null &&
              (previous is! SupportLoadedState || previous.outcome != current.outcome),
          listener: (context, state) {
            final outcome = (state as SupportLoadedState).outcome!;
            context.read<SupportCubit>().outcomeShown();
            _showOutcome(context, outcome);
          },
          builder: (context, state) => switch (state) {
            SupportLoadingState() => const AppLoadingDisplay(),
            SupportUnavailableState() => AppMessageDisplay.empty(
              key: const Key('support_screen_unavailable'),
              headline: l10n.supportUnavailableHeadline,
              text: l10n.supportUnavailableText,
              actionText: l10n.supportTryAgain,
              onAction: () => context.read<SupportCubit>().load(),
            ),
            SupportLoadedState() => _SupportLoadedView(state: state),
          },
        ),
      ),
    );
  }

  void _showOutcome(BuildContext context, SupportOutcome outcome) {
    final l10n = SupportLocalizations.of(context);
    final close = context.coreL10n.close;
    void onClose(BuildContext sheetContext) => Navigator.of(sheetContext).pop();

    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      backgroundColor: AppColors.backgroundPaper,
      showDragHandle: false,
      builder: (sheetContext) => SafeArea(
        child: switch (outcome) {
          SupportOutcome.tipThanks => AppMessageDisplay.success(
            headline: l10n.supportThanksHeadline,
            text: l10n.supportTipThanksText(AppInfo.name),
            actionText: close,
            onAction: () => onClose(sheetContext),
            compact: true,
          ),
          SupportOutcome.subscribed => AppMessageDisplay.success(
            headline: l10n.supportThanksHeadline,
            text: l10n.supportSubscribedText,
            actionText: close,
            onAction: () => onClose(sheetContext),
            compact: true,
          ),
          SupportOutcome.restored => AppMessageDisplay.success(
            headline: l10n.supportRestoredHeadline,
            text: l10n.supportRestoredText,
            actionText: close,
            onAction: () => onClose(sheetContext),
            compact: true,
          ),
          SupportOutcome.nothingToRestore => AppMessageDisplay.empty(
            headline: l10n.supportNothingToRestoreHeadline,
            text: l10n.supportNothingToRestoreText,
            actionText: close,
            onAction: () => onClose(sheetContext),
            compact: true,
          ),
          SupportOutcome.pending => AppMessageDisplay.empty(
            headline: l10n.supportPendingHeadline,
            text: l10n.supportPendingText,
            actionText: close,
            onAction: () => onClose(sheetContext),
            compact: true,
          ),
          SupportOutcome.notAllowed => AppMessageDisplay.empty(
            headline: l10n.supportNotAllowedHeadline,
            text: l10n.supportNotAllowedText,
            actionText: close,
            onAction: () => onClose(sheetContext),
            compact: true,
          ),
          SupportOutcome.failed => AppMessageDisplay(
            headline: context.coreL10n.errorHeadline,
            text: context.coreL10n.errorText,
            icon: Icons.error_rounded,
            actionText: close,
            onAction: () => onClose(sheetContext),
            compact: true,
          ),
        },
      ),
    );
  }
}

class _SupportLoadedView extends StatelessWidget {
  final SupportLoadedState state;

  const _SupportLoadedView({required this.state});

  void _openUrl(BuildContext context, String url) {
    context.services.urlLauncher.launchInAppWebView(url);
    context.hapticsTap();
  }

  void _manageSubscription(String url) {
    // The store's subscription page must open in the store app, not a web view.
    launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = SupportLocalizations.of(context);
    final cubit = context.read<SupportCubit>();
    final textTheme = Theme.of(context).textTheme;
    final bodyStyle = textTheme.bodyLarge?.copyWith(fontWeight: .w500);
    final sectionStyle = textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold);
    final remoteSettings = context.read<RemoteSettingsCubit>().state.settings;
    final subscription = state.subscription;
    final managementUrl = state.status.managementUrl;
    final isActiveSupporter = state.status.level == SupporterLevel.activeSupporter;

    final statusText = switch (state.status.level) {
      SupporterLevel.activeSupporter => l10n.supportStatusActive,
      SupporterLevel.pastSupporter => l10n.supportStatusPast(AppInfo.name),
      SupporterLevel.none => null,
    };

    return Stack(
      fit: StackFit.expand,
      clipBehavior: Clip.none,
      children: [
        SingleChildScrollView(
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: DesignSpec.space20),
              child: Column(
                children: [
                  Gap.xl(),
                  Text(
                    l10n.supportTitle(AppInfo.name),
                    style: textTheme.headlineLarge!.copyWith(fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  Gap.large(),
                  Text(l10n.supportBody1(AppInfo.name), style: bodyStyle, textAlign: TextAlign.center),
                  Gap.small(),
                  Text(l10n.supportBody2, style: bodyStyle, textAlign: TextAlign.center),
                  if (statusText != null) ...[
                    Gap.large(),
                    Text(
                      statusText,
                      key: const Key('support_screen_status'),
                      style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ],
                  if (state.tips.isNotEmpty) ...[
                    Gap.xl(),
                    Text(l10n.supportTipTitle, style: sectionStyle, textAlign: TextAlign.center),
                    Gap.medium(),
                    AmountSelector(
                      tips: state.tips,
                      selectedTipId: state.selectedTipId,
                      onSelect: state.isBusy ? null : cubit.selectTip,
                    ),
                  ],
                  if (subscription != null) ...[
                    Gap.xl(),
                    Text(l10n.supportMonthlyTitle, style: sectionStyle, textAlign: TextAlign.center),
                    Gap.medium(),
                    Text(
                      l10n.supportMonthlyTerms(subscription.priceLabel),
                      style: bodyStyle,
                      textAlign: TextAlign.center,
                    ),
                    Gap.medium(),
                    if (isActiveSupporter)
                      AppButton(
                        key: const Key('support_screen_manage_button'),
                        text: l10n.supportManageSubscription.toUpperCase(),
                        onTap: managementUrl == null ? null : () => _manageSubscription(managementUrl),
                      )
                    else
                      AppButton(
                        key: const Key('support_screen_subscribe_button'),
                        text: l10n.supportMonthlyButton.toUpperCase(),
                        onTap: state.isBusy ? null : cubit.subscribe,
                      ),
                  ],
                  Gap.large(),
                  TextButton(
                    key: const Key('support_screen_restore_button'),
                    onPressed: state.isBusy ? null : cubit.restorePurchases,
                    child: Text(l10n.supportRestorePurchases),
                  ),
                  Wrap(
                    alignment: WrapAlignment.center,
                    children: [
                      TextButton(
                        onPressed: () => _openUrl(context, remoteSettings.termsOfServiceUrl),
                        child: Text(l10n.supportTermsOfUse),
                      ),
                      TextButton(
                        onPressed: () => _openUrl(context, remoteSettings.privacyPolicyUrl),
                        child: Text(l10n.supportPrivacyPolicy),
                      ),
                    ],
                  ),
                  BottomAction.spacer(context),
                ],
              ),
            ),
          ),
        ),
        if (state.tips.isNotEmpty)
          BottomAction(
            scrimColor: AppColors.backgroundPaper,
            child: AppButton.large(
              key: const Key('support_screen_tip_button'),
              onTap: state.selectedTipId != null && !state.isBusy ? cubit.purchaseSelectedTip : null,
              text: l10n.supportTipButton.toUpperCase(),
              bColor: AppColors.crimsonRed,
              fColor: Colors.white,
            ),
          ),
      ],
    );
  }
}
