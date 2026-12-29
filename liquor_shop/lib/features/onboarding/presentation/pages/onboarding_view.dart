import 'package:material_ui/material_ui.dart';
import '../../../../theme/theme.dart';
import '../../../auth/presentation/pages/login_view.dart';

class _Slide {
  const _Slide({required this.icon, required this.title, required this.description});

  final IconData icon;
  final String title;
  final String description;
}

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const List<_Slide> _slides = [
    _Slide(
      icon: Icons.wine_bar_outlined,
      title: 'Curated Collections',
      description: 'Discover premium spirits and wines hand-picked by our digital sommeliers.',
    ),
    _Slide(
      icon: Icons.psychology_outlined,
      title: 'Smart Recommendations',
      description: 'Get personalized suggestions based on your unique taste profile and palate.',
    ),
    _Slide(
      icon: Icons.local_shipping_outlined,
      title: 'Fast & Secure Delivery',
      description: 'Age-verified delivery straight to your door with secure packaging.',
    ),
  ];

  bool get _isLastPage => _currentPage == _slides.length - 1;

  void _goToLogin() {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, _, _) => const LoginView(),
        transitionsBuilder: (_, animation, _, child) => FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  void _nextOrFinish() {
    if (_isLastPage) {
      _goToLogin();
    } else {
      _pageController.nextPage(duration: const Duration(milliseconds: 350), curve: Curves.easeInOut);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppTheme.darkSurface, AppTheme.darkBackground],
            begin: Alignment.topCenter,
            end: Alignment(0, 0.4),
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Brand and Skip
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 12, 0),
                child: Row(
                  children: [
                    const Icon(Icons.local_bar, size: 20, color: AppTheme.primaryColor),
                    const SizedBox(width: 8),
                    Text('Tongba House', style: textTheme.titleSmall?.copyWith(letterSpacing: 1)),
                    const Spacer(),
                    AnimatedOpacity(
                      opacity: _isLastPage ? 0 : 1,
                      duration: const Duration(milliseconds: 200),
                      child: TextButton(
                        onPressed: _isLastPage ? null : _goToLogin,
                        child: Text('Skip', style: textTheme.labelLarge?.copyWith(color: AppTheme.textMuted)),
                      ),
                    ),
                  ],
                ),
              ),

              // Slides
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (page) => setState(() => _currentPage = page),
                  itemCount: _slides.length,
                  itemBuilder: (context, index) => _SlideView(slide: _slides[index], step: index + 1),
                ),
              ),

              // Dots and Next / Get Started
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                child: Row(
                  children: [
                    for (var i = 0; i < _slides.length; i++)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.only(right: 6),
                        height: 8,
                        width: _currentPage == i ? 28 : 8,
                        decoration: BoxDecoration(
                          color: _currentPage == i ? AppTheme.primaryColor : AppTheme.darkBorder,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    const Spacer(),
                    ElevatedButton.icon(
                      onPressed: _nextOrFinish,
                      iconAlignment: IconAlignment.end,
                      icon: Icon(_isLastPage ? Icons.check_rounded : Icons.arrow_forward_rounded, size: 20),
                      label: Text(_isLastPage ? 'Get Started' : 'Next'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                        shape: const StadiumBorder(),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SlideView extends StatelessWidget {
  const _SlideView({required this.slide, required this.step});

  final _Slide slide;
  final int step;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: _Illustration(icon: slide.icon)),
          const SizedBox(height: 48),
          Text('0$step / 03', style: textTheme.labelMedium?.copyWith(color: AppTheme.primaryColor, letterSpacing: 2)),
          const SizedBox(height: 12),
          Text(slide.title, style: textTheme.headlineMedium),
          const SizedBox(height: 12),
          Text(slide.description, style: textTheme.bodyLarge?.copyWith(color: AppTheme.textMuted, height: 1.5)),
        ],
      ),
    );
  }
}

/// Icon inside soft gold rings.
class _Illustration extends StatelessWidget {
  const _Illustration({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    Widget ring(double size, double alpha) => Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppTheme.primaryColor.withValues(alpha: alpha),
        border: Border.all(color: AppTheme.primaryColor.withValues(alpha: alpha * 2)),
      ),
    );

    return SizedBox(
      width: 240,
      height: 240,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ring(240, 0.04),
          ring(180, 0.07),
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppTheme.darkSurface,
              border: Border.all(color: AppTheme.primaryColor, width: 2),
              boxShadow: [BoxShadow(color: AppTheme.primaryColor.withValues(alpha: 0.25), blurRadius: 30)],
            ),
            child: Icon(icon, size: 56, color: AppTheme.primaryColor),
          ),
        ],
      ),
    );
  }
}
