import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'login_view.dart';
import '../../../../theme/theme.dart';
import '../state/auth_state.dart';
import '../view_model/auth_viewmodel.dart';
import '../widgets/auth_widgets.dart';

class SignupView extends ConsumerStatefulWidget {
  const SignupView({super.key});

  @override
  ConsumerState<SignupView> createState() => _SignupViewState();
}

class _SignupViewState extends ConsumerState<SignupView> {
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _ageVerified = false;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message), backgroundColor: AppTheme.error));
  }

  void _submit() {
    final fullName = _fullNameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (fullName.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      return _showError('Please fill all fields');
    }
    if (!_ageVerified) return _showError('You must confirm you are 18 or older');
    if (password != confirmPassword) return _showError('Passwords do not match');
    if (password.length < 6) return _showError('Password must be at least 6 characters');

    FocusScope.of(context).unfocus();
    ref
        .read(authViewModelProvider.notifier)
        .register(fullName: fullName, email: email, password: password, ageVerified: _ageVerified);
  }

  void _goToLogin() {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginView()));
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authViewModelProvider);
    final isLoading = authState.status == AuthStatus.loading;
    final textTheme = Theme.of(context).textTheme;

    ref.listen<AuthState>(authViewModelProvider, (previous, next) {
      if (next.status == AuthStatus.registered) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.message ?? 'Account created successfully!'), backgroundColor: AppTheme.success),
        );
        final navigator = Navigator.of(context);
        Future.delayed(const Duration(seconds: 1), () {
          if (mounted) navigator.pushReplacement(MaterialPageRoute(builder: (context) => const LoginView()));
        });
      } else if (next.status == AuthStatus.error) {
        _showError(next.message ?? 'Registration failed');
      }
    });

    return Scaffold(
      body: AuthBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AuthBrandHeader(tagline: 'Join our curated community of enthusiasts.'),
                const SizedBox(height: 32),

                Text('Create Account', style: textTheme.headlineMedium),
                const SizedBox(height: 4),
                Text('It only takes a minute.', style: textTheme.bodyMedium?.copyWith(color: AppTheme.textMuted)),
                const SizedBox(height: 24),

                const AuthFieldLabel('Full Name'),
                TextField(
                  controller: _fullNameController,
                  enabled: !isLoading,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.name],
                  decoration: const InputDecoration(
                    hintText: 'Jane Doe',
                    prefixIcon: Icon(Icons.person_outline, color: AppTheme.textMuted),
                  ),
                ),
                const SizedBox(height: 18),
                const AuthFieldLabel('Email Address'),
                TextField(
                  controller: _emailController,
                  enabled: !isLoading,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.email],
                  decoration: const InputDecoration(
                    hintText: 'something@example.com',
                    prefixIcon: Icon(Icons.email_outlined, color: AppTheme.textMuted),
                  ),
                ),
                const SizedBox(height: 18),
                const AuthFieldLabel('Password'),
                _PasswordField(
                  controller: _passwordController,
                  obscure: _obscurePassword,
                  enabled: !isLoading,
                  onToggle: () => setState(() => _obscurePassword = !_obscurePassword),
                  onChanged: (_) => setState(() {}),
                ),
                _PasswordStrength(password: _passwordController.text),
                const SizedBox(height: 18),
                const AuthFieldLabel('Confirm Password'),
                _PasswordField(
                  controller: _confirmPasswordController,
                  obscure: _obscureConfirmPassword,
                  enabled: !isLoading,
                  textInputAction: TextInputAction.done,
                  onToggle: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
                ),
                const SizedBox(height: 16),

                // 18+ confirmation
                Container(
                  decoration: BoxDecoration(
                    color: _ageVerified ? AppTheme.primaryColor.withValues(alpha: 0.08) : AppTheme.darkSurface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: _ageVerified ? AppTheme.primaryColor : AppTheme.darkBorder),
                  ),
                  child: Material(
                    type: MaterialType.transparency,
                    child: CheckboxListTile(
                      value: _ageVerified,
                      onChanged: isLoading ? null : (value) => setState(() => _ageVerified = value ?? false),
                      controlAffinity: ListTileControlAffinity.leading,
                      activeColor: AppTheme.primaryColor,
                      checkColor: AppTheme.onPrimary,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      title: Text('I confirm I am 18 years of age or older', style: textTheme.bodyMedium),
                      subtitle: Text(
                        'You must be of legal drinking age to buy from Tongba House.',
                        style: textTheme.bodySmall?.copyWith(color: AppTheme.textMuted),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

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
                        : const Text('REGISTER', style: TextStyle(letterSpacing: 1.5)),
                  ),
                ),
                const SizedBox(height: 24),

                Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Already have an account? ',
                        style: textTheme.bodyMedium?.copyWith(color: AppTheme.textMuted),
                      ),
                      GestureDetector(
                        onTap: _goToLogin,
                        child: Text(
                          'Login',
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: Text(
                    '© 2026 Tongba House. All rights reserved.',
                    style: textTheme.labelSmall?.copyWith(color: AppTheme.textMuted),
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

class _PasswordField extends StatelessWidget {
  const _PasswordField({
    required this.controller,
    required this.obscure,
    required this.onToggle,
    required this.enabled,
    this.onChanged,
    this.textInputAction = TextInputAction.next,
  });

  final TextEditingController controller;
  final bool obscure;
  final VoidCallback onToggle;
  final bool enabled;
  final ValueChanged<String>? onChanged;
  final TextInputAction textInputAction;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      enabled: enabled,
      obscureText: obscure,
      onChanged: onChanged,
      textInputAction: textInputAction,
      autofillHints: const [AutofillHints.newPassword],
      decoration: InputDecoration(
        hintText: '••••••••',
        prefixIcon: const Icon(Icons.lock_outline, color: AppTheme.textMuted),
        suffixIcon: IconButton(
          tooltip: obscure ? 'Show password' : 'Hide password',
          icon: Icon(obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: AppTheme.textMuted),
          onPressed: onToggle,
        ),
      ),
    );
  }
}

/// Three-step strength bar shown under the password while typing.
class _PasswordStrength extends StatelessWidget {
  const _PasswordStrength({required this.password});

  final String password;

  /// 0 = empty, 1 = weak, 2 = okay, 3 = strong.
  static int score(String password) {
    if (password.isEmpty) return 0;
    if (password.length < 6) return 1;
    final hasLetter = password.contains(RegExp('[A-Za-z]'));
    final hasDigit = password.contains(RegExp('[0-9]'));
    return password.length >= 10 && hasLetter && hasDigit ? 3 : 2;
  }

  @override
  Widget build(BuildContext context) {
    final level = score(password);
    if (level == 0) return const SizedBox.shrink();
    const labels = ['', 'Weak', 'Okay', 'Strong'];
    const colors = [AppTheme.darkBorder, AppTheme.error, AppTheme.primaryColor, AppTheme.success];
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        children: [
          for (var i = 1; i <= 3; i++)
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 4,
                margin: const EdgeInsets.only(right: 6),
                decoration: BoxDecoration(
                  color: i <= level ? colors[level] : AppTheme.darkBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          const SizedBox(width: 6),
          Text(labels[level], style: Theme.of(context).textTheme.labelSmall?.copyWith(color: colors[level])),
        ],
      ),
    );
  }
}
