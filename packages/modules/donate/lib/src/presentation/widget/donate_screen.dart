import 'package:donate/l10n/donate_localizations.dart';
import 'package:donate/src/presentation/widget/amount_selector.dart';
import 'package:donate/src/presentation/widget/custom_amount_sheet.dart';
import 'package:core/core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

class DonateScreen extends StatefulWidget {
  const DonateScreen({super.key});

  @override
  State<DonateScreen> createState() => _DonateScreenState();
}

class _DonateScreenState extends State<DonateScreen> {
  late final AmountSelectorController amountSelectorController = AmountSelectorController();
  double selectedAmount = 0.0;
  bool get hasSelectedAmount => (selectedAmount > 0.0);

  void _onAmountChange(double amount) {
    setState(() {
      selectedAmount = amount;
    });
  }

  void _triggerCustomAmountSheet(BuildContext context) {
    // deselect any previously selected amount
    amountSelectorController.clearSelection();

    // show the custom amount input sheet
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      useSafeArea: true,
      backgroundColor: AppColors.backgroundPaper,
      showDragHandle: false,
      builder: (context) => SizedBox(
        height: MediaQuery.of(context).size.height * 0.75,
        child: CustomAmountSheet(
          onAmountSelected: (customAmount) => _onCustomAmountSelected(context, customAmount),
        ),
      ),
    );
  }

  void _onCustomAmountSelected(BuildContext context, double customAmount) {
    context.pop(); // close the custom amount sheet
    _startPaymentProcess(context, customAmount);
  }

  void _startPaymentProcess(BuildContext context, double amount) {
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      backgroundColor: AppColors.backgroundPaper,
      showDragHandle: false,
      builder: (context) => SizedBox(
        height: MediaQuery.of(context).size.height * 0.6,
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(DesignSpec.space16),
                    child: Text(
                      DonateLocalizations.of(context).donatePaymentUnavailable,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: .w600,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
              AppButton.large(
                text: context.coreL10n.close.toUpperCase(),
                onTap: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: CustomAppBar(
        leading: const CustomBackButton(),
      ),
      body: ParchmentBackground(
        seed: DateTime.now().millisecondsSinceEpoch + DonateLocalizations.of(context).donate.hashCode.toDouble(),
        child: Stack(
          fit: StackFit.expand,
          clipBehavior: Clip.none,
          children: [
            buildContentArea(context),
            buildBottomArea(context),
          ],
        ),
      ),
    );
  }

  Widget buildContentArea(BuildContext context) {
    return SingleChildScrollView(
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: DesignSpec.space20),
          child: Column(
            children: [
              Gap.xl(),
              Text(
                DonateLocalizations.of(context).donatePromptTitle(AppInfo.name),
                style: Theme.of(context).textTheme.headlineLarge!.copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              Gap.large(),
              Text(
                DonateLocalizations.of(context).donateBody1(AppInfo.name),
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: .w500,
                ),
                textAlign: TextAlign.center,
              ),
              Gap.small(),
              Text(
                DonateLocalizations.of(context).donateBody2,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: .w500,
                ),
                textAlign: TextAlign.center,
              ),
              Gap.small(),
              Gap.large(),
              AmountSelector(
                controller: amountSelectorController,
                onChange: _onAmountChange,
              ),
              Gap.large(),
              AppButton(
                text: DonateLocalizations.of(context).donateCustomAmount.toUpperCase(),
                onTap: () => _triggerCustomAmountSheet(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildBottomArea(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Stack(
        alignment: AlignmentDirectional.bottomCenter,
        clipBehavior: Clip.none,
        children: [
          // can grab scrollable area underneath
          IgnorePointer(
            child: Container(
              height: 160,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 0.8],
                  colors: [
                    AppColors.backgroundPaper.withValues(alpha: 0.0),
                    AppColors.backgroundPaper,
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: AppButton.large(
              key: const Key('donate_screen_donate_button'),
              onTap: hasSelectedAmount ? () => _startPaymentProcess(context, selectedAmount) : null,
              text: DonateLocalizations.of(context).donate.toUpperCase(),
              bColor: AppColors.crimsonRed,
              fColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
