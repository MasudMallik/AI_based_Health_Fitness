import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

const Color _background = Color(0xFF071816);
const Color _surface = Color(0xFF102522);
const Color _teal = Color(0xFF00A896);
const Color _emerald = Color(0xFF02C39A);
const Color _textPrimary = Color(0xFFF2FBF8);
const Color _textMuted = Color(0xFFA3B9B3);

class ScannerNutritionPreviewScreen extends StatefulWidget {
  const ScannerNutritionPreviewScreen({super.key, this.image});

  final XFile? image;

  @override
  State<ScannerNutritionPreviewScreen> createState() =>
      _ScannerNutritionPreviewScreenState();
}

class _ScannerNutritionPreviewScreenState
    extends State<ScannerNutritionPreviewScreen> {
  static const _mealCategories = [
    'সকালের নাস্তা',
    'দুপুরের খাবার',
    'বিকেলের নাস্তা',
    'রাতের খাবার',
  ];

  late Future<Uint8List>? _imageBytesFuture = widget.image?.readAsBytes();
  String? _selectedCategory;

  @override
  void didUpdateWidget(covariant ScannerNutritionPreviewScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.image != widget.image) {
      _imageBytesFuture = widget.image?.readAsBytes();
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
                        final imageHeight = (contentConstraints.maxWidth * 0.68)
                            .clamp(220.0, 340.0)
                            .toDouble();

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const _NutritionTopBar(),
                            const SizedBox(height: 22),
                            _MealPhotoPreview(
                              imageBytesFuture: _imageBytesFuture,
                              height: imageHeight,
                            ),
                            const SizedBox(height: 24),
                            const _SectionHeading(
                              title: 'খাবারভিত্তিক পুষ্টি',
                              subtitle: 'প্রতিটি খাবারের পুষ্টির বিবরণ',
                            ),
                            const SizedBox(height: 12),
                            const _IndividualFoodEmptyState(),
                            const SizedBox(height: 24),
                            const _SectionHeading(
                              title: 'সম্পূর্ণ খাবারের পুষ্টি',
                              subtitle: 'মোট পুষ্টিমান',
                            ),
                            const SizedBox(height: 12),
                            _MealNutritionSummary(
                              availableWidth: contentConstraints.maxWidth,
                            ),
                            const SizedBox(height: 24),
                            const _SectionHeading(
                              title: 'খাবারের সময় নির্বাচন',
                              subtitle: 'এই খাবারটি কোন সময়ের?',
                            ),
                            const SizedBox(height: 12),
                            _MealCategorySelector(
                              categories: _mealCategories,
                              selectedCategory: _selectedCategory,
                              onSelected: (category) {
                                setState(() {
                                  _selectedCategory = category;
                                });
                              },
                            ),
                            const SizedBox(height: 24),
                            SizedBox(
                              height: 56,
                              child: ElevatedButton.icon(
                                onPressed: null,
                                icon: const Icon(
                                  Icons.bookmark_add_outlined,
                                  size: 20,
                                ),
                                label: const Text('Khabar-এ সংরক্ষণ করুন'),
                                style: ElevatedButton.styleFrom(
                                  disabledBackgroundColor: const Color(
                                    0xFF17433D,
                                  ),
                                  disabledForegroundColor: Colors.white38,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(17),
                                  ),
                                  textStyle: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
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

class _NutritionTopBar extends StatelessWidget {
  const _NutritionTopBar();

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
            'পুষ্টির বিবরণ',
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

class _MealPhotoPreview extends StatelessWidget {
  const _MealPhotoPreview({
    required this.imageBytesFuture,
    required this.height,
  });

  final Future<Uint8List>? imageBytesFuture;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: _teal.withValues(alpha: 0.28)),
        boxShadow: [
          BoxShadow(
            color: _teal.withValues(alpha: 0.1),
            blurRadius: 24,
            spreadRadius: 1,
          ),
          const BoxShadow(
            color: Color(0x33000000),
            blurRadius: 20,
            offset: Offset(0, 9),
          ),
        ],
      ),
      child: imageBytesFuture == null
          ? const _PhotoPlaceholder()
          : FutureBuilder<Uint8List>(
              future: imageBytesFuture,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const _PhotoPlaceholder(
                    message: 'ছবিটি লোড করা যায়নি',
                    icon: Icons.broken_image_outlined,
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
                  return const _PhotoPlaceholder(
                    message: 'ছবিটি দেখানো যাচ্ছে না',
                    icon: Icons.image_outlined,
                  );
                }

                return Image.memory(
                  imageBytes,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const _PhotoPlaceholder(
                        message: 'ছবিটি লোড করা যায়নি',
                        icon: Icons.broken_image_outlined,
                      ),
                );
              },
            ),
    );
  }
}

class _PhotoPlaceholder extends StatelessWidget {
  const _PhotoPlaceholder({
    this.message = 'নির্বাচিত খাবারের ছবি এখানে দেখা যাবে',
    this.icon = Icons.restaurant_outlined,
  });

  final String message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: _emerald, size: 38),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: _textMuted,
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: _textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(color: _textMuted, fontSize: 12, height: 1.4),
        ),
      ],
    );
  }
}

class _IndividualFoodEmptyState extends StatelessWidget {
  const _IndividualFoodEmptyState();

  @override
  Widget build(BuildContext context) {
    return const _PremiumCard(
      child: _EmptyContent(
        icon: Icons.hourglass_empty_rounded,
        title: 'এখনও কোনো খাবার শনাক্ত হয়নি',
        message: 'AI সংযোগের পর শনাক্ত করা প্রতিটি খাবারের পুষ্টির তথ্য এখানে দেখা যাবে।',
      ),
    );
  }
}

class _MealNutritionSummary extends StatelessWidget {
  const _MealNutritionSummary({required this.availableWidth});

  final double availableWidth;

  static const _nutrients = [
    (label: 'ক্যালরি', unit: 'কিলোক্যালরি', icon: Icons.local_fire_department),
    (label: 'প্রোটিন', unit: 'গ্রাম', icon: Icons.fitness_center_rounded),
    (label: 'কার্বোহাইড্রেট', unit: 'গ্রাম', icon: Icons.grain_rounded),
    (label: 'ফ্যাট', unit: 'গ্রাম', icon: Icons.opacity_rounded),
    (label: 'ফাইবার', unit: 'গ্রাম', icon: Icons.eco_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final tileWidth = (availableWidth - 44) / 2;

    return _PremiumCard(
      child: Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          for (final nutrient in _nutrients)
            SizedBox(
              width: tileWidth,
              child: _NutrientTile(
                label: nutrient.label,
                unit: nutrient.unit,
                icon: nutrient.icon,
              ),
            ),
        ],
      ),
    );
  }
}

class _NutrientTile extends StatelessWidget {
  const _NutrientTile({
    required this.label,
    required this.unit,
    required this.icon,
  });

  final String label;
  final String unit;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 92),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF0B201D),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _teal.withValues(alpha: 0.16)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: _emerald, size: 18),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              color: _textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '— $unit',
            style: const TextStyle(color: _textMuted, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _MealCategorySelector extends StatelessWidget {
  const _MealCategorySelector({
    required this.categories,
    required this.selectedCategory,
    required this.onSelected,
  });

  final List<String> categories;
  final String? selectedCategory;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return _PremiumCard(
      child: Wrap(
        spacing: 9,
        runSpacing: 9,
        children: [
          for (final category in categories)
            _MealCategoryChip(
              label: category,
              selected: selectedCategory == category,
              onTap: () => onSelected(category),
            ),
        ],
      ),
    );
  }
}

class _MealCategoryChip extends StatelessWidget {
  const _MealCategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
          decoration: BoxDecoration(
            color: selected ? _teal.withValues(alpha: 0.2) : _background,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? _emerald : _teal.withValues(alpha: 0.2),
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? _textPrimary : _textMuted,
              fontSize: 12,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _PremiumCard extends StatelessWidget {
  const _PremiumCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _teal.withValues(alpha: 0.2)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x20000000),
            blurRadius: 18,
            offset: Offset(0, 7),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _EmptyContent extends StatelessWidget {
  const _EmptyContent({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: _teal.withValues(alpha: 0.13),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: _emerald, size: 23),
        ),
        const SizedBox(height: 12),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: _textPrimary,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(color: _textMuted, fontSize: 12, height: 1.55),
        ),
      ],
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
              'AI সংযোগ হলে পুষ্টির তথ্য এখানে দেখানো হবে। পুষ্টির তথ্য না আসা পর্যন্ত সংরক্ষণ করা যাবে না।',
              style: TextStyle(color: _textMuted, fontSize: 12, height: 1.55),
            ),
          ),
        ],
      ),
    );
  }
}
