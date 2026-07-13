import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:share_plus/share_plus.dart'; // ← Add this import

import '../../../../../core/utils/audio_state/audio_cubit.dart';
import '../../../../../core/utils/audio_state/audio_state.dart';
import '../../../data/models/audio_model.dart';

class AudioWidget extends StatelessWidget {
  final AudioModel audioModel;
  final String? flagUrl;

  const AudioWidget({super.key, required this.audioModel, required this.flagUrl});

  String _formatDuration(Duration? duration) {
    if (duration == null) return "00:00";
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    int hours = duration.inHours;
    int minutes = duration.inMinutes.remainder(60);
    int seconds = duration.inSeconds.remainder(60);
    if (hours > 0) {
      return "${twoDigits(hours)}:${twoDigits(minutes)}:${twoDigits(seconds)}";
    }
    return "${twoDigits(minutes)}:${twoDigits(seconds)}";
  }

  void _shareAudio(BuildContext context) {
    if (audioModel.url == null || audioModel.url!.isEmpty) return;

    final text = '${audioModel.title ?? "Audio"}\n'
        '${audioModel.description ?? ""}\n\n'
        '${audioModel.url}';

    Share.share(
      text,
      subject: audioModel.title,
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

  @override
  Widget build(BuildContext context) {
    final audioUrl = audioModel.url;
    if (audioUrl == null || audioUrl.isEmpty) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return BlocBuilder<AudioCubit, AudioState>(
      buildWhen: (prev, curr) {
        final wasCurrent = prev.currentMediaItem?.id == audioModel.id;
        final isNowCurrent = curr.currentMediaItem?.id == audioModel.id;
        if (wasCurrent != isNowCurrent) return true;
        if (isNowCurrent) {
          return prev.isPlaying != curr.isPlaying ||
              prev.processingState != curr.processingState ||
              prev.position != curr.position ||
              prev.duration != curr.duration;
        }
        return false;
      },
      builder: (context, state) {
        final isCurrentAudio = state.currentMediaItem?.id == audioModel.id;
        final isPlaying = isCurrentAudio && state.isPlaying;
        final isLoading = isCurrentAudio &&
            (state.processingState == ProcessingState.loading ||
                state.processingState == ProcessingState.buffering);

        final duration = isCurrentAudio ? state.duration.inMilliseconds.toDouble() : 0.0;
        final position = isCurrentAudio ? state.position.inMilliseconds.toDouble() : 0.0;
        final maxSliderValue = duration > 0 ? duration : 1.0;
        final currentSliderValue = (position > 0 && position <= maxSliderValue) ? position : 0.0;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOutQuart,
          margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          padding: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isPlaying
                  ? colorScheme.primary.withOpacity(0.6)
                  : colorScheme.outlineVariant.withOpacity(0.3),
              width: isPlaying ? 1.5 : 1.0,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        transitionBuilder: (child, animation) => ScaleTransition(
                          scale: animation,
                          child: FadeTransition(opacity: animation, child: child),
                        ),
                        child: isPlaying
                            ? _MiniEqualizer(
                          key: const ValueKey('playing'),
                          color: colorScheme.primary,
                        )
                            : Icon(
                          Icons.audiotrack_rounded,
                          key: const ValueKey('paused'),
                          color: colorScheme.primary.withOpacity(0.5),
                          size: 24,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          audioModel.title ?? '',
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colorScheme.onSurface,
                            letterSpacing: 0.2,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          audioModel.description ?? '',
                          style: textTheme.labelSmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  // Share Button
                  IconButton(
                    onPressed: () => _shareAudio(context),
                    icon: Icon(
                      CupertinoIcons.share,
                      color: colorScheme.primary.withOpacity(0.8),
                      size: 22,
                    ),
                    tooltip: 'Share',
                  ),
                ],
              ),
              const SizedBox(height: 7),
              Row(
                children: [
                  Material(
                    color: isPlaying ? colorScheme.primary : colorScheme.secondaryContainer,
                    shape: const CircleBorder(),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () {
                        final cubit = context.read<AudioCubit>();
                        if (isCurrentAudio) {
                          if (isPlaying) {
                            cubit.pause();
                          } else {
                            cubit.resume();
                          }
                        } else {
                          final audioSource = AudioSource.uri(
                            Uri.parse(audioUrl),
                            tag: MediaItem(
                              id: audioModel.id ?? "audio_id_${DateTime.now().millisecondsSinceEpoch}",
                              album: "Convey Islam",
                              title: audioModel.title ?? "Audio",
                              artUri: Uri.parse(flagUrl ?? ""),
                            ),
                          );
                          cubit.playAudio(audioSource);
                        }
                      },
                      child: SizedBox(
                        height: 42,
                        width: 42,
                        child: Center(
                          child: isLoading
                              ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: isPlaying ? colorScheme.onPrimary : colorScheme.onSecondaryContainer,
                              strokeWidth: 2.5,
                            ),
                          )
                              : AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            transitionBuilder: (child, animation) => RotationTransition(
                              turns: Tween<double>(begin: 0.8, end: 1.0).animate(animation),
                              child: ScaleTransition(scale: animation, child: child),
                            ),
                            child: Icon(
                              isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                              key: ValueKey<bool>(isPlaying),
                              size: 26,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            trackHeight: 3.0,
                            activeTrackColor: colorScheme.primary,
                            inactiveTrackColor: colorScheme.surfaceContainerHighest,
                            thumbColor: colorScheme.primary,
                            overlayColor: colorScheme.primary.withOpacity(0.15),
                            trackShape: const RoundedRectSliderTrackShape(),
                            thumbShape: const RoundSliderThumbShape(
                              enabledThumbRadius: 5.0,
                              elevation: 2,
                            ),
                            overlayShape: const RoundSliderOverlayShape(overlayRadius: 14.0),
                          ),
                          child: Slider(
                            min: 0.0,
                            max: maxSliderValue,
                            value: currentSliderValue,
                            onChanged: isCurrentAudio
                                ? (value) {
                              context.read<AudioCubit>().seek(Duration(milliseconds: value.toInt()));
                            }
                                : null,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                isCurrentAudio ? _formatDuration(state.position) : "00:00",
                                style: textTheme.labelSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: colorScheme.primary,
                                  fontSize: 10,
                                  fontFeatures: const [FontFeature.tabularFigures()],
                                ),
                              ),
                              Text(
                                isCurrentAudio ? _formatDuration(state.duration) : "00:00",
                                style: textTheme.labelSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: colorScheme.onSurfaceVariant,
                                  fontSize: 10,
                                  fontFeatures: const [FontFeature.tabularFigures()],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

// _MiniEqualizer remains the same
class _MiniEqualizer extends StatefulWidget {
  final Color color;

  const _MiniEqualizer({super.key, required this.color});

  @override
  State<_MiniEqualizer> createState() => _MiniEqualizerState();
}

class _MiniEqualizerState extends State<_MiniEqualizer> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<double> _delays = [0.0, 0.3, 0.6, 0.1];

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
      children: List.generate(4, (index) {
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final t = (_controller.value + _delays[index]) % 1.0;
            final value = t < 0.5 ? t * 2 : (1.0 - t) * 2;
            final height = 4.0 + (12.0 * value);
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 1.5),
              width: 3,
              height: height,
              decoration: BoxDecoration(
                color: widget.color,
                borderRadius: BorderRadius.circular(2),
              ),
            );
          },
        );
      }),
    );
  }
}