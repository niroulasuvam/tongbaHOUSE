import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../../../../theme/theme.dart';
import '../../../onboarding/data/age_gate_storage.dart';
import '../../../onboarding/presentation/pages/age_verification_view.dart';
import '../../../onboarding/presentation/pages/onboarding_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..forward();

  late final Animation<double> _logoScale = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0, 0.6, curve: Curves.easeOutBack),
  );
  late final Animation<double> _logoFade = CurvedAnimation(parent: _controller, curve: const Interval(0, 0.4));
  late final Animation<double> _textFade = CurvedAnimation(parent: _controller, curve: const Interval(0.4, 1));
  late final Animation<Offset> _textSlide = Tween(begin: const Offset(0, 0.3), end: Offset.zero).animate(
    CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.4, 1, curve: Curves.easeOut),
    ),
  );

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 3), _continue);
  }

  /// First launch asks for age confirmation; after that go straight to onboarding.
  Future<void> _continue() async {
    final verified = await AgeGateStorage.isVerified();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (_, _, _) => verified ? const OnboardingView() : const AgeVerificationView(),
        transitionsBuilder: (_, animation, _, child) => FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            colors: [AppTheme.darkSurface, AppTheme.darkBackground],
            center: Alignment(0, -0.2),
            radius: 1.2,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 3),
              FadeTransition(
                opacity: _logoFade,
                child: ScaleTransition(scale: _logoScale, child: const _Emblem()),
              ),
              const SizedBox(height: 32),
              FadeTransition(
                opacity: _textFade,
                child: SlideTransition(
                  position: _textSlide,
                  child: Column(
                    children: [
                      Text(
                        'TONGBA HOUSE',
                        style: textTheme.headlineLarge?.copyWith(letterSpacing: 4, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _line(),
                          const SizedBox(width: 10),
                          Text(
                            'ELEVATE YOUR SPIRITS',
                            style: textTheme.labelMedium?.copyWith(color: AppTheme.primaryColor, letterSpacing: 3),
                          ),
                          const SizedBox(width: 10),
                          _line(),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(flex: 3),
              FadeTransition(
                opacity: _textFade,
                child: Column(
                  children: [
                    const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2, color: AppTheme.primaryColor),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Please drink responsibly · 18+ only',
                      style: textTheme.labelSmall?.copyWith(color: AppTheme.textMuted),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _line() => Container(width: 24, height: 1, color: AppTheme.primaryColor.withValues(alpha: 0.6));
}

/// Gold ring with the bottle inside, used as the app's logo mark.
class _Emblem extends StatelessWidget {
  const _Emblem();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 132,
      height: 132,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppTheme.primaryColor.withValues(alpha: 0.08),
        border: Border.all(color: AppTheme.primaryColor, width: 2),
        boxShadow: [BoxShadow(color: AppTheme.primaryColor.withValues(alpha: 0.25), blurRadius: 40, spreadRadius: 2)],
      ),
      padding: const EdgeInsets.all(22),
      child: Image.asset(
        'assets/images/Liquor-Bottle-PNG-Cutout.png',
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) => const Icon(Icons.local_bar, size: 56, color: AppTheme.primaryColor),
      ),
    );
  }
}
