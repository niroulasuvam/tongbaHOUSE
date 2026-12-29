import 'package:material_ui/material_ui.dart';
import '../../../../theme/theme.dart';

/// Gold logo, app name and tagline shown at the top of login and signup.
class AuthBrandHeader extends StatelessWidget {
  const AuthBrandHeader({super.key, this.tagline = 'The Digital Sommelier'});

  final String tagline;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Center(
      child: Column(
        children: [
          Container(
            width: 76,
            height: 76,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppTheme.primaryColor.withValues(alpha: 0.08),
              border: Border.all(color: AppTheme.primaryColor, width: 1.5),
              boxShadow: [BoxShadow(color: AppTheme.primaryColor.withValues(alpha: 0.2), blurRadius: 24)],
            ),
            child: Image.asset(
              'assets/images/Liquor-Bottle-PNG-Cutout.png',
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => const Icon(Icons.local_bar, color: AppTheme.primaryColor),
            ),
          ),
          const SizedBox(height: 16),
          Text('TONGBA HOUSE', style: textTheme.titleLarge?.copyWith(letterSpacing: 3, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(
            tagline,
            textAlign: TextAlign.center,
            style: textTheme.labelMedium?.copyWith(color: AppTheme.primaryColor, letterSpacing: 1),
          ),
        ],
      ),
    );
  }
}

/// Label shown above a form field.
class AuthFieldLabel extends StatelessWidget {
  const AuthFieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: Theme.of(context).textTheme.titleSmall),
    );
  }
}

/// Atmospheric background used behind the auth pages.
class AuthBackground extends StatelessWidget {
  const AuthBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          colors: [AppTheme.darkSurface, AppTheme.darkBackground],
          center: Alignment(0, -1),
          radius: 1.2,
        ),
      ),
      child: child,
    );
  }
}
