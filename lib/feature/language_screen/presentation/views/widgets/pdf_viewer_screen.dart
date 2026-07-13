import 'package:flutter/material.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';
import 'package:share_plus/share_plus.dart';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import '../../../../../core/widgets/loading_animation_widget.dart'; // Import this

class PdfViewerScreen extends StatefulWidget {
  final String pdfUrl;
  final String title;

  const PdfViewerScreen({super.key, required this.pdfUrl, required this.title});

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  PDFViewController? _pdfViewController;
  int _totalPages = 0;
  int _currentPage = 0;
  bool _isReady = false;
  bool _showSlider = true;
  bool _isSharing = false;
  bool _isDownloading = false;
  double _downloadProgress = 0.0;
  Future<File?> _getLocalFile() async {
    try {
      final appDocDir = await getTemporaryDirectory();
      final String fileName =
          widget.title.replaceAll(RegExp(r'\s+'), '_') + ".pdf";
      final File file = File('${appDocDir.path}/$fileName');

      if (!await file.exists()) {
        await Dio().download(widget.pdfUrl, file.path);
      }
      return file;
    } catch (e) {
      return null;
    }
  }

  void _toggleSlider() {
    setState(() {
      _showSlider = !_showSlider;
    });
  }

  Future<void> _sharePdf() async {
    setState(() => _isSharing = true);
    final file = await _getLocalFile();
    if (file != null) {
      await Share.shareXFiles([
        XFile(file.path),
      ], text: 'Check out: ${widget.title}');
    }
    if (mounted) setState(() => _isSharing = false);
  }

  Future<void> _downloadPdf() async {
    setState(() {
      _isDownloading = true;
      _downloadProgress = 0.0;
    });

    final scaffold = ScaffoldMessenger.of(context);

    try {
      final dir = await getExternalStorageDirectory();
      final String savePath = "${dir!.path}/${widget.title}.pdf";

      await Dio().download(
        widget.pdfUrl,
        savePath,
        onReceiveProgress: (rec, total) {
          setState(() {
            _downloadProgress = rec / total;
          });
        },
      );

      scaffold.hideCurrentSnackBar();
      scaffold.showSnackBar(SnackBar(
          backgroundColor: Colors.green,
          content: Text('✅ $savePath')));
    } catch (e) {
      scaffold.hideCurrentSnackBar();
      scaffold.showSnackBar(const SnackBar(
          backgroundColor: Colors.red,
          content: Text('❌')));
    } finally {
      setState(() => _isDownloading = false);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          IconButton(onPressed: _downloadPdf, icon: const Icon(Icons.download)),
          IconButton(
            onPressed: _isSharing ? null : _sharePdf,
            icon: _isSharing
                ? SizedBox(
                    width: 20,
                    height: 20,
                    child: loadingWidget(context, size: 20),
                  )
                : const Icon(Icons.share),
          ),
        ],
      ),
      body: Column(
        children: [
          if (_isDownloading)
            LinearProgressIndicator(value: _downloadProgress),
          Expanded(
            child: Stack(
              children: [
                PDF(
                  enableSwipe: true,
                  swipeHorizontal: false,
                  autoSpacing: false,
                  pageFling: false,
                  pageSnap: false,
                  fitPolicy: FitPolicy.WIDTH,
                  onViewCreated: (controller) => _pdfViewController = controller,
                  onRender: (pages) => setState(() {
                    _totalPages = pages ?? 0;
                    _isReady = true;
                  }),
                  onPageChanged: (page, total) =>
                      setState(() => _currentPage = page ?? 0),
                ).cachedFromUrl(
                  widget.pdfUrl,
                  placeholder: (progress) => Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(value: progress / 100),
                        const SizedBox(height: 12),
                        Text(
                          'Loading... ${progress.toInt()}%',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  errorWidget: (error) => const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.error_outline, size: 48, color: Colors.red),
                        SizedBox(height: 12),
                        Text('Failed to load PDF'),
                      ],
                    ),
                  ),
                ),

                // ... (Rest of your existing slider logic remains unchanged)
                Positioned.fill(
                  child: IgnorePointer(
                    ignoring: false,
                    child: GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () => _toggleSlider(),
                      child: const SizedBox.expand(),
                    ),
                  ),
                ),
                if (_isReady && _totalPages > 1)
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    left: 16,
                    right: 16,
                    bottom: _showSlider ? 20 : -100,
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 300),
                      opacity: _showSlider ? 1 : 0,
                      child: IgnorePointer(
                        ignoring: !_showSlider,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.75),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              Text(
                                '${_currentPage + 1}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: SliderTheme(
                                  data: SliderTheme.of(context).copyWith(
                                    activeTrackColor: Theme.of(context).primaryColor,
                                    inactiveTrackColor: Colors.white38,
                                    thumbColor: Colors.white,
                                    overlayColor: Colors.white.withOpacity(0.2),
                                    trackHeight: 4,
                                    thumbShape: const RoundSliderThumbShape(
                                      enabledThumbRadius: 8,
                                    ),
                                  ),
                                  child: Slider(
                                    value: _currentPage.toDouble(),
                                    min: 0,
                                    max: (_totalPages - 1).toDouble(),
                                    onChanged: (value) {
                                      final page = value.toInt();
                                      setState(() => _currentPage = page);
                                      _pdfViewController?.setPage(page);
                                    },
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                '$_totalPages',
                                style: const TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
