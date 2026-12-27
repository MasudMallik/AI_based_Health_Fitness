import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const Color _background = Color(0xFF071816);
const Color _surface = Color(0xFF102522);
const Color _teal = Color(0xFF00A896);
const Color _emerald = Color(0xFF02C39A);
const Color _textPrimary = Color(0xFFF2FBF8);
const Color _textMuted = Color(0xFFA3B9B3);

typedef ManualFoodEntryCallback = void Function(
  String foodName,
  double quantity,
  String unit,
);

class ManualFoodEntryScreen extends StatefulWidget {
  const ManualFoodEntryScreen({super.key, this.onAddFood});

  final ManualFoodEntryCallback? onAddFood;

  @override
  State<ManualFoodEntryScreen> createState() => _ManualFoodEntryScreenState();
}

class _ManualFoodEntryScreenState extends State<ManualFoodEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _foodNameController = TextEditingController();
  final _quantityController = TextEditingController();

  String? _selectedUnit;

  @override
  void dispose() {
    _foodNameController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  void _addFood() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final quantity = double.parse(_quantityController.text.trim());
    final unit = _selectedUnit!;
    final callback = widget.onAddFood;

    if (callback == null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('খাবার যোগ করার ব্যবস্থা এখনো সংযুক্ত হয়নি।'),
          ),
        );
      return;
    }

    callback(_foodNameController.text.trim(), quantity, unit);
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _ManualEntryTopBar(
                          onBack: () => Navigator.of(context).maybePop(),
                        ),
                        const SizedBox(height: 28),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: _surface,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: _teal.withValues(alpha: 0.22),
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x26000000),
                                blurRadius: 22,
                                offset: Offset(0, 9),
                              ),
                            ],
                          ),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const Text(
                                  'খাবারের তথ্য দিন',
                                  style: TextStyle(
                                    color: _textPrimary,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'খাবারের নাম, পরিমাণ ও একক লিখুন।',
                                  style: TextStyle(
                                    color: _textMuted,
                                    fontSize: 13,
                                    height: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                TextFormField(
                                  controller: _foodNameController,
                                  textCapitalization:
                                      TextCapitalization.sentences,
                                  textInputAction: TextInputAction.next,
                                  style: const TextStyle(color: _textPrimary),
                                  decoration: _inputDecoration(
                                    label: 'খাবারের নাম',
                                    hint:
                                        'খাবারের নাম লিখুন (বাংলা বা English)',
                                    icon: Icons.restaurant_menu_rounded,
                                  ),
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'খাবারের নাম লিখুন।';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 18),
                                TextFormField(
                                  controller: _quantityController,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                        decimal: true,
                                      ),
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(
                                      RegExp(r'^\d*\.?\d*'),
                                    ),
                                  ],
                                  textInputAction: TextInputAction.done,
                                  onFieldSubmitted: (_) => _addFood(),
                                  style: const TextStyle(color: _textPrimary),
                                  decoration: _inputDecoration(
                                    label: 'পরিমাণ',
                                    hint: 'যেমন: ১ বা ১০০',
                                    icon: Icons.scale_outlined,
                                  ),
                                  validator: (value) {
                                    final input = value?.trim() ?? '';
                                    if (input.isEmpty) {
                                      return 'খাবারের পরিমাণ লিখুন।';
                                    }

                                    final quantity = double.tryParse(input);
                                    if (quantity == null ||
                                        !quantity.isFinite) {
                                      return 'সঠিক পরিমাণ লিখুন।';
                                    }
                                    if (quantity <= 0) {
                                      return 'পরিমাণ শূন্যের বেশি হতে হবে।';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 18),
                                DropdownButtonFormField<String>(
                                  initialValue: _selectedUnit,
                                  dropdownColor: _surface,
                                  iconEnabledColor: _emerald,
                                  style: const TextStyle(color: _textPrimary),
                                  decoration: _inputDecoration(
                                    label: 'একক',
                                    hint: 'একক নির্বাচন করুন',
                                    icon: Icons.straighten_rounded,
                                  ),
                                  items: const [
                                    DropdownMenuItem(
                                      value: 'g',
                                      child: Text('গ্রাম (g)'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'pieces',
                                      child: Text('পিস (pieces)'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'ml',
                                      child: Text('মিলিলিটার (ml)'),
                                    ),
                                  ],
                                  onChanged: (value) {
                                    setState(() => _selectedUnit = value);
                                  },
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'একক নির্বাচন করুন।';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 26),
                                SizedBox(
                                  height: 54,
                                  child: ElevatedButton.icon(
                                    onPressed: _addFood,
                                    icon: const Icon(
                                      Icons.add_circle_outline_rounded,
                                      size: 21,
                                    ),
                                    label: const Text('খাবার যোগ করুন'),
                                    style: ElevatedButton.styleFrom(
                                      foregroundColor: _background,
                                      backgroundColor: _emerald,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      textStyle: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'এখানে কোনো পুষ্টিমান হিসাব বা সংরক্ষণ করা হয় না।',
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
              ),
            );
          },
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      hintStyle: TextStyle(color: _textMuted.withValues(alpha: 0.8)),
      labelStyle: const TextStyle(color: _textMuted),
      prefixIcon: Icon(icon, color: _emerald, size: 21),
      filled: true,
      fillColor: _background.withValues(alpha: 0.72),
      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 17),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: _teal.withValues(alpha: 0.25)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: _teal.withValues(alpha: 0.25)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: _emerald, width: 1.4),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFE57373)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFE57373), width: 1.4),
      ),
      errorStyle: const TextStyle(color: Color(0xFFFF9A9A)),
    );
  }
}

class _ManualEntryTopBar extends StatelessWidget {
  const _ManualEntryTopBar({required this.onBack});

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
            'নিজে খাবার যোগ করুন',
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
