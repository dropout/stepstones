import 'dart:async';

import 'package:timer/l10n/timer_localizations.dart';
import 'package:core/core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_soloud/flutter_soloud.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'input_view.dart';
import 'sound_input_play_button.dart';

class const SoundInputCard({
  required final Sound sound,
  required final VoidCallback onTap,
  final bool isPlaying = false,
  final bool showPlayButton = true,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(DesignSpec.borderRadiusMd),
        boxShadow: DesignSpec.defaultBoxShadow,
      ),
      child: Stack(
        fit: .expand,
        children: [
          Column(
            children: [
              Expanded(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(DesignSpec.borderRadiusMd),
                      topRight: Radius.circular(DesignSpec.borderRadiusMd),
                    ),
                    image: DecorationImage(
                      image: AssetImage(sound.imagePath),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: SizedBox.expand(),
                ),
              ),
              SizedBox(
                height: 32,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(DesignSpec.borderRadiusMd),
                      bottomRight: Radius.circular(DesignSpec.borderRadiusMd),
                    ),
                    color: Colors.black,
                  ),
                  child: SizedBox.expand(
                    child: Center(
                      child: Text(
                        sound.getLocalizedName(TimerLocalizations.of(context)),
                        textAlign: TextAlign.center,
                        style: context.theme.textTheme.labelMedium!.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Center(
            child: AnimatedOpacity(
              key: ValueKey('sound_input_play_button_fade_${sound.name}'),
              opacity: showPlayButton ? 1 : 0,
              duration: Durations.short4,
              child: IgnorePointer(
                ignoring: !showPlayButton,
                child: SoundInputPlayButton(
                  sound: sound,
                  isPlaying: isPlaying,
                  onPressed: onTap,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SoundInputView extends StatefulWidget {
  final String title;
  final void Function(Sound sound)? onSelect;
  final Sound? initialValue;

  const SoundInputView({
    this.title = '',
    this.initialValue,
    this.onSelect,
    super.key,
  });

  @override
  State<SoundInputView> createState() => SoundInputViewState();
}

class SoundInputViewState extends State<SoundInputView> with TickerProviderStateMixin {
  late final SimpleAudioService audioService;
  late TabController tabController;
  late PageController _pageController;
  double? _fraction;
  int selectedIndex = 0;
  bool _showPlayButton = true;
  Sound? _previewingSound;
  int _previewRequest = 0;
  late final StreamSubscription<bool> _isPlayingSubscription;

  @override
  void initState() {
    super.initState();
    audioService = SimpleAudioService(
      soloud: SoLoud.instance,
      sources: SoundSourceCache.instance,
    );
    tabController = TabController(length: Sound.values.length, vsync: this);

    if (widget.initialValue != null) {
      final int initialIndex = getEnumIndex(widget.initialValue, Sound.values);
      tabController.index = initialIndex;
      selectedIndex = initialIndex;
    }

    _isPlayingSubscription = audioService.isPlayingStream.listen((isPlaying) {
      if (!isPlaying && mounted && _previewingSound != null) {
        setState(() => _previewingSound = null);
      }
    });
  }

  void _onSelectButtonPress() {
    widget.onSelect?.call(getEnumByIndex(selectedIndex, Sound.values));
    context.hapticsTap();
  }

  void _onIndexChanged(int index) {
    setState(() {
      selectedIndex = index;
      _previewingSound = null;
    });
    _previewRequest++;
    unawaited(audioService.stop());
    tabController.index = index;
    context.services.hapticsService.select();
  }

  void _onInputCardTap(Sound sound) {
    if (_previewingSound == sound) {
      _previewRequest++;
      setState(() => _previewingSound = null);
      unawaited(audioService.stop());
      return;
    }

    final request = ++_previewRequest;
    setState(() => _previewingSound = sound);
    unawaited(_playPreview(sound, request));
  }

  Future<void> _playPreview(Sound sound, int request) async {
    final crashlyticsService = context.services.crashlyticsService;
    try {
      await audioService.play(sound);
    } catch (error, stackTrace) {
      crashlyticsService.recordError(
        exception: error,
        stackTrace: stackTrace,
        reason: 'Failed to play timer sound preview',
      );
      if (mounted && request == _previewRequest) {
        setState(() => _previewingSound = null);
      }
    }
  }

  bool _onPageViewScroll(ScrollNotification notification) {
    if (notification is ScrollStartNotification && _showPlayButton) {
      setState(() => _showPlayButton = false);
    } else if (notification is ScrollEndNotification && !_showPlayButton) {
      setState(() => _showPlayButton = true);
    }

    return false;
  }

  @override
  Widget build(BuildContext context) {
    return InputView(
      title: widget.title,
      actionLabel: TimerLocalizations.of(context).selectActionLabel,
      onSave: _onSelectButtonPress,
      child: buildInputViewContent(context),
    );
  }

  Widget buildInputViewContent(BuildContext context) {
    const double cardAspectRatio = 4 / 3;
    const double cardHeight = 200;

    return LayoutBuilder(
      builder: (context, constraints) {
        final double cardWidth = (cardHeight - 2 * DesignSpec.space8) * cardAspectRatio;
        _ensurePageController(cardWidth / constraints.maxWidth);

        return Column(
          crossAxisAlignment: .stretch,
          children: [
            SizedBox(
              height: cardHeight,
              child: NotificationListener<ScrollNotification>(
                onNotification: _onPageViewScroll,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: Sound.values.length,
                  onPageChanged: _onIndexChanged,
                  itemBuilder: (context, index) {
                    final sound = Sound.values[index];
                    return AnimatedBuilder(
                      animation: _pageController,
                      builder: (context, _) {
                        final double page = _pageController.hasClients
                            ? (_pageController.page ?? selectedIndex.toDouble())
                            : selectedIndex.toDouble();
                        final double scale = (1 - (page - index).abs() * 0.3).clamp(0.7, 1.0);
                        final double angle = (page - index).clamp(-1.0, 1.0) * 0.1;
                        final bool isSettled =
                            (page - index).abs() < 0.001;
                        return Transform.scale(
                          scale: scale,
                          child: Transform.rotate(
                            angle: angle,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: DesignSpec.space8,
                              ),
                              child: SoundInputCard(
                                sound: sound,
                                isPlaying: _previewingSound == sound,
                                showPlayButton:
                                    _showPlayButton && isSettled,
                                onTap: () => _onInputCardTap(sound),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
            SizedBox(
              height: 36,
              child: Center(
                child: SmoothPageIndicator(
                  controller: _pageController,
                  count: Sound.values.length,
                  effect: WormEffect(
                    activeDotColor: Colors.black,
                    dotColor: Colors.black.withValues(alpha: 0.2),
                    dotHeight: 12.0,
                    dotWidth: 12.0,
                  ),
                ),
              ),
            ),
            Gap.large(),
          ],
        );
      },
    );
  }

  // Viewport fraction is fixed per controller, so rebuild it when width changes.
  void _ensurePageController(double fraction) {
    if (_fraction == fraction) return;
    final old = _fraction == null ? null : _pageController;
    _fraction = fraction;
    _pageController = PageController(
      initialPage: selectedIndex,
      viewportFraction: fraction,
    );
    if (old != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
    }
  }

  @override
  void dispose() {
    _isPlayingSubscription.cancel();
    tabController.dispose();
    if (_fraction != null) _pageController.dispose();
    audioService.stop();
    audioService.dispose();
    super.dispose();
  }
}
