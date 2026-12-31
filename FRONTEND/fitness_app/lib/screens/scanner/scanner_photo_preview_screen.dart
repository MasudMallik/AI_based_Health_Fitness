import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:fitness_app/screens/scanner/scanner_camera_screen.dart';
import 'package:fitness_app/screens/scanner/scanner_recognition_screen.dart';
import 'package:image_picker/image_picker.dart';

const Color _background = Color(0xFF071816);
const Color _surface = Color(0xFF102522);
const Color _teal = Color(0xFF00A896);
const Color _emerald = Color(0xFF02C39A);
const Color _textPrimary = Color(0xFFF2FBF8);

class ScannerPhotoPreviewScreen extends StatefulWidget {
  const ScannerPhotoPreviewScreen({
    super.key,
    this.image,
    this.onRetakePhoto,
    this.onChooseAnotherPhoto,
    this.onRecognizeFood,
  });

  final XFile? image;
  final VoidCallback? onRetakePhoto;
  final VoidCallback? onChooseAnotherPhoto;
  final VoidCallback? onRecognizeFood;

  @override
  State<ScannerPhotoPreviewScreen> createState() =>
      _ScannerPhotoPreviewScreenState();
}

class _ScannerPhotoPreviewScreenState extends State<ScannerPhotoPreviewScreen> {
  late XFile? _currentImage = widget.image;

  Future<void> _retakePhoto() async {
    final onRetakePhoto = widget.onRetakePhoto;
    if (onRetakePhoto != null) {
      onRetakePhoto();
      return;
    }

    await Navigator.of(context).pushAndRemoveUntil<void>(
      MaterialPageRoute<void>(builder: (_) => const ScannerCameraScreen()),
      (route) => route.isFirst,
    );
  }

  Future<void> _chooseAnotherPhoto() async {
    final onChooseAnotherPhoto = widget.onChooseAnotherPhoto;
    if (onChooseAnotherPhoto != null) {
      onChooseAnotherPhoto();
      return;
    }

    XFile? selectedImage;
    try {
      selectedImage = await ImagePicker().pickImage(
        source: ImageSource.gallery,
      );
    } on Exception {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text(
              'গ্যালারি থেকে ছবি নির্বাচন করা যায়নি। আবার চেষ্টা করুন।',
            ),
          ),
        );
      return;
    }

    if (selectedImage != null && mounted) {
      setState(() {
        _currentImage = selectedImage;
      });
    }
  }

  @override
  void didUpdateWidget(covariant ScannerPhotoPreviewScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.image != widget.image) {
      _currentImage = widget.image;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: 560,
                    minHeight: constraints.maxHeight,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
                    child: LayoutBuilder(
                      builder: (context, contentConstraints) {
                        final previewHeight =
                            (contentConstraints.maxWidth * 1.05)
                                .clamp(300.0, 460.0)
                                .toDouble();

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _PreviewTopBar(
                              onBack: () => Navigator.of(context).maybePop(),
                            ),
                            const SizedBox(height: 26),
                            _PhotoPreview(
                              image: _currentImage,
                              height: previewHeight,
                            ),
                            const SizedBox(height: 22),
                            const Text(
                              'ছবিটি ঠিক আছে কিনা দেখে নিন',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: _textPrimary,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 24),
                            _PreviewActionButton(
                              icon: Icons.camera_alt_rounded,
                              label: 'আবার ছবি তুলুন',
                              onPressed: _retakePhoto,
                              outlined: true,
                            ),
                            const SizedBox(height: 12),
                            _PreviewActionButton(
                              icon: Icons.photo_library_outlined,
                              label: 'অন্য ছবি বেছে নিন',
                              onPressed: _chooseAnotherPhoto,
                            ),
                            const SizedBox(height: 12),
                            _PreviewActionButton(
                              icon: Icons.document_scanner_rounded,
                              label: 'খাবার শনাক্ত করুন',
                              onPressed: () {
                                if (_currentImage == null) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'প্রথমে একটি ছবি নির্বাচন করুন।',
                                      ),
                                    ),
                                  );
                                  return;
                                }

                                Navigator.of(context).push(
                                  MaterialPageRoute<void>(
                                    builder: (_) => ScannerRecognitionScreen(
                                      image: _currentImage!,
                                    ),
                                  ),
                                );
                              },
                              primary: true,
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _PreviewTopBar extends StatelessWidget {
  const _PreviewTopBar({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              onPressed: onBack,
              tooltip: 'ফিরে যান',
              icon: const Icon(Icons.arrow_back_rounded),
              color: _textPrimary,
              style: IconButton.styleFrom(
                backgroundColor: _surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),
          const Text(
            'ছবির প্রিভিউ',
            style: TextStyle(
              color: _textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _PhotoPreview extends StatefulWidget {
  const _PhotoPreview({required this.image, required this.height});

  final XFile? image;
  final double height;

  @override
  State<_PhotoPreview> createState() => _PhotoPreviewState();
}

class _PhotoPreviewState extends State<_PhotoPreview> {
  late Future<Uint8List>? _imageBytesFuture;

  @override
  void initState() {
    super.initState();
    _imageBytesFuture = _loadImageBytes();
  }

  @override
  void didUpdateWidget(covariant _PhotoPreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.image != widget.image) {
      _imageBytesFuture = _loadImageBytes();
    }
  }

  Future<Uint8List>? _loadImageBytes() {
    return widget.image?.readAsBytes();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: _teal.withValues(alpha: 0.28)),
        boxShadow: [
          BoxShadow(
            color: _teal.withValues(alpha: 0.11),
            blurRadius: 26,
            spreadRadius: 1,
          ),
          const BoxShadow(
            color: Color(0x33000000),
            blurRadius: 22,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: widget.image == null
          ? const _PhotoPlaceholder()
          : FutureBuilder<Uint8List>(
              future: _imageBytesFuture,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const _PhotoPlaceholder();
                }
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(
                    child: SizedBox(
                      width: 28,
                      height: 28,
                      child: CircularProgressIndicator(
                        color: _emerald,
                        strokeWidth: 2.5,
                      ),
                    ),
                  );
                }

                final imageBytes = snapshot.data;
                if (imageBytes == null || imageBytes.isEmpty) {
                  return const _PhotoPlaceholder();
                }

                return Image.memory(
                  imageBytes,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const _PhotoPlaceholder(),
                );
              },
            ),
    );
  }
}

class _PhotoPlaceholder extends StatelessWidget {
  const _PhotoPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _teal.withValues(alpha: 0.1),
                border: Border.all(color: _emerald.withValues(alpha: 0.3)),
              ),
              child: const Icon(
                Icons.image_outlined,
                color: _emerald,
                size: 34,
              ),
            ),
            const SizedBox(height: 17),
            const Text(
              'কোনো ছবি নির্বাচন করা হয়নি',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PreviewActionButton extends StatelessWidget {
  const _PreviewActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.outlined = false,
    this.primary = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool outlined;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final foregroundColor = primary ? _background : _textPrimary;

    return SizedBox(
      height: 54,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 20),
        label: Text(label),
        style: OutlinedButton.styleFrom(
          foregroundColor: foregroundColor,
          backgroundColor: primary
              ? _emerald
              : outlined
              ? Colors.transparent
              : _surface,
          side: BorderSide(
            color: primary
                ? _emerald
                : _teal.withValues(alpha: outlined ? 0.55 : 0.25),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
