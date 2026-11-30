import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fitness_app/screens/login_screen.dart';
import 'package:fitness_app/screens/splash_screen.dart' show HeartPulsePainter;

// Core palette
const Color _teal = Color(0xFF00A896);
const Color _slate = Color(0xFF0F172A);

// Slate at different strengths, for text on white glass
const Color _slateSoft = Color.fromRGBO(15, 23, 42, 0.78);
const Color _slateHint = Color.fromRGBO(15, 23, 42, 0.58);
const Color _errorRed = Color(0xFFB42318); // dark enough to read on light glass

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _stepOneFormKey = GlobalKey<FormState>();
  final _stepTwoFormKey = GlobalKey<FormState>();
  final _scrollController = ScrollController();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _ageController = TextEditingController();
  final _systolicController = TextEditingController();
  final _diastolicController = TextEditingController();
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();
  final _medicalConditionsController = TextEditingController();
  final _allergiesController = TextEditingController();
  final _dietaryRestrictionsController = TextEditingController();

  bool _hidePassword = true;
  bool _hideConfirm = true;
  int _currentStep = 0;
  String? _fitnessGoal;
  String? _diabetesStatus;
  String? _bloodPressureStatus;
  String? _dietaryPreference;

  @override
  void dispose() {
    _scrollController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    _ageController.dispose();
    _systolicController.dispose();
    _diastolicController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    _medicalConditionsController.dispose();
    _allergiesController.dispose();
    _dietaryRestrictionsController.dispose();
    super.dispose();
  }

  bool get _requiredStepTwoFieldsComplete =>
      _diabetesStatus != null &&
      _bloodPressureStatus != null &&
      _dietaryPreference != null &&
      _isPositiveNumber(_weightController.text) &&
      _isPositiveNumber(_heightController.text);

  bool _isPositiveNumber(String value) {
    final number = double.tryParse(value.trim());
    return number != null && number > 0;
  }

  void _goToStepTwo() {
    FocusScope.of(context).unfocus();
    if (!(_stepOneFormKey.currentState?.validate() ?? false)) return;
    setState(() => _currentStep = 1);
    _scrollToTop();
  }

  void _goToStepOne() {
    FocusScope.of(context).unfocus();
    setState(() => _currentStep = 0);
    _scrollToTop();
  }

  void _scrollToTop() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(0);
      }
    });
  }

  void _handleBack() {
    if (_currentStep == 1) {
      _goToStepOne();
    } else {
      Navigator.of(context).pop();
    }
  }

  void _submitFinal() {
    FocusScope.of(context).unfocus();
    if (!(_stepTwoFormKey.currentState?.validate() ?? false)) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text(
            'তথ্য যাচাই হয়েছে। অ্যাকাউন্ট তৈরির সুবিধা ভবিষ্যতে চালু করা হবে।',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _slate,
      // The background must not resize when the keyboard opens.
      // We add the keyboard height as bottom padding ourselves below.
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          // 1) Landscape photo, full screen
          const Positioned.fill(child: _SignupBackground()),

          // 2) Very light shade at the top only (keeps the back arrow visible)
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color.fromRGBO(15, 23, 42, 0.14),
                    Color.fromRGBO(15, 23, 42, 0.0),
                  ],
                  stops: [0.0, 0.25],
                ),
              ),
            ),
          ),

          // 3) Scrollable content
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final isWide = width >= 900;
                final isCompact = width < 600;
                final keyboard = MediaQuery.viewInsetsOf(context).bottom;

                return SingleChildScrollView(
                  controller: _scrollController,
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: EdgeInsets.only(bottom: keyboard),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight,
                    ),
                    child: Align(
                      // Desktop: card sits a little left of center,
                      // leaving the runners visible on the right.
                      alignment: isWide
                          ? const Alignment(-0.55, 0)
                          : Alignment.center,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: isCompact ? 14 : 24,
                          vertical: isCompact ? 56 : 32,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 560),
                          child: _GlassCard(
                            isCompact: isCompact,
                            child: _currentStep == 0
                                ? _buildStepOneForm(isCompact)
                                : _buildStepTwoForm(isCompact),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // 4) Back button (stays in the top-left corner)
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: IconButton(
                tooltip: 'ফিরে যান',
                onPressed: _handleBack,
                style: IconButton.styleFrom(
                  backgroundColor: const Color.fromRGBO(15, 23, 42, 0.35),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(48, 48),
                ),
                icon: const Icon(Icons.arrow_back),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepOneForm(bool isCompact) {
    final gap = SizedBox(height: isCompact ? 11 : 14);

    return Form(
      key: _stepOneFormKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildBrand(isCompact),
          _buildProgressIndicator(1),
          _buildStepTitle(
            title: 'নিবন্ধন করুন',
            subtitle: 'আপনার স্বাস্থ্য ও খাদ্যাভ্যাস সম্পর্কে জানান।',
            isCompact: isCompact,
          ),
          gap,
          _buildField(
            controller: _nameController,
            label: 'পুরো নাম',
            icon: Icons.person_outline,
            keyboardType: TextInputType.name,
            textInputAction: TextInputAction.next,
            validator: (value) => (value == null || value.trim().length < 2)
                ? 'আপনার নাম লিখুন'
                : null,
          ),
          gap,
          _buildField(
            controller: _emailController,
            label: 'ইমেল ঠিকানা',
            icon: Icons.mail_outline,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validator: (value) {
              final email = value?.trim() ?? '';
              if (email.isEmpty) return 'ইমেল ঠিকানা লিখুন';
              final isValid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                  .hasMatch(email);
              return isValid ? null : 'সঠিক ইমেল ঠিকানা লিখুন';
            },
          ),
          gap,
          _buildField(
            controller: _passwordController,
            label: 'পাসওয়ার্ড',
            icon: Icons.lock_outline,
            obscure: _hidePassword,
            textInputAction: TextInputAction.next,
            suffix: IconButton(
              tooltip: _hidePassword ? 'দেখান' : 'লুকান',
              color: _teal,
              icon: Icon(
                _hidePassword
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
              ),
              onPressed: () => setState(() => _hidePassword = !_hidePassword),
            ),
            validator: (value) => (value == null || value.length < 6)
                ? 'কমপক্ষে ৬ অক্ষরের পাসওয়ার্ড দিন'
                : null,
          ),
          gap,
          _buildField(
            controller: _confirmController,
            label: 'পাসওয়ার্ড নিশ্চিত করুন',
            icon: Icons.lock_reset_outlined,
            obscure: _hideConfirm,
            textInputAction: TextInputAction.next,
            suffix: IconButton(
              tooltip: _hideConfirm ? 'দেখান' : 'লুকান',
              color: _teal,
              icon: Icon(
                _hideConfirm
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
              ),
              onPressed: () => setState(() => _hideConfirm = !_hideConfirm),
            ),
            validator: (value) => value != _passwordController.text
                ? 'পাসওয়ার্ড মিলছে না'
                : null,
          ),
          gap,
          _buildField(
            controller: _ageController,
            label: 'বয়স',
            icon: Icons.cake_outlined,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            formatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(3),
            ],
            validator: (value) {
              final age = int.tryParse(value?.trim() ?? '');
              if (age == null) return 'বয়স লিখুন';
              return age < 10 || age > 100 ? 'সঠিক বয়স লিখুন' : null;
            },
          ),
          gap,
          _buildDropdownField(
            label: 'ফিটনেস লক্ষ্য',
            icon: Icons.track_changes_rounded,
            value: _fitnessGoal,
            options: const [
              'ওজন কমানো',
              'পেশি তৈরি করা',
              'সাধারণ ফিটনেস',
              'স্ট্যামিনা বাড়ানো',
            ],
            validator: (value) =>
                value == null ? 'ফিটনেস লক্ষ্য নির্বাচন করুন' : null,
            onChanged: (value) => setState(() => _fitnessGoal = value),
          ),
          SizedBox(height: isCompact ? 18 : 24),
          ElevatedButton(
            onPressed: _goToStepTwo,
            style: ElevatedButton.styleFrom(
              backgroundColor: _teal,
              foregroundColor: Colors.white,
              elevation: 0,
              minimumSize: const Size(double.infinity, 54),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text(
              'পরবর্তী ধাপ',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Text(
                'ইতিমধ্যে অ্যাকাউন্ট আছে?',
                style: TextStyle(
                  color: _slateSoft,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  height: 1.5,
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute<void>(
                      builder: (_) => const LoginScreen(),
                    ),
                  );
                },
                style: TextButton.styleFrom(
                  foregroundColor: _teal,
                  minimumSize: const Size(48, 44),
                ),
                child: const Text(
                  'লগইন করুন',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStepTwoForm(bool isCompact) {
    final gap = SizedBox(height: isCompact ? 11 : 14);

    return Form(
      key: _stepTwoFormKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildBrand(isCompact),
          _buildProgressIndicator(2),
          _buildStepTitle(
            title: 'আপনার স্বাস্থ্য সম্পর্কে জানান',
            subtitle: 'আপনার জন্য আরও উপযুক্ত ফিটনেস পরিকল্পনা তৈরি করতে এই তথ্যগুলো দিন।',
            isCompact: isCompact,
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF4D9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'এই তথ্যগুলো শুধু পরিকল্পনা ব্যক্তিগত করতে সাহায্য করবে; '
              'এগুলো চিকিৎসা-নির্ণয় নয়।',
              style: TextStyle(color: _slateSoft, fontSize: 12, height: 1.4),
            ),
          ),
          const SizedBox(height: 18),
          _buildSectionHeading(
            'স্বাস্থ্য তথ্য',
            Icons.health_and_safety_outlined,
            const Color(0xFF6BA9F7),
            const Color(0xFFE1EDFF),
          ),
          gap,
          _buildDropdownField(
            label: 'ডায়াবেটিস আছে কি?',
            icon: Icons.bloodtype_outlined,
            value: _diabetesStatus,
            options: const ['হ্যাঁ', 'না', 'নিশ্চিত নই'],
            validator: (value) =>
                value == null ? 'একটি উত্তর নির্বাচন করুন' : null,
            onChanged: (value) => setState(() => _diabetesStatus = value),
          ),
          gap,
          _buildDropdownField(
            label: 'রক্তচাপের অবস্থা',
            icon: Icons.monitor_heart_outlined,
            value: _bloodPressureStatus,
            options: const [
              'স্বাভাবিক',
              'উচ্চ রক্তচাপ',
              'নিম্ন রক্তচাপ',
              'নিশ্চিত নই',
            ],
            validator: (value) =>
                value == null ? 'একটি উত্তর নির্বাচন করুন' : null,
            onChanged: (value) => setState(() => _bloodPressureStatus = value),
          ),
          gap,
          _buildField(
            controller: _systolicController,
            label: 'সিস্টোলিক চাপ (ঐচ্ছিক)',
            icon: Icons.speed_outlined,
            keyboardType: TextInputType.number,
            formatters: [FilteringTextInputFormatter.digitsOnly],
            validator: _validateOptionalPositiveNumber,
          ),
          gap,
          _buildField(
            controller: _diastolicController,
            label: 'ডায়াস্টোলিক চাপ (ঐচ্ছিক)',
            icon: Icons.speed_outlined,
            keyboardType: TextInputType.number,
            formatters: [FilteringTextInputFormatter.digitsOnly],
            validator: _validateOptionalPositiveNumber,
          ),
          gap,
          _buildField(
            controller: _weightController,
            label: 'বর্তমান ওজন (কেজি)',
            icon: Icons.monitor_weight_outlined,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            formatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
            textInputAction: TextInputAction.next,
            validator: (value) =>
                _validateRequiredPositiveNumber(value, fieldLabel: 'ওজন'),
            onChanged: (_) => setState(() {}),
          ),
          gap,
          _buildField(
            controller: _heightController,
            label: 'উচ্চতা (সেমি)',
            icon: Icons.height_rounded,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            formatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.]'))],
            textInputAction: TextInputAction.next,
            validator: (value) =>
                _validateRequiredPositiveNumber(value, fieldLabel: 'উচ্চতা'),
            onChanged: (_) => setState(() {}),
          ),
          gap,
          _buildField(
            controller: _medicalConditionsController,
            label: 'অন্যান্য শারীরিক সমস্যা (ঐচ্ছিক)',
            icon: Icons.note_alt_outlined,
            keyboardType: TextInputType.multiline,
            maxLines: 2,
          ),
          const SizedBox(height: 20),
          _buildSectionHeading(
            'খাদ্যাভ্যাস',
            Icons.restaurant_menu_rounded,
            const Color(0xFF02C39A),
            const Color(0xFFDDF4EB),
          ),
          gap,
          _buildDropdownField(
            label: 'খাদ্যাভ্যাস',
            icon: Icons.restaurant_outlined,
            value: _dietaryPreference,
            options: const ['নিরামিষ', 'আমিষ', 'ভেগান', 'অন্যান্য'],
            validator: (value) =>
                value == null ? 'খাদ্যাভ্যাস নির্বাচন করুন' : null,
            onChanged: (value) => setState(() => _dietaryPreference = value),
          ),
          gap,
          _buildField(
            controller: _allergiesController,
            label: 'খাবারে অ্যালার্জি (ঐচ্ছিক)',
            icon: Icons.warning_amber_rounded,
            keyboardType: TextInputType.multiline,
            maxLines: 2,
          ),
          gap,
          _buildField(
            controller: _dietaryRestrictionsController,
            label: 'খাদ্যসংক্রান্ত বিধিনিষেধ (ঐচ্ছিক)',
            icon: Icons.restaurant_outlined,
            keyboardType: TextInputType.multiline,
            maxLines: 2,
          ),
          SizedBox(height: isCompact ? 18 : 24),
          _buildStepTwoActions(isCompact),
        ],
      ),
    );
  }

  Widget _buildBrand(bool isCompact) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomPaint(
              size: Size(isCompact ? 34 : 40, isCompact ? 34 : 40),
              painter: HeartPulsePainter(glow: 0),
            ),
            const SizedBox(width: 10),
            Text(
              'AI Fitness',
              style: TextStyle(
                color: _slate,
                fontSize: isCompact ? 17 : 19,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
        SizedBox(height: isCompact ? 12 : 16),
      ],
    );
  }

  Widget _buildProgressIndicator(int step) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              step == 1 ? 'ধাপ ১ / ২' : 'ধাপ ২ / ২',
              style: const TextStyle(
                color: _teal,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                step == 1 ? 'অ্যাকাউন্টের তথ্য' : 'স্বাস্থ্য ও খাদ্যাভ্যাস',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.end,
                style: const TextStyle(color: _slateHint, fontSize: 11),
              ),
            ),
          ],
        ),
        const SizedBox(height: 7),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: step / 2,
            minHeight: 6,
            backgroundColor: const Color(0xFFDCEAE6),
            valueColor: const AlwaysStoppedAnimation<Color>(_teal),
          ),
        ),
        SizedBox(height: step == 1 ? 14 : 18),
      ],
    );
  }

  Widget _buildStepTitle({
    required String title,
    required String subtitle,
    required bool isCompact,
  }) {
    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: _slate,
            fontSize: isCompact ? 23 : 29,
            fontWeight: FontWeight.w700,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: _slateSoft,
            fontSize: isCompact ? 13 : 15,
            fontWeight: FontWeight.w500,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeading(
    String title,
    IconData icon,
    Color color,
    Color tint,
  ) {
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(color: tint, shape: BoxShape.circle),
          child: Icon(icon, color: color, size: 19),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: _slate,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required IconData icon,
    required String? value,
    required List<String> options,
    required String? Function(String?) validator,
    required ValueChanged<String?> onChanged,
  }) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: Color.fromRGBO(255, 255, 255, 0.55)),
    );

    return DropdownButtonFormField<String>(
      initialValue: value,
      isExpanded: true,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: _slateHint, fontSize: 15),
        floatingLabelStyle: const TextStyle(
          color: _teal,
          fontWeight: FontWeight.w600,
        ),
        errorStyle: const TextStyle(
          color: _errorRed,
          fontWeight: FontWeight.w500,
          height: 1.3,
        ),
        prefixIcon: Icon(icon, color: _teal),
        filled: true,
        fillColor: const Color.fromRGBO(255, 255, 255, 0.30),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 16,
        ),
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: const BorderSide(color: _teal, width: 2),
        ),
        errorBorder: border.copyWith(
          borderSide: const BorderSide(color: _errorRed),
        ),
        focusedErrorBorder: border.copyWith(
          borderSide: const BorderSide(color: _errorRed, width: 2),
        ),
      ),
      items: options
          .map((option) => DropdownMenuItem(value: option, child: Text(option)))
          .toList(growable: false),
      onChanged: onChanged,
      validator: validator,
    );
  }

  Widget _buildStepTwoActions(bool isCompact) {
    final backButton = OutlinedButton(
      onPressed: _goToStepOne,
      style: OutlinedButton.styleFrom(
        foregroundColor: _teal,
        side: const BorderSide(color: _teal),
        minimumSize: const Size(double.infinity, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      child: const Text('পেছনে যান'),
    );

    if (!_requiredStepTwoFieldsComplete) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          backButton,
          const SizedBox(height: 8),
          const Text(
            'প্রয়োজনীয় তথ্য পূরণ করলে সাইন আপের বোতামটি দেখাবে।',
            textAlign: TextAlign.center,
            style: TextStyle(color: _slateHint, fontSize: 11, height: 1.4),
          ),
        ],
      );
    }

    final submitButton = ElevatedButton(
      onPressed: _submitFinal,
      style: ElevatedButton.styleFrom(
        backgroundColor: _teal,
        foregroundColor: Colors.white,
        elevation: 0,
        minimumSize: const Size(double.infinity, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      child: const Text(
        'সাইন আপ করুন',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontWeight: FontWeight.w700),
      ),
    );

    if (isCompact) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [backButton, const SizedBox(height: 10), submitButton],
      );
    }

    return Row(
      children: [
        Expanded(child: backButton),
        const SizedBox(width: 10),
        Expanded(child: submitButton),
      ],
    );
  }

  String? _validateOptionalPositiveNumber(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return null;
    final number = double.tryParse(text);
    return number == null || number <= 0 ? 'সঠিক সংখ্যা লিখুন' : null;
  }

  String? _validateRequiredPositiveNumber(
    String? value, {
    required String fieldLabel,
  }) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return '$fieldLabel লিখুন';
    final number = double.tryParse(text);
    return number == null || number <= 0 ? 'সঠিক সংখ্যা লিখুন' : null;
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    TextInputAction? textInputAction,
    List<TextInputFormatter>? formatters,
    bool obscure = false,
    Widget? suffix,
    ValueChanged<String>? onSubmitted,
    ValueChanged<String>? onChanged,
    int? maxLines,
  }) {
    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: color, width: width),
        );

    return TextFormField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      inputFormatters: formatters,
      onFieldSubmitted: onSubmitted,
      onChanged: onChanged,
      validator: validator,
      maxLines: maxLines ?? 1,
      cursorColor: _teal,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      style: const TextStyle(color: _slate, fontSize: 16, height: 1.4),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: _slateHint, fontSize: 15),
        floatingLabelStyle: const TextStyle(
          color: _teal,
          fontWeight: FontWeight.w600,
        ),
        errorStyle: const TextStyle(
          color: _errorRed,
          fontWeight: FontWeight.w500,
          height: 1.3,
        ),
        prefixIcon: Icon(icon, color: _teal),
        suffixIcon: suffix,
        filled: true,
        // Translucent white field (about 30% opacity)
        fillColor: const Color.fromRGBO(255, 255, 255, 0.30),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 16,
        ),
        enabledBorder: border(const Color.fromRGBO(255, 255, 255, 0.55)),
        focusedBorder: border(_teal, 2),
        errorBorder: border(_errorRed),
        focusedErrorBorder: border(_errorRed, 2),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// White frosted-glass card
// ---------------------------------------------------------------------------

class _GlassCard extends StatelessWidget {
  const _GlassCard({required this.child, required this.isCompact});

  final Widget child;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final outerRadius = BorderRadius.circular(isCompact ? 26 : 30);
    final innerRadius = BorderRadius.circular(isCompact ? 25 : 29);

    return Container(
      // 1px gap so the teal accent line sits just outside the white edge
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        borderRadius: outerRadius,
        // Thin teal accent border
        border: Border.all(
          color: const Color.fromRGBO(0, 168, 150, 0.35),
          width: 1,
        ),
        // Soft, light shadow and a faint teal glow (no heavy dark shadow)
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(15, 23, 42, 0.12),
            blurRadius: 36,
            offset: Offset(0, 14),
          ),
          BoxShadow(color: Color.fromRGBO(0, 168, 150, 0.10), blurRadius: 28),
        ],
      ),
      child: ClipRRect(
        borderRadius: innerRadius,
        child: BackdropFilter(
          // Blurs the landscape that is painted behind the card
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            padding: EdgeInsets.all(isCompact ? 18 : 32),
            decoration: BoxDecoration(
              borderRadius: innerRadius,
              // Translucent white: about 18% at the bottom, 28% at the top,
              // so the photo stays clearly visible through the card.
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.fromRGBO(255, 255, 255, 0.28),
                  Color.fromRGBO(255, 255, 255, 0.18),
                ],
              ),
              // Thin white edge (about 40% opacity)
              border: Border.all(
                color: const Color.fromRGBO(255, 255, 255, 0.40),
                width: 1,
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Background photo
// ---------------------------------------------------------------------------

class _SignupBackground extends StatelessWidget {
  const _SignupBackground();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    // The runners are in the middle-right of the photo.
    // Phones crop the sides a lot, so shift the crop to the right a bit
    // and lean toward the bottom to keep the hills in view.
    final alignment = width < 600
        ? const Alignment(0.35, 0.6)
        : width < 900
        ? const Alignment(0.15, 0.5)
        : const Alignment(0.0, 0.5);

    return Image.asset(
      'assets/images/signup.jpg',
      fit: BoxFit.cover,
      alignment: alignment,
      errorBuilder: (context, error, stackTrace) =>
          const ColoredBox(color: _slate),
    );
  }
}
