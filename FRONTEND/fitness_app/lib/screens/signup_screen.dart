import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fitness_app/models/user_profile.dart';
import 'package:fitness_app/screens/dashboard_screen.dart';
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
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _ageController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _hidePassword = true;
  bool _hideConfirm = true;
  String? _fitnessGoal;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _ageController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final age = int.tryParse(_ageController.text.trim());
    final fitnessGoal = _fitnessGoal;
    if (age == null || fitnessGoal == null) {
      _formKey.currentState?.validate();
      return;
    }

    final userProfile = UserProfile(
      fullName: _nameController.text.trim(),
      email: _emailController.text.trim(),
      age: age,
      fitnessGoal: fitnessGoal,
      isLocalPreview: true,
    );
    final openDashboard = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('তথ্য যাচাই হয়েছে'),
        content: const Text(
          'আপনার তথ্য শুধু এই সেশনের প্রিভিউ হিসেবে দেখানো হবে। '
          'কোনো অ্যাকাউন্ট তৈরি বা তথ্য সার্ভারে সংরক্ষণ করা হবে না।',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('ফিরে যান'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('ড্যাশবোর্ড দেখুন'),
          ),
        ],
      ),
    );
    if (!mounted || openDashboard != true) return;

    Navigator.of(context).pushReplacement<void, void>(
      MaterialPageRoute<void>(
        builder: (_) => DashboardScreen(userProfile: userProfile),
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
                            child: _buildForm(isCompact),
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
                onPressed: () => Navigator.of(context).pop(),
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

  Widget _buildForm(bool isCompact) {
    final gap = SizedBox(height: isCompact ? 12 : 16);

    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Logo + app name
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
          SizedBox(height: isCompact ? 10 : 14),

          // Title
          Text(
            'নিবন্ধন করুন',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _slate,
              fontSize: isCompact ? 24 : 30,
              fontWeight: FontWeight.w700,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            'আপনার সুস্থ জীবনের যাত্রা শুরু করুন।',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _slateSoft,
              fontSize: isCompact ? 14 : 15,
              fontWeight: FontWeight.w500,
              height: 1.5,
            ),
          ),
          SizedBox(height: isCompact ? 16 : 22),

          // 1. Full name
          _buildField(
            controller: _nameController,
            label: 'পূর্ণ নাম',
            icon: Icons.person_outline,
            keyboardType: TextInputType.name,
            textInputAction: TextInputAction.next,
            validator: (v) =>
                (v == null || v.trim().length < 2) ? 'আপনার নাম লিখুন' : null,
          ),
          gap,

          // 2. Email
          _buildField(
            controller: _emailController,
            label: 'ইমেইল',
            icon: Icons.mail_outline,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validator: (v) {
              final value = v?.trim() ?? '';
              if (value.isEmpty) return 'ইমেইল লিখুন';
              final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value);
              return ok ? null : 'সঠিক ইমেইল লিখুন';
            },
          ),
          gap,

          // 3. Phone
          _buildField(
            controller: _phoneController,
            label: 'মোবাইল নম্বর',
            icon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.next,
            formatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(11),
            ],
            validator: (v) {
              final value = v?.trim() ?? '';
              if (value.isEmpty) return 'মোবাইল নম্বর লিখুন';
              final ok = RegExp(r'^01[3-9][0-9]{8}$').hasMatch(value);
              return ok ? null : 'সঠিক ১১ সংখ্যার নম্বর লিখুন';
            },
          ),
          gap,

          // 4. Age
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
            validator: (v) {
              final age = int.tryParse(v?.trim() ?? '');
              if (age == null) return 'বয়স লিখুন';
              return (age < 10 || age > 100) ? 'সঠিক বয়স লিখুন' : null;
            },
          ),
          gap,

          _buildFitnessGoalField(),
          gap,

          // 5. Password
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
            validator: (v) => (v == null || v.length < 6)
                ? 'কমপক্ষে ৬ অক্ষরের পাসওয়ার্ড দিন'
                : null,
          ),
          gap,

          // 6. Confirm password
          _buildField(
            controller: _confirmController,
            label: 'পাসওয়ার্ড নিশ্চিত করুন',
            icon: Icons.lock_reset_outlined,
            obscure: _hideConfirm,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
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
            validator: (v) =>
                (v != _passwordController.text) ? 'পাসওয়ার্ড মিলছে না' : null,
          ),
          SizedBox(height: isCompact ? 18 : 24),

          // Sign-up button
          ElevatedButton(
            onPressed: _submit,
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
              'নিবন্ধন করুন',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                height: 1.3,
              ),
            ),
          ),
          const SizedBox(height: 6),

          // Link to login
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

  Widget _buildFitnessGoalField() {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: Color.fromRGBO(255, 255, 255, 0.55)),
    );

    return DropdownButtonFormField<String>(
      initialValue: _fitnessGoal,
      isExpanded: true,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        labelText: 'ফিটনেস লক্ষ্য',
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
        prefixIcon: const Icon(Icons.track_changes_rounded, color: _teal),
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
      items: const [
        DropdownMenuItem(value: 'ওজন কমানো', child: Text('ওজন কমানো')),
        DropdownMenuItem(value: 'পেশি বাড়ানো', child: Text('পেশি বাড়ানো')),
        DropdownMenuItem(
          value: 'ফিটনেস ধরে রাখা',
          child: Text('ফিটনেস ধরে রাখা'),
        ),
        DropdownMenuItem(
          value: 'স্বাস্থ্যকর অভ্যাস গড়া',
          child: Text('স্বাস্থ্যকর অভ্যাস গড়া'),
        ),
      ],
      onChanged: (value) => setState(() => _fitnessGoal = value),
      validator: (value) =>
          value == null ? 'ফিটনেস লক্ষ্য নির্বাচন করুন' : null,
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
    TextInputType? keyboardType,
    TextInputAction? textInputAction,
    List<TextInputFormatter>? formatters,
    bool obscure = false,
    Widget? suffix,
    ValueChanged<String>? onSubmitted,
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
      validator: validator,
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
