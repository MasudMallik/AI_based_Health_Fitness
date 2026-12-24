import 'package:flutter/material.dart';
import 'package:fitness_app/screens/login_screen.dart';
import 'package:fitness_app/screens/signup_screen.dart';
import 'package:fitness_app/screens/splash_screen.dart' show HeartPulsePainter;

// Core palette
const Color _teal = Color(0xFF00A896);
const Color _emerald = Color(0xFF02C39A);
const Color _mint = Color(0xFFF0FDF4);
const Color _slate = Color(0xFF0F172A);
const Color _ice = Color(0xFFF8FAFC);

// Deep Slate at different opacities (for softer text)
const Color _slateSoft = Color.fromRGBO(15, 23, 42, 0.75);
const Color _slateFaint = Color.fromRGBO(15, 23, 42, 0.55);

void _openSignup(BuildContext context) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => const SignupScreen()),
  );
}

void _openLogin(BuildContext context) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
  );
}

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _slate,
      body: Stack(
        children: [
          // 1) Realistic landscape photo
          const Positioned.fill(child: _HeroBackground()),

          // 2) Subtle shade at the top so the white headline stays readable
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color.fromRGBO(15, 23, 42, 0.30),
                    Color.fromRGBO(15, 23, 42, 0.0),
                  ],
                  stops: [0.0, 0.40],
                ),
              ),
            ),
          ),

          // 3) Content
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final isWide = width >= 820;
                final headlineSize = (width * 0.05).clamp(34.0, 60.0);
                final subtitleSize = (width * 0.025).clamp(16.0, 21.0);
                final sidePadding = width < 600 ? 14.0 : 24.0;

                return SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints:
                        BoxConstraints(minHeight: constraints.maxHeight),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.0, end: 1.0),
                      duration: const Duration(milliseconds: 900),
                      curve: Curves.easeOut,
                      builder: (context, value, child) =>
                          Opacity(opacity: value, child: child),
                      child: Column(
                        // Top group stays at the top, panel sits at the bottom.
                        // If the screen is short, the page simply scrolls.
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // ---- Top group: headline, subtitle, button ----
                          Column(
                            children: [
                              SizedBox(height: isWide ? 36 : 28),

                              // Headline (two lines)
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                child: Text.rich(
                                  const TextSpan(
                                    children: [
                                      TextSpan(
                                        text: 'সুস্থ থাকুন,\n',
                                        style: TextStyle(color: _ice),
                                      ),
                                      TextSpan(
                                        text: 'ভালো থাকুন',
                                        style: TextStyle(color: _emerald),
                                      ),
                                    ],
                                  ),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: headlineSize,
                                    fontWeight: FontWeight.w700,
                                    height: 1.4,
                                    shadows: const [
                                      Shadow(
                                        color: Color.fromRGBO(15, 23, 42, 0.40),
                                        blurRadius: 14,
                                        offset: Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),

                              // Subtitle
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 24),
                                child: ConstrainedBox(
                                  constraints:
                                      const BoxConstraints(maxWidth: 560),
                                  child: Text(
                                    'আপনার সুস্থ জীবনের যাত্রা শুরু হোক আজ থেকেই।',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: _ice,
                                      fontSize: subtitleSize,
                                      height: 1.6,
                                      shadows: const [
                                        Shadow(
                                          color:
                                              Color.fromRGBO(15, 23, 42, 0.40),
                                          blurRadius: 10,
                                          offset: Offset(0, 1),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),

                              // Primary call-to-action
                              ElevatedButton(
                                onPressed: () => _openSignup(context),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _teal,
                                  foregroundColor: Colors.white,
                                  elevation: 8,
                                  shadowColor: _teal,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 28,
                                    vertical: 18,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'যাত্রা শুরু করুন',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        height: 1.3,
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Icon(Icons.arrow_forward_rounded, size: 22),
                                  ],
                                ),
                              ),

                              // Minimum gap before the panel
                              const SizedBox(height: 40),
                            ],
                          ),

                          // ---- Bottom: floating panel ----
                          Padding(
                            padding: EdgeInsets.fromLTRB(
                              sidePadding,
                              0,
                              sidePadding,
                              20,
                            ),
                            child: _FloatingPanel(isWide: isWide),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Floating panel
// ---------------------------------------------------------------------------

class _FloatingPanel extends StatelessWidget {
  const _FloatingPanel({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    const links = _PanelLinks();

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 1000),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(isWide ? 36 : 22),
        decoration: BoxDecoration(
          color: const Color.fromRGBO(240, 253, 244, 0.94), // Soft Mint
          borderRadius: BorderRadius.circular(isWide ? 36 : 28),
          boxShadow: const [
            BoxShadow(
              color: Color.fromRGBO(15, 23, 42, 0.25),
              blurRadius: 40,
              offset: Offset(0, 16),
            ),
          ],
        ),
        child: isWide
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _PanelMain(isWide: isWide)),
                  const SizedBox(width: 32),
                  links,
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _PanelMain(isWide: isWide),
                  const SizedBox(height: 24),
                  links,
                ],
              ),
      ),
    );
  }
}

class _PanelMain extends StatelessWidget {
  const _PanelMain({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final primaryButton = ElevatedButton(
      onPressed: () => _openSignup(context),
      style: ElevatedButton.styleFrom(
        backgroundColor: _teal,
        foregroundColor: Colors.white,
        elevation: 0,
        minimumSize: const Size(0, 50),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      child: const Text(
        'যাত্রা শুরু করুন',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    );

    final loginButton = OutlinedButton(
      onPressed: () => _openLogin(context),
      style: OutlinedButton.styleFrom(
        foregroundColor: _slate,
        minimumSize: const Size(0, 50),
        padding: const EdgeInsets.symmetric(horizontal: 24),
        side: const BorderSide(color: Color.fromRGBO(15, 23, 42, 0.35)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      child: const Text(
        'লগইন করুন',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Logo + app name
        Row(
          children: [
            CustomPaint(
              size: const Size(44, 44),
              painter: HeartPulsePainter(glow: 0),
            ),
            const SizedBox(width: 12),
            const Flexible(
              child: Text(
                'AI Fitness',
                style: TextStyle(
                  color: _slate,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),

        // Tagline
        Text(
          'চলুন, এগিয়ে যাই',
          style: TextStyle(
            color: _slate,
            fontSize: isWide ? 36 : 28,
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 22),

        // Buttons: side by side on wide screens, full width on small ones
        if (isWide)
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [primaryButton, loginButton],
          )
        else
          Column(
            children: [
              SizedBox(width: double.infinity, child: primaryButton),
              const SizedBox(height: 12),
              SizedBox(width: double.infinity, child: loginButton),
            ],
          ),

        SizedBox(height: isWide ? 40 : 24),

        // Copyright
        const Text(
          '© ২০২৬ AI Fitness। সর্বস্বত্ব সংরক্ষিত।',
          style: TextStyle(color: _slateFaint, fontSize: 13, height: 1.5),
        ),
      ],
    );
  }
}

class _PanelLinks extends StatelessWidget {
  const _PanelLinks();

  @override
  Widget build(BuildContext context) {
    return const Wrap(
      spacing: 44,
      runSpacing: 24,
      children: [
        _LinkColumn(
          title: 'জানুন',
          items: [
            'ব্যায়ামের নির্দেশনা',
            'সুস্থ জীবনযাপন',
            'স্থানীয় কার্যক্রম',
          ],
        ),
        _LinkColumn(
          title: 'সহায়তা',
          items: [
            'যোগাযোগ করুন',
            'গোপনীয়তা নীতি',
          ],
        ),
      ],
    );
  }
}

class _LinkColumn extends StatelessWidget {
  const _LinkColumn({required this.title, required this.items});

  final String title;
  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: _slate,
            fontSize: 15,
            fontWeight: FontWeight.w700,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 8),
        for (final item in items)
          InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('এই পাতাটি শীঘ্রই আসছে।')),
              );
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                item,
                style: const TextStyle(
                  color: _slateSoft,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Background: the landscape photo, full screen
// ---------------------------------------------------------------------------

class _HeroBackground extends StatelessWidget {
  const _HeroBackground();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    // BoxFit.cover crops the photo to fill the screen. The alignment decides
    // which part we keep:
    //  - x: the runners sit slightly right of center, so shift a little right
    //    on narrow phones (where the sides get cropped the most).
    //  - y: lean toward the bottom so the hills and runners stay in view
    //    when the window is wide and short.
    final alignment = width < 600
        ? const Alignment(0.12, 0.5)
        : const Alignment(0.0, 0.5);

    return Image.asset(
      'assets/images/hero.png',
      fit: BoxFit.cover,
      alignment: alignment,
      // If the file is missing, show plain Deep Slate instead of crashing.
      errorBuilder: (context, error, stackTrace) =>
          const ColoredBox(color: _slate),
    );
  }
}