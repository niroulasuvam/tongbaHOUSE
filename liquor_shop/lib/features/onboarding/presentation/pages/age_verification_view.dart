import 'package:material_ui/material_ui.dart';
import '../../../../theme/theme.dart';
import '../../data/age_gate_storage.dart';
import 'onboarding_view.dart';

/// Asks the user to confirm they are 18 or older before entering the app.
class AgeVerificationView extends StatefulWidget {
  const AgeVerificationView({super.key});

  @override
  State<AgeVerificationView> createState() => _AgeVerificationViewState();
}

class _AgeVerificationViewState extends State<AgeVerificationView> {
  bool _denied = false;

  Future<void> _confirm() async {
    await AgeGateStorage.setVerified();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 400),
        pageBuilder: (_, _, _) => const OnboardingView(),
        transitionsBuilder: (_, animation, _, child) => FadeTransition(opacity: animation, child: child),
      ),
    );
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
            center: Alignment(0, -0.4),
            radius: 1.2,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _denied ? _buildDenied(textTheme) : _buildQuestion(textTheme),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuestion(TextTheme textTheme) {
    return Column(
      key: const ValueKey('question'),
      children: [
        const Spacer(),
        const _AgeBadge(label: '${AgeGateStorage.minimumAge}+'),
        const SizedBox(height: 32),
        Text('Are you 18 or older?', style: textTheme.headlineMedium, textAlign: TextAlign.center),
        const SizedBox(height: 12),
        Text(
          'Tongba House sells alcoholic drinks. You must be of legal drinking age to enter.',
          style: textTheme.bodyLarge?.copyWith(color: AppTheme.textMuted, height: 1.5),
          textAlign: TextAlign.center,
        ),
        const Spacer(),
        SizedBox(
          width: double.infinity,
          height: 54,
          child: ElevatedButton(
            onPressed: _confirm,
            style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
            child: const Text("Yes, I'm 18 or older"),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 54,
          child: OutlinedButton(
            onPressed: () => setState(() => _denied = true),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppTheme.darkBorder),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: Text('No, I am under 18', style: textTheme.labelLarge?.copyWith(color: AppTheme.textPrimary)),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'By entering you agree to drink responsibly.',
          style: textTheme.labelSmall?.copyWith(color: AppTheme.textMuted),
        ),
      ],
    );
  }

  Widget _buildDenied(TextTheme textTheme) {
    return Column(
      key: const ValueKey('denied'),
      children: [
        const Spacer(),
        const Icon(Icons.no_drinks_outlined, size: 72, color: AppTheme.error),
        const SizedBox(height: 24),
        Text('Sorry, you can\'t enter yet', style: textTheme.headlineSmall, textAlign: TextAlign.center),
        const SizedBox(height: 12),
        Text(
          'You must be at least 18 years old to use Tongba House. Please come back when you are of legal drinking age.',
          style: textTheme.bodyLarge?.copyWith(color: AppTheme.textMuted, height: 1.5),
          textAlign: TextAlign.center,
        ),
        const Spacer(),
        TextButton(
          onPressed: () => setState(() => _denied = false),
          child: Text('Go back', style: textTheme.labelLarge?.copyWith(color: AppTheme.primaryColor)),
        ),
      ],
    );
  }
}

class _AgeBadge extends StatelessWidget {
  const _AgeBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 132,
      height: 132,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppTheme.primaryColor.withValues(alpha: 0.08),
        border: Border.all(color: AppTheme.primaryColor, width: 2),
        boxShadow: [BoxShadow(color: AppTheme.primaryColor.withValues(alpha: 0.25), blurRadius: 40)],
      ),
      child: Text(
        label,
        style: Theme.of(
          context,
        ).textTheme.displaySmall?.copyWith(color: AppTheme.primaryColor, fontWeight: FontWeight.w700),
      ),
    );
  }
}
