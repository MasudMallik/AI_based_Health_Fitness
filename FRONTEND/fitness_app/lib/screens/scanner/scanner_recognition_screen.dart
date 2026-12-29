import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

const Color _background = Color(0xFF071816);
const Color _surface = Color(0xFF102522);
const Color _teal = Color(0xFF00A896);
const Color _emerald = Color(0xFF02C39A);
const Color _textPrimary = Color(0xFFF2FBF8);
const Color _textMuted = Color(0xFFA3B9B3);

class ScannerRecognitionScreen extends StatefulWidget {
  const ScannerRecognitionScreen({super.key, required this.image});

  final XFile image;

  @override
  State<ScannerRecognitionScreen> createState() =>
      _ScannerRecognitionScreenState();
}

class _ScannerRecognitionScreenState extends State<ScannerRecognitionScreen> {
  late Future<Uint8List> _imageBytesFuture;

  @override
  void initState() {
    super.initState();
    _imageBytesFuture = widget.image.readAsBytes();
  }

  @override
  void didUpdateWidget(covariant ScannerRecognitionScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.image != widget.image) {
      _imageBytesFuture = widget.image.readAsBytes();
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
                        final imageHeight = (contentConstraints.maxWidth * 0.72)
                            .clamp(230.0, 360.0)
                            .toDouble();

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const _RecognitionTopBar(),
                            const SizedBox(height: 24),
                            _RecognitionImage(
                              imageBytesFuture: _imageBytesFuture,
                              height: imageHeight,
                            ),
                            const SizedBox(height: 20),
                            const _AiStatusCard(),
                            const SizedBox(height: 20),
                            const _DetectedFoodCard(),
                            const SizedBox(height: 20),
                            SizedBox(
                              height: 54,
                              child: ElevatedButton.icon(
                                onPressed: null,
                                icon: const Icon(
                                  Icons.health_and_safety_outlined,
                                  size: 20,
                                ),
                                label: const Text('পুষ্টির তথ্য দেখুন'),
                                style: ElevatedButton.styleFrom(
                                  disabledBackgroundColor: const Color(
                                    0xFF17433D,
                                  ),
                                  disabledForegroundColor: Colors.white38,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),
                            const _IntegrationNote(),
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

class _RecognitionTopBar extends StatelessWidget {
  const _RecognitionTopBar();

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
              onPressed: () => Navigator.of(context).maybePop(),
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
            'খাবার শনাক্তকরণ',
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

class _RecognitionImage extends StatelessWidget {
  const _RecognitionImage({
    required this.imageBytesFuture,
    required this.height,
  });

  final Future<Uint8List> imageBytesFuture;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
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
      child: FutureBuilder<Uint8List>(
        future: imageBytesFuture,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const _ImagePlaceholder(
              icon: Icons.broken_image_outlined,
              message: 'ছবিটি লোড করা যায়নি',
            );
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
            return const _ImagePlaceholder(
              icon: Icons.image_outlined,
              message: 'ছবিটি দেখানো যাচ্ছে না',
            );
          }

          return Image.memory(
            imageBytes,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                const _ImagePlaceholder(
                  icon: Icons.broken_image_outlined,
                  message: 'ছবিটি লোড করা যায়নি',
                ),
          );
        },
      ),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: _emerald, size: 36),
          const SizedBox(height: 10),
          Text(
            message,
            style: const TextStyle(color: _textMuted, fontSize: 13),
          ),
        ],
      ),
    );
  }
}

class _AiStatusCard extends StatelessWidget {
  const _AiStatusCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _emerald.withValues(alpha: 0.24)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x20000000),
            blurRadius: 18,
            offset: Offset(0, 7),
          ),
        ],
      ),
      child: const Row(
        children: [
          Icon(Icons.auto_awesome_rounded, color: _emerald, size: 23),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'AI শনাক্তকরণের জন্য প্রস্তুত',
              style: TextStyle(
                color: _textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Icon(Icons.check_circle_outline_rounded, color: _teal, size: 20),
        ],
      ),
    );
  }
}

class _DetectedFoodCard extends StatelessWidget {
  const _DetectedFoodCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 170,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF0D211E),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _teal.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'শনাক্ত করা খাবার',
            style: TextStyle(
              color: _textPrimary,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 20),
          const Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.hourglass_empty_rounded, color: _teal, size: 30),
                  SizedBox(height: 10),
                  Text(
                    'AI সংযোগের অপেক্ষায়...',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _textMuted,
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IntegrationNote extends StatelessWidget {
  const _IntegrationNote();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _teal.withValues(alpha: 0.16)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline_rounded, color: _emerald, size: 19),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'AI সেবা সংযুক্ত হলে খাবার শনাক্তকরণ ও পুষ্টির তথ্য এখানে দেখানো হবে।',
              style: TextStyle(color: _textMuted, fontSize: 12, height: 1.55),
            ),
          ),
        ],
      ),
    );
  }
}
