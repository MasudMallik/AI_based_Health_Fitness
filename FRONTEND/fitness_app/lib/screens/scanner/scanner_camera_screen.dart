import 'package:flutter/material.dart';
import 'package:fitness_app/screens/scanner/scanner_photo_preview_screen.dart';
import 'package:image_picker/image_picker.dart';

const Color _background = Color(0xFF071816);
const Color _surface = Color(0xFF102522);
const Color _teal = Color(0xFF00A896);
const Color _emerald = Color(0xFF02C39A);
const Color _textPrimary = Color(0xFFF2FBF8);
const Color _textMuted = Color(0xFFA3B9B3);

class ScannerCameraScreen extends StatefulWidget {
  const ScannerCameraScreen({super.key});

  @override
  State<ScannerCameraScreen> createState() => _ScannerCameraScreenState();
}

class _ScannerCameraScreenState extends State<ScannerCameraScreen> {
  Future<void> _pickImageFromGallery() async {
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

    if (selectedImage == null || !mounted) {
      return;
    }

    await Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => ScannerPhotoPreviewScreen(image: selectedImage),
      ),
    );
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
                            (contentConstraints.maxWidth * 0.94)
                                .clamp(270.0, 440.0)
                                .toDouble();

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _CameraTopBar(
                              onBack: () => Navigator.of(context).maybePop(),
                            ),
                            const SizedBox(height: 28),
                            _CameraPreviewPlaceholder(height: previewHeight),
                            const SizedBox(height: 22),
                            const Text(
                              'আপনার খাবারটি ফ্রেমের মধ্যে রাখুন',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: _textPrimary,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 22),
                            OutlinedButton.icon(
                              onPressed: _pickImageFromGallery,
                              icon: const Icon(Icons.photo_library_outlined),
                              label: const Text('গ্যালারি থেকে ছবি বেছে নিন'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: _textPrimary,
                                backgroundColor: _surface,
                                side: BorderSide(
                                  color: _teal.withValues(alpha: 0.55),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 15,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                textStyle: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            const SizedBox(height: 28),
                            Center(
                              child: Column(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: _teal.withValues(alpha: 0.32),
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: _teal.withValues(alpha: 0.1),
                                          blurRadius: 22,
                                          spreadRadius: 2,
                                        ),
                                      ],
                                    ),
                                    child: IconButton(
                                      onPressed: null,
                                      tooltip: 'ক্যামেরা অনুপলব্ধ',
                                      icon: const Icon(
                                        Icons.camera_alt_rounded,
                                        size: 32,
                                      ),
                                      style: IconButton.styleFrom(
                                        fixedSize: const Size(74, 74),
                                        shape: const CircleBorder(),
                                        disabledBackgroundColor: const Color(
                                          0xFF17433D,
                                        ),
                                        disabledForegroundColor: Colors.white38,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  const Text(
                                    'ক্যামেরা অনুপলব্ধ',
                                    style: TextStyle(
                                      color: _textMuted,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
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

class _CameraTopBar extends StatelessWidget {
  const _CameraTopBar({required this.onBack});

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
            'খাবার স্ক্যান করুন',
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

class _CameraPreviewPlaceholder extends StatelessWidget {
  const _CameraPreviewPlaceholder({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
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
      child: Stack(
        fit: StackFit.expand,
        children: [
          const _ScanningCorners(),
          Center(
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
                      border: Border.all(
                        color: _emerald.withValues(alpha: 0.3),
                      ),
                    ),
                    child: const Icon(
                      Icons.no_photography_outlined,
                      color: _emerald,
                      size: 34,
                    ),
                  ),
                  const SizedBox(height: 17),
                  const Text(
                    'ক্যামেরা বর্তমানে অনুপলব্ধ',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 7),
                  const Text(
                    'ক্যামেরা চালু করা যাচ্ছে না।',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _textMuted,
                      fontSize: 12,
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

class _ScanningCorners extends StatelessWidget {
  const _ScanningCorners();

  @override
  Widget build(BuildContext context) {
    return const CustomPaint(painter: _ScanningCornersPainter());
  }
}

class _ScanningCornersPainter extends CustomPainter {
  const _ScanningCornersPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const inset = 18.0;
    const length = 31.0;
    final paint = Paint()
      ..color = _emerald.withValues(alpha: 0.76)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final corners = <List<Offset>>[
      [
        const Offset(inset, inset + length),
        const Offset(inset, inset),
        const Offset(inset + length, inset),
      ],
      [
        Offset(size.width - inset - length, inset),
        Offset(size.width - inset, inset),
        Offset(size.width - inset, inset + length),
      ],
      [
        Offset(inset, size.height - inset - length),
        Offset(inset, size.height - inset),
        Offset(inset + length, size.height - inset),
      ],
      [
        Offset(size.width - inset - length, size.height - inset),
        Offset(size.width - inset, size.height - inset),
        Offset(size.width - inset, size.height - inset - length),
      ],
    ];

    for (final points in corners) {
      final path = Path()
        ..moveTo(points[0].dx, points[0].dy)
        ..lineTo(points[1].dx, points[1].dy)
        ..lineTo(points[2].dx, points[2].dy);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ScanningCornersPainter oldDelegate) => false;
}
