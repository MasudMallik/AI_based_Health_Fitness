import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'package:fitness_app/screens/signup_screen.dart';
import 'package:fitness_app/screens/splash_screen.dart' show HeartPulsePainter;

// Core palette (same as the signup screen)
const Color _teal = Color(0xFF00A896);
const Color _slate = Color(0xFF0F172A);

// Slate at different strengths, for text on white glass
const Color _slateSoft = Color.fromRGBO(15, 23, 42, 0.78);
const Color _slateHint = Color.fromRGBO(15, 23, 42, 0.58);
const Color _slateLine = Color.fromRGBO(15, 23, 42, 0.22);
const Color _errorRed = Color(0xFFB42318);

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _hidePassword = true;
  bool _rememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    if (_formKey.currentState?.validate() ?? false) {
      // No real login yet. This only tells the user what will happen later.
      _showMessage('তথ্য সঠিক আছে। লগইন সুবিধা পরে চালু করা হবে।');
    }
  }

  void _openSignup() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const SignupScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _slate,
      // The background must not resize when the keyboard opens.
      // The keyboard height is added as bottom padding below instead.
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          // 1) Landscape photo, full screen
          const Positioned.fill(child: _LoginBackground()),

          // 2) Very light shade at the top (keeps the back arrow visible)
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
                final isCompact = constraints.maxWidth < 600;
                final keyboard = MediaQuery.viewInsetsOf(context).bottom;

                return SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: EdgeInsets.only(bottom: keyboard),
                  child: ConstrainedBox(
                    // Centers the card vertically when there is room,
                    // and lets the page scroll when there is not.
                    constraints:
                        BoxConstraints(minHeight: constraints.maxHeight),
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: isCompact ? 14 : 24,
                          vertical: isCompact ? 56 : 32,
                        ),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 500),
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

          // 4) Back button (top-left corner)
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

          // Title + subtitle
          Text(
            'লগইন করুন',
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
            'আপনার সুস্থ জীবনের যাত্রা আবার শুরু করুন।',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _slateSoft,
              fontSize: isCompact ? 14 : 15,
              fontWeight: FontWeight.w500,
              height: 1.5,
            ),
          ),
          SizedBox(height: isCompact ? 16 : 22),

          // 1. Email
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

          // 2. Password with show/hide toggle
          _buildField(
            controller: _passwordController,
            label: 'পাসওয়ার্ড',
            icon: Icons.lock_outline,
            obscure: _hidePassword,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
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
            validator: (v) =>
                (v == null || v.isEmpty) ? 'পাসওয়ার্ড লিখুন' : null,
          ),
          const SizedBox(height: 6),

          // 3 + 4. Remember me and forgot password
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: () => setState(() => _rememberMe = !_rememberMe),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 44),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Checkbox(
                        value: _rememberMe,
                        onChanged: (v) =>
                            setState(() => _rememberMe = v ?? false),
                        activeColor: _teal,
                        checkColor: Colors.white,
                        side: const BorderSide(color: _slateHint, width: 1.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const Text(
                        'আমাকে মনে রাখুন',
                        style: TextStyle(
                          color: _slate,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ),
                ),
              ),
              TextButton(
                onPressed: () => _showMessage(
                  'পাসওয়ার্ড পুনরুদ্ধার সুবিধা পরে চালু করা হবে।',
                ),
                style: TextButton.styleFrom(
                  foregroundColor: _teal,
                  minimumSize: const Size(48, 44),
                ),
                child: const Text(
                  'পাসওয়ার্ড ভুলে গেছেন?',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
          SizedBox(height: isCompact ? 10 : 14),

          // 5. Login button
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
              'লগইন করুন',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                height: 1.3,
              ),
            ),
          ),
          SizedBox(height: isCompact ? 12 : 16),

          // 6. Divider with "অথবা"
          const Row(
            children: [
              Expanded(child: Divider(color: _slateLine, thickness: 1)),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  'অথবা',
                  style: TextStyle(
                    color: _slateSoft,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    height: 1.5,
                  ),
                ),
              ),
              Expanded(child: Divider(color: _slateLine, thickness: 1)),
            ],
          ),
          const SizedBox(height: 4),

          // 7. Create-account prompt
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Text(
                'অ্যাকাউন্ট নেই?',
                style: TextStyle(
                  color: _slateSoft,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  height: 1.5,
                ),
              ),
              TextButton(
                onPressed: _openSignup,
                style: TextButton.styleFrom(
                  foregroundColor: _teal,
                  minimumSize: const Size(48, 44),
                ),
                child: const Text(
                  'নিবন্ধন করুন',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
    TextInputType? keyboardType,
    TextInputAction? textInputAction,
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
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        enabledBorder: border(const Color.fromRGBO(255, 255, 255, 0.55)),
        focusedBorder: border(_teal, 2),
        errorBorder: border(_errorRed),
        focusedErrorBorder: border(_errorRed, 2),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// White frosted-glass card (same as the signup screen)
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
        border: Border.all(
          color: const Color.fromRGBO(0, 168, 150, 0.35),
          width: 1,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(15, 23, 42, 0.12),
            blurRadius: 36,
            offset: Offset(0, 14),
          ),
          BoxShadow(
            color: Color.fromRGBO(0, 168, 150, 0.10),
            blurRadius: 28,
          ),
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
              // Translucent white: 28% at the top, 18% at the bottom
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.fromRGBO(255, 255, 255, 0.28),
                  Color.fromRGBO(255, 255, 255, 0.18),
                ],
              ),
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
// Background photo (same image and cropping as the signup screen)
// ---------------------------------------------------------------------------

class _LoginBackground extends StatelessWidget {
  const _LoginBackground();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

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