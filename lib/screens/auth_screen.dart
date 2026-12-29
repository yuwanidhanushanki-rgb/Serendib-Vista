import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/localization/app_strings.dart';
import '../core/utils/validators.dart';
import '../core/widgets/common_widgets.dart';
import '../core/widgets/serendib_logo.dart';
import '../providers/app_state_provider.dart';
import '../services/login_guard.dart';
import 'main_shell.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _isSignup = false;
  bool _obscure = true;
  bool _busy = false;
  String? _lockMsg;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _lockMsg = null);
    if (await LoginGuard.isLockedOut()) {
      final secs = await LoginGuard.remainingLockoutSeconds();
      setState(() => _lockMsg = 'Too many attempts. Try again in ${secs}s.');
      return;
    }

    if (!_formKey.currentState!.validate()) {
      await LoginGuard.recordFailedAttempt();
      return;
    }

    setState(() => _busy = true);
    await LoginGuard.resetOnSuccess();
    if (!mounted) return;
    final app = context.read<AppStateProvider>();
    final displayName =
        _isSignup
            ? _nameCtrl.text.trim()
            : _emailCtrl.text.trim().split('@').first;
    await app.signIn(displayName, _emailCtrl.text.trim());
    if (!mounted) return;
    setState(() => _busy = false);
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const MainShell()));
  }

  Future<void> _guestLogin() async {
    await context.read<AppStateProvider>().signIn(
      'Sri Lanka Guest',
      'guest@serendibvista.lk',
    );
    if (!mounted) return;
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const MainShell()));
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/galle_fort.jpg',
            fit: BoxFit.cover,
            errorBuilder:
                (_, __, ___) => Container(color: AppColors.emeraldDark),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.emeraldDark.withValues(alpha: 0.45),
                  AppColors.emeraldDark.withValues(alpha: 0.88),
                ],
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [SerendibLogo(size: 46), LanguageSwitchChip()],
                  ),
                  const SizedBox(height: 28),
                  Text(
                    s.appName,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    s.tagline,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.86),
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            SegmentedButton<bool>(
                              segments: [
                                ButtonSegment(
                                  value: false,
                                  label: Text(s.login),
                                ),
                                ButtonSegment(
                                  value: true,
                                  label: Text(s.signup),
                                ),
                              ],
                              selected: {_isSignup},
                              onSelectionChanged:
                                  (sel) =>
                                      setState(() => _isSignup = sel.first),
                            ),
                            const SizedBox(height: 18),
                            if (_isSignup) ...[
                              TextFormField(
                                controller: _nameCtrl,
                                decoration: InputDecoration(
                                  labelText: s.fullName,
                                  prefixIcon: const Icon(
                                    Icons.person_outline_rounded,
                                  ),
                                ),
                                validator:
                                    (v) =>
                                        _isSignup
                                            ? requiredFieldValidator(v, 'Name')
                                            : null,
                              ),
                              const SizedBox(height: 14),
                            ],
                            TextFormField(
                              controller: _emailCtrl,
                              keyboardType: TextInputType.emailAddress,
                              decoration: InputDecoration(
                                labelText: s.email,
                                prefixIcon: const Icon(Icons.email_outlined),
                              ),
                              validator: emailValidator,
                            ),
                            const SizedBox(height: 14),
                            TextFormField(
                              controller: _passCtrl,
                              obscureText: _obscure,
                              decoration: InputDecoration(
                                labelText: s.password,
                                prefixIcon: const Icon(
                                  Icons.lock_outline_rounded,
                                ),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscure
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                  ),
                                  onPressed:
                                      () =>
                                          setState(() => _obscure = !_obscure),
                                ),
                              ),
                              validator: strongPasswordValidator,
                            ),
                            if (_lockMsg != null) ...[
                              const SizedBox(height: 10),
                              Text(
                                _lockMsg!,
                                style: const TextStyle(
                                  color: AppColors.error,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                            const SizedBox(height: 18),
                            ElevatedButton(
                              onPressed: _busy ? null : _submit,
                              child:
                                  _busy
                                      ? const SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Colors.white,
                                        ),
                                      )
                                      : Text(_isSignup ? s.signup : s.login),
                            ),
                            const SizedBox(height: 10),
                            OutlinedButton.icon(
                              onPressed: _guestLogin,
                              icon: const Icon(Icons.offline_bolt_rounded),
                              label: Text(s.guestContinue),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Password policy: min 8 chars, 1 uppercase, 1 digit. Protected by LoginGuard lockout (5 attempts).',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 11,
                                color:
                                    Theme.of(
                                      context,
                                    ).colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
