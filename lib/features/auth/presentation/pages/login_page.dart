import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/ig_palette.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();              // A unique key attached to the 'Form' widget so we can trigger all field 'validator' functions at once.
  final _usernameController = TextEditingController();  // Track and read what the user types into the input boxes.
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;        // Controls whether password characters are hidden as dots (true by default).
  bool _hasFormInput = false;          // Tracks whether both fields currently have text so the "Log in" text opacity can subtly brighten.

  @override
  void initState() {    // Runs once when the screen is created. Attaches '_onFieldChanged' to both controllers so it runs every time the user types or deletes a character.
    super.initState();
    _usernameController.addListener(_onFieldChanged);
    _passwordController.addListener(_onFieldChanged);
  }

  void _onFieldChanged() {
    final nextHasInput = _usernameController.text.trim().isNotEmpty &&
        _passwordController.text.isNotEmpty;
    if (nextHasInput != _hasFormInput) {
      setState(() => _hasFormInput = nextHasInput);
    }
  }

  @override
  void dispose() {
    _usernameController
      ..removeListener(_onFieldChanged)
      ..dispose();
    _passwordController
      ..removeListener(_onFieldChanged)
      ..dispose();
    super.dispose();
  }

  void _submit(bool isLoading) {
    if (isLoading) return;              // Guards against duplicate taps if a login request is already running.
    FocusScope.of(context).unfocus();   // Dismisses the on-screen keyboard ('unfocus()').

    if (!(_formKey.currentState?.validate() ?? false)) return;

    // Dispatches a 'LoginSubmitted' event to 'AuthBloc' with the trimmed username and raw password.
    context.read<AuthBloc>().add(
          LoginSubmitted(
            username: _usernameController.text.trim(),
            password: _passwordController.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: IgPalette.background,
      body: SafeArea(
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            final isLoading = state.status == AuthStatus.loading;

            return Column(
              children: [
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 28),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 400),
                        child: Form(
                          key: _formKey,  // Groups the text fields for combined validation.
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                'Instagram',
                                style: TextStyle(
                                  fontFamily: 'Billabong',
                                  fontSize: 46,
                                  letterSpacing: -0.5,
                                  color: IgPalette.textPrimary,
                                ),
                              ),
                              const SizedBox(height: 32),
                              TextFormField(
                                controller: _usernameController,
                                enabled: !isLoading,                    // Disables typing while logging in.
                                textInputAction: TextInputAction.next,  // Turns the keyboard's return key into a "Next" button that jumps focus to the password field.
                                autocorrect: false,
                                style: const TextStyle(fontSize: 14),
                                decoration: InputDecoration(
                                  hintText: 'Phone number, username, or email',
                                  hintStyle: const TextStyle(
                                    color: IgPalette.textMuted,
                                    fontSize: 13,
                                  ),
                                  filled: true,
                                  fillColor: IgPalette.fieldFill,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 14,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: const BorderSide(
                                      color: IgPalette.border,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: const BorderSide(
                                      color: IgPalette.borderFocused,
                                    ),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: const BorderSide(
                                      color: IgPalette.igDanger,
                                    ),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: const BorderSide(
                                      color: IgPalette.igDanger,
                                    ),
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Enter your username';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 12),
                              TextFormField(
                                controller: _passwordController,
                                enabled: !isLoading,
                                obscureText: _obscurePassword,
                                textInputAction: TextInputAction.done,
                                onFieldSubmitted: (_) => _submit(isLoading),  // Allows submitting the form directly from the keyboard's "Done" button.
                                style: const TextStyle(fontSize: 14),
                                decoration: InputDecoration(
                                  hintText: 'Password',
                                  hintStyle: const TextStyle(
                                    color: IgPalette.textMuted,
                                    fontSize: 13,
                                  ),
                                  filled: true,
                                  fillColor: IgPalette.fieldFill,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 14,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: const BorderSide(
                                      color: IgPalette.border,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: const BorderSide(
                                      color: IgPalette.borderFocused,
                                    ),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: const BorderSide(
                                      color: IgPalette.igDanger,
                                    ),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(6),
                                    borderSide: const BorderSide(
                                      color: IgPalette.igDanger,
                                    ),
                                  ),
                                  suffixIcon: IconButton(
                                    onPressed: isLoading
                                        ? null
                                        : () => setState(
                                              () => _obscurePassword =
                                                  !_obscurePassword,
                                            ),
                                    icon: Icon(
                                      _obscurePassword
                                          ? Icons.visibility_off_outlined
                                          : Icons.visibility_outlined,
                                      size: 20,
                                      color: IgPalette.textMuted,
                                    ),
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Enter your password';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              SizedBox(
                                width: double.infinity,
                                height: 44,
                                child: ElevatedButton(
                                  onPressed: isLoading
                                      ? null
                                      : () => _submit(isLoading),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: IgPalette.igBlue,
                                    disabledBackgroundColor:
                                        IgPalette.igBlue.withValues(alpha: 0.45),
                                    foregroundColor: IgPalette.background,
                                    disabledForegroundColor: IgPalette.background,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  child: isLoading
                                      ? const SizedBox(
                                          width: 18,
                                          height: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: IgPalette.background,
                                          ),
                                        )
                                      : Text(
                                          'Log in',
                                          style: TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: _hasFormInput
                                                ? IgPalette.background
                                                : IgPalette.background
                                                    .withValues(alpha: 0.85),
                                          ),
                                        ),
                                ),
                              ),
                              const SizedBox(height: 14),
                              TextButton(
                                onPressed: isLoading
                                    ? null
                                    : () {
                                        ScaffoldMessenger.of(context)
                                          ..hideCurrentSnackBar()
                                          ..showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                'Password recovery — Coming Soon',
                                              ),
                                            ),
                                          );
                                      },
                                child: const Text(
                                  'Forgot password?',
                                  style: TextStyle(
                                    color: IgPalette.igLinkBlue,
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              const Row(
                                children: [
                                  Expanded(
                                    child: Divider(
                                      color: IgPalette.border,
                                      thickness: 1,
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 14),
                                    child: Text(
                                      'OR',
                                      style: TextStyle(
                                        color: IgPalette.textMuted,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Divider(
                                      color: IgPalette.border,
                                      thickness: 1,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 18),
                              TextButton(
                                onPressed: isLoading
                                    ? null
                                    : () {
                                        ScaffoldMessenger.of(context)
                                          ..hideCurrentSnackBar()
                                          ..showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                'Sign up — Coming Soon',
                                              ),
                                            ),
                                          );
                                      },
                                child: const Text.rich(
                                  TextSpan(
                                    text: "Don't have an account? ",
                                    style: TextStyle(
                                      color: IgPalette.textMuted,
                                      fontSize: 13,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: 'Sign up',
                                        style: TextStyle(
                                          color: IgPalette.igBlue,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const Divider(height: 1, color: IgPalette.border),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Text(
                    'from DummyJSON Auth',
                    style: TextStyle(
                      color: IgPalette.textSubtle,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
