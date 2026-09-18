import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../../const/resource.dart';
import '../../../../../core/utils/audio_state/audio_cubit.dart';
import '../../../../../core/utils/audio_state/audio_state.dart';
import '../../../../../core/widgets/app_animations.dart';
import '../../../../../generated/l10n.dart';
import '../../../../languages/data/models/language_model.dart';

class MainAudioWidget extends StatelessWidget {
  final LanguageModel languageModel;

  const MainAudioWidget({
    super.key,
    required this.languageModel,
  });

  String _formatDuration(Duration? duration) {
    if (duration == null) return "00:00";

    String twoDigits(int n) => n.toString().padLeft(2, "0");

    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    return "${twoDigits(minutes)}:${twoDigits(seconds)}";
  }

  void _shareAudio(BuildContext context) {
    if (languageModel.mainAudio == null ||
        languageModel.mainAudio!.isEmpty) {
      return;
    }

    final text =
        '${languageModel.mainAudioTitle ?? "Main Audio"}\n'
        '${languageModel.mainAudioDescription ?? ""}\n\n'
        '${languageModel.mainAudio}';

    Share.share(
      text,
      subject: languageModel.mainAudioTitle,
      sharePositionOrigin: Rect.fromCenter(
        center: Offset(
          MediaQuery.of(context).size.width / 2,
          MediaQuery.of(context).size.height / 2,
        ),
        width: 200,
        height: 200,
      ),
    );
  }

  Widget _buildEmptyAudio(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 28),
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              CupertinoIcons.music_note_2,
              size: 62,
              color: colorScheme.onSurfaceVariant.withOpacity(0.22),
            ),
            Transform.rotate(
              angle: -0.65,
              child: Container(
                width: 74,
                height: 5,
                decoration: BoxDecoration(
                  color: colorScheme.error.withOpacity(0.75),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final audioUrl = languageModel.mainAudio;

    if (audioUrl == null || audioUrl.isEmpty) {
      return SliverToBoxAdapter(
        child: _buildEmptyAudio(context),
      );
    }

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return SliverToBoxAdapter(
      child: BlocBuilder<AudioCubit, AudioState>(
        builder: (context, state) {
          final isCurrentAudio =
              state.currentMediaItem?.id == languageModel.id;

          final isPlaying =
              isCurrentAudio && state.isPlaying;

          final isLoading =
              isCurrentAudio &&
                  (state.processingState == ProcessingState.loading ||
                      state.processingState == ProcessingState.buffering);

          return AnimatedContainer(
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOut,
            margin: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 20,
                  sigmaY: 20,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: colorScheme.surface.withOpacity(0.08),
                    border: Border.all(
                      color: isPlaying
                          ? colorScheme.primary.withOpacity(0.25)
                          : colorScheme.outline.withOpacity(0.12),
                      width: isPlaying ? 1.5 : 1.0,
                    ),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        top: 10,
                        right: 15,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.primary.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: colorScheme.primary.withOpacity(0.18),
                            ),
                          ),
                          child: Icon(
                            Icons.star_rounded,
                            size: 16,
                            color: colorScheme.primary,
                          ),
                        ),
                      ).animateRotate(
                        delay: const Duration(milliseconds: 2000),
                      ),

                      Positioned(
                        top: 10,
                        left: 15,
                        child: Material(
                          color: Colors.transparent,
                          child: IconButton(
                            onPressed: () => _shareAudio(context),
                            icon: Icon(
                              CupertinoIcons.share,
                              color: colorScheme.primary.withOpacity(0.85),
                              size: 26,
                            ),
                          ),
                        ),
                      ),

                      Positioned(
                        top: -10,
                        left: -10,
                        child: IgnorePointer(
                          child: Opacity(
                            opacity: 0.08,
                            child: Image.asset(
                              R.assetsImagesOrnamentPng,
                              width: 170,
                              color: colorScheme.primary,
                            ),
                          ),
                        ),
                      ),

                      Positioned(
                        bottom: -10,
                        right: -10,
                        child: IgnorePointer(
                          child: Transform.rotate(
                            angle: 3.1415926,
                            child: Opacity(
                              opacity: 0.08,
                              child: Image.asset(
                                R.assetsImagesOrnamentPng,
                                width: 170,
                                color: colorScheme.primary,
                              ),
                            ),
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          children: [
                            Column(
                              children: [
                                Text(
                                  languageModel.mainAudioTitle ??
                                      'ما هو الإسلام؟',
                                  style: textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w900,
                                    color: colorScheme.onSurface,
                                    fontSize: 18,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  languageModel.mainAudioDescription ??
                                      'تعريف مختصر وجميل عن الإسلام',
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 16),
                                SizedBox(
                                  height: 30,
                                  child: AnimatedSwitcher(
                                    duration: const Duration(
                                      milliseconds: 300,
                                    ),
                                    child: isPlaying
                                        ? _MiniEqualizer(
                                      key: const ValueKey('playing'),
                                      color: colorScheme.primary,
                                    )
                                        : Icon(
                                      Icons.music_note_rounded,
                                      key: const ValueKey('paused'),
                                      color: colorScheme.outline
                                          .withOpacity(0.5),
                                      size: 32,
                                    ),
                                  ),
                                ),
                              ],
                            ).animateSlideTopToNormal(
                              delay: const Duration(
                                milliseconds: 900,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    final cubit =
                                    context.read<AudioCubit>();

                                    if (isCurrentAudio) {
                                      isPlaying
                                          ? cubit.pause()
                                          : cubit.resume();
                                    } else {
                                      cubit.playAudio(
                                        AudioSource.uri(
                                          Uri.parse(audioUrl),
                                          tag: MediaItem(
                                            id: languageModel.id ??
                                                "audio_id",
                                            album:
                                            languageModel.titleAr ??
                                                "Convey Islam",
                                            title:
                                            languageModel.mainAudioTitle ??
                                                "Audio",
                                            artUri: Uri.parse(
                                              languageModel.imgUrl ?? "",
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                  },
                                  child: Container(
                                    height: 56,
                                    width: 56,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: colorScheme.primary
                                          .withOpacity(0.9),
                                      boxShadow: [
                                        BoxShadow(
                                          color: colorScheme.primary
                                              .withOpacity(0.35),
                                          blurRadius: 12,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                      child: isLoading
                                          ? SizedBox(
                                        height: 22,
                                        width: 22,
                                        child:
                                        CircularProgressIndicator(
                                          color: colorScheme.onPrimary,
                                          strokeWidth: 2.5,
                                        ),
                                      )
                                          : Icon(
                                        isPlaying
                                            ? Icons.pause_rounded
                                            : Icons.play_arrow_rounded,
                                        color:
                                        colorScheme.onPrimary,
                                        size: 30,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    children: [
                                      SliderTheme(
                                        data: SliderTheme.of(context)
                                            .copyWith(
                                          trackHeight: 4.0,
                                          activeTrackColor:
                                          colorScheme.primary,
                                          inactiveTrackColor:
                                          colorScheme.outline
                                              .withOpacity(0.15),
                                          thumbShape:
                                          const RoundSliderThumbShape(
                                            enabledThumbRadius: 6.0,
                                            elevation: 4,
                                          ),
                                          overlayShape:
                                          const RoundSliderOverlayShape(
                                            overlayRadius: 16.0,
                                          ),
                                        ),
                                        child: Slider(
                                          min: 0.0,
                                          max: isCurrentAudio
                                              ? state.duration
                                              .inMilliseconds
                                              .toDouble()
                                              : 1.0,
                                          value: isCurrentAudio
                                              ? state.position
                                              .inMilliseconds
                                              .toDouble()
                                              .clamp(
                                            0.0,
                                            state.duration
                                                .inMilliseconds
                                                .toDouble(),
                                          )
                                              : 0.0,
                                          onChanged: (value) {
                                            if (isCurrentAudio) {
                                              context
                                                  .read<AudioCubit>()
                                                  .seek(
                                                Duration(
                                                  milliseconds:
                                                  value.toInt(),
                                                ),
                                              );
                                            }
                                          },
                                        ),
                                      ),
                                      Padding(
                                        padding:
                                        const EdgeInsets.symmetric(
                                          horizontal: 8.0,
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment
                                              .spaceBetween,
                                          children: [
                                            Text(
                                              isCurrentAudio
                                                  ? _formatDuration(
                                                state.position,
                                              )
                                                  : "00:00",
                                              style: textTheme.labelSmall
                                                  ?.copyWith(
                                                color:
                                                colorScheme.primary,
                                                fontWeight:
                                                FontWeight.bold,
                                                fontFeatures: const [
                                                  FontFeature
                                                      .tabularFigures(),
                                                ],
                                              ),
                                            ),
                                            Text(
                                              isCurrentAudio
                                                  ? _formatDuration(
                                                state.duration,
                                              )
                                                  : "00:00",
                                              style: textTheme.labelSmall
                                                  ?.copyWith(
                                                color: colorScheme
                                                    .onSurfaceVariant,
                                                fontWeight:
                                                FontWeight.w600,
                                                fontFeatures: const [
                                                  FontFeature
                                                      .tabularFigures(),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ).animateRightLeft(
                              delay: const Duration(
                                milliseconds: 1200,
                              ),
                              isFromStart: false,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ).animateZoomInStart();
        },
      ),
    );
  }
}

class _MiniEqualizer extends StatefulWidget {
  final Color color;

  const _MiniEqualizer({
    super.key,
    required this.color,
  });

  @override
  State<_MiniEqualizer> createState() => _MiniEqualizerState();
}

class _MiniEqualizerState extends State<_MiniEqualizer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final List<double> _delays = [
    0.0,
    0.3,
    0.6,
    0.4,
    0.2,
    0.1,
    0.8,
    0.2,
    0.5,
    0.3,
    0.7,
    0.1,
  ];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: List.generate(
        12,
            (index) {
          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final t =
                  (_controller.value + _delays[index]) % 1.0;

              final value =
              t < 0.5 ? t * 2 : (1.0 - t) * 2;

              final height =
                  4.0 + (18.0 * value);

              return Container(
                margin:
                const EdgeInsets.symmetric(horizontal: 2),
                width: 4,
                height: height,
                decoration: BoxDecoration(
                  color: widget.color,
                  borderRadius:
                  BorderRadius.circular(2),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
