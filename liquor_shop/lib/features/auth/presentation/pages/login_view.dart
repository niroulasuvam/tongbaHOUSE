import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:liquor_shop/features/dashboard/presentation/pages/dashboard_view.dart';
import 'signup_view.dart';
import '../../../../theme/theme.dart';
import '../state/auth_state.dart';
import '../view_model/auth_viewmodel.dart';

class LoginView extends ConsumerStatefulWidget {
  const LoginView({super.key});

  @override
  ConsumerState<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends ConsumerState<LoginView> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _canUseBiometrics = false;

  @override
  void initState() {
    super.initState();
    ref.read(authViewModelProvider.notifier).canUseBiometricLogin().then((available) {
      if (mounted) setState(() => _canUseBiometrics = available);
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showMessage(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message), backgroundColor: isError ? AppTheme.error : null));
  }

  void _submit() {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    if (email.isEmpty || password.isEmpty) {
      _showMessage('Please enter email and password', isError: true);
      return;
    }
    FocusScope.of(context).unfocus();
    ref.read(authViewModelProvider.notifier).login(email: email, password: password);
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authViewModelProvider);
    final isLoading = authState.status == AuthStatus.loading;
    final textTheme = Theme.of(context).textTheme;

    ref.listen<AuthState>(authViewModelProvider, (previous, next) {
      // Only react to the *transition* into authenticated, not any later
      // state change (e.g. avatar upload) that happens while still logged in.
      if (previous?.status != AuthStatus.authenticated && next.status == AuthStatus.authenticated) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const DashboardView()));
      }
    });

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            colors: [AppTheme.darkSurface, AppTheme.darkBackground],
            center: Alignment(0, -1),
            radius: 1.2,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Brand
                const Center(child: _BrandMark()),
                const SizedBox(height: 16),
                Center(
                  child: Text(
                    'TONGBA HOUSE',
                    style: textTheme.titleLarge?.copyWith(letterSpacing: 3, fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(height: 4),
                Center(
                  child: Text(
                    'The Digital Sommelier',
                    style: textTheme.labelMedium?.copyWith(color: AppTheme.primaryColor, letterSpacing: 1),
                  ),
                ),
                const SizedBox(height: 40),

                // Heading
                Text('Welcome back', style: textTheme.headlineMedium),
                const SizedBox(height: 4),
                Text(
                  'Sign in to continue to your account.',
                  style: textTheme.bodyMedium?.copyWith(color: AppTheme.textMuted),
                ),
                const SizedBox(height: 28),

                // Fields
                const _FieldLabel('Email Address'),
                TextField(
                  controller: _emailController,
                  enabled: !isLoading,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.email],
                  decoration: const InputDecoration(
                    hintText: 'you@example.com',
                    prefixIcon: Icon(Icons.email_outlined, color: AppTheme.textMuted),
                  ),
                ),
                const SizedBox(height: 20),
                const _FieldLabel('Password'),
                TextField(
                  controller: _passwordController,
                  enabled: !isLoading,
                  obscureText: _obscurePassword,
                  textInputAction: TextInputAction.done,
                  autofillHints: const [AutofillHints.password],
                  onSubmitted: (_) => _submit(),
                  decoration: InputDecoration(
                    hintText: '••••••••',
                    prefixIcon: const Icon(Icons.lock_outline, color: AppTheme.textMuted),
                    suffixIcon: IconButton(
                      tooltip: _obscurePassword ? 'Show password' : 'Hide password',
                      icon: Icon(
                        _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                        color: AppTheme.textMuted,
                      ),
                      onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => _showMessage('Password reset is coming in Sprint 3'),
                    child: Text(
                      'Forgot password?',
                      style: textTheme.labelLarge?.copyWith(color: AppTheme.primaryColor),
                    ),
                  ),
                ),

                if (authState.status == AuthStatus.error) ...[
                  _ErrorBanner(message: authState.message ?? 'Login failed'),
                  const SizedBox(height: 16),
                ] else
                  const SizedBox(height: 8),

                // Login
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: isLoading ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    child: isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(AppTheme.onPrimary),
                            ),
                          )
                        : const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('LOGIN', style: TextStyle(letterSpacing: 1.5)),
                              SizedBox(width: 8),
                              Icon(Icons.arrow_forward, size: 18),
                            ],
                          ),
                  ),
                ),
                const SizedBox(height: 24),

                // Other sign-in options
                Row(
                  children: [
                    const Expanded(child: Divider(color: AppTheme.darkBorder)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'or continue with',
                        style: textTheme.labelMedium?.copyWith(color: AppTheme.textMuted),
                      ),
                    ),
                    const Expanded(child: Divider(color: AppTheme.darkBorder)),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: _SocialButton(
                        onPressed: isLoading ? null : () => ref.read(authViewModelProvider.notifier).loginWithGoogle(),
                        icon: Image.asset(
                          'assets/images/google_logo.png',
                          height: 18,
                          width: 18,
                          errorBuilder: (_, _, _) => const Icon(Icons.g_mobiledata, size: 24, color: Color(0xFF4285F4)),
                        ),
                        label: 'Google',
                      ),
                    ),
                    if (_canUseBiometrics) ...[
                      const SizedBox(width: 12),
                      Expanded(
                        child: _SocialButton(
                          onPressed: isLoading
                              ? null
                              : () => ref.read(authViewModelProvider.notifier).loginWithBiometrics(),
                          icon: const Icon(Icons.fingerprint, color: AppTheme.primaryColor),
                          label: 'Fingerprint',
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 32),

                // Register
                Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("Don't have an account? ", style: textTheme.bodyMedium?.copyWith(color: AppTheme.textMuted)),
                      GestureDetector(
                        onTap: () => Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => const SignupView()),
                        ),
                        child: Text(
                          'Register',
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark();

  @override
  Widget build(BuildContext context) {
    return Container(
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
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: Theme.of(context).textTheme.titleSmall),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.error.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.error),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline, color: AppTheme.error, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(message, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppTheme.error)),
          ),
        ],
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({required this.onPressed, required this.icon, required this.label});

  final VoidCallback? onPressed;
  final Widget icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(50),
        backgroundColor: AppTheme.darkSurface,
        side: const BorderSide(color: AppTheme.darkBorder),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon,
          const SizedBox(width: 10),
          Text(label, style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppTheme.textPrimary)),
        ],
      ),
    );
  }
}
