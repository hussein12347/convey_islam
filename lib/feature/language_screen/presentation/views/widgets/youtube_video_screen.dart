import 'package:flutter/material.dart';
import 'package:omni_video_player/omni_video_player.dart';
import 'package:share_plus/share_plus.dart';

import '../../../data/models/youtube_model.dart';

class YoutubeVideoScreen extends StatefulWidget {
  final YoutubeModel youtubeModel;

  const YoutubeVideoScreen({
    super.key,
    required this.youtubeModel,
  });

  @override
  State<YoutubeVideoScreen> createState() => _YoutubeVideoScreenState();
}

class _YoutubeVideoScreenState extends State<YoutubeVideoScreen> {
  OmniPlaybackController? _controller;
  late final Uri? _videoUri;

  @override
  void initState() {
    super.initState();
    _videoUri = Uri.tryParse(widget.youtubeModel.url ?? '');
  }

  void _onUpdate() {
    if (mounted) setState(() {});
  }

  Future<void> _shareVideo() async {
    final title = widget.youtubeModel.title ?? 'فيديو يوتيوب';
    final url = widget.youtubeModel.url ?? '';

    await Share.share(
      '$title\n\n$url',
      subject: title,
    );
  }

  @override
  void dispose() {
    _controller?.removeListener(_onUpdate);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    final title = widget.youtubeModel.title ?? 'Video Title';
    final description = widget.youtubeModel.description ?? 'Video Description';

    if (_videoUri == null) {
      return Scaffold(
        body: Center(
          child: Text('Invalid video URL', style: textTheme.bodyLarge),
        ),
      );
    }

    return Scaffold(
      backgroundColor: colorScheme.background,
      appBar: AppBar(
        title: Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        elevation: 0.5,
        actions: [
          IconButton(
            icon: const Icon(Icons.share_rounded, size: 24),
            onPressed: _shareVideo,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Video Player - Fixed Aspect Ratio
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Container(
                color: Colors.black,
                child: OmniVideoPlayer(
                  configuration: VideoPlayerConfiguration(
                    videoSourceConfiguration: VideoSourceConfiguration.youtube(
                      videoUrl: _videoUri!,
                      forceYoutubeWebViewOnly: false,
                      availableQualities: const [
                        OmniVideoQuality.high1080,
                        OmniVideoQuality.high720,
                        OmniVideoQuality.medium480,
                      ],
                    ).copyWith(
                      autoPlay: true,
                      allowSeeking: true,
                      availablePlaybackSpeed: const [0.5, 1.0, 1.5, 2.0],
                    ),
                    playerUIVisibilityOptions: PlayerUIVisibilityOptions().copyWith(
                      showPlaybackSpeedButton: true,
                      showSwitchVideoQuality: true,
                      showFullScreenButton: true,
                    ),
                  ),
                  callbacks: VideoPlayerCallbacks(
                    onControllerCreated: (controller) {
                      _controller = controller;
                      _controller?.addListener(_onUpdate);
                    },
                  ),
                ),
              ),
            ),
        
            // Content Area - Professional Design
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    title,
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.4,
                      height: 1.3,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Subtitle / Channel or Date (Optional)
                  Row(
                    children: [
                      Icon(Icons.play_circle_outline, size: 18, color: colorScheme.primary),
                      const SizedBox(width: 6),
                      Text(
                        'YouTube',
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),

                  const Divider(height: 32, thickness: 0.8),


                  Text(
                    description,
                    style: textTheme.bodyLarge?.copyWith(
                      height: 1.6,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),


                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}