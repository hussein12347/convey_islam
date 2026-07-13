import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:share_plus/share_plus.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'dart:io';

import '../../../../../core/widgets/loading_animation_widget.dart';
import '../../../data/models/galleries_model.dart';

class PhotoViewerScreen extends StatefulWidget {
  final List<GalleriesModel> galleries;
  final int initialIndex;

  const PhotoViewerScreen({
    super.key,
    required this.galleries,
    this.initialIndex = 0,
  });

  @override
  State<PhotoViewerScreen> createState() => _PhotoViewerScreenState();
}

class _PhotoViewerScreenState extends State<PhotoViewerScreen> {
  late PageController _pageController;
  int _currentIndex = 0;
  bool _isSharing = false;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _shareCurrentImage() async {
    if (_isSharing) return;

    setState(() => _isSharing = true);

    try {
      final imageUrl = widget.galleries[_currentIndex].url;
      if (imageUrl == null || imageUrl.isEmpty) return;

      final title = widget.galleries[_currentIndex].title ?? 'صورة';

      // تحميل الصورة
      final response = await http.get(Uri.parse(imageUrl));
      if (response.statusCode == 200) {
        final bytes = response.bodyBytes;

        final tempDir = await getTemporaryDirectory();
        final file = File('${tempDir.path}/shared_image_${DateTime.now().millisecondsSinceEpoch}.jpg');

        await file.writeAsBytes(bytes);

        await Share.shareXFiles(
          [XFile(file.path)],
          text: title,
          subject: title,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('فشل تحميل الصورة')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('حدث خطأ أثناء المشاركة')),
      );
    } finally {
      setState(() => _isSharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black.withOpacity(0.85),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
        title: Text(
          '${_currentIndex + 1} / ${widget.galleries.length}',
          style: const TextStyle(fontSize: 16, color: Colors.white),
        ),
        actions: [
          IconButton(
            icon: _isSharing
                ?  SizedBox(
              width: 24,
              height: 24,
              child:loadingWidget(
                  context
                  ,
                  size: 20
              ),
            )
                : const Icon(Icons.share_rounded, size: 26),
            tooltip: 'مشاركة الصورة',
            onPressed: _shareCurrentImage,
          ),
        ],
      ),
      body: PhotoViewGallery.builder(
        itemCount: widget.galleries.length,
        pageController: _pageController,
        onPageChanged: (index) {
          setState(() => _currentIndex = index);
        },
        builder: (context, index) {
          final imageUrl = widget.galleries[index].url ?? '';
          return PhotoViewGalleryPageOptions(
            imageProvider: CachedNetworkImageProvider(imageUrl),
            initialScale: PhotoViewComputedScale.contained,
            minScale: PhotoViewComputedScale.contained,
            maxScale: PhotoViewComputedScale.covered * 3,
            heroAttributes: PhotoViewHeroAttributes(
              tag: 'gallery_${widget.galleries[index].id}_$index',
            ),
          );
        },
        scrollPhysics: const BouncingScrollPhysics(),
        loadingBuilder: (context, event) => Center(
          child: loadingWidget(
              context
              ,
              size: 20
          ),
        ),
      ),
    );
  }
}