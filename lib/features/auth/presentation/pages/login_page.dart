import 'package:tabler_icons_next/tabler_icons_next.dart' as tabler;
import 'package:iran_shop_hub/core/design_system/widgets/app_icon.dart';
import 'package:iran_shop_hub/l10n/app_language.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iran_shop_hub/core/design_system/app_tokens.dart';
import 'package:iran_shop_hub/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'ali@iranshop.ir');
  final _passwordController = TextEditingController(text: 'password123');

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthBloc>().add(
          AuthLoginRequested(
            email: _emailController.text,
            password: _passwordController.text,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final demoAccounts = context.read<AuthBloc>().demoCredentials;

    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (prev, curr) =>
          curr.status == AuthStatus.authenticated && prev.status != curr.status,
      listener: (context, state) {
        if (context.canPop()) {
          context.pop();
        } else {
          context.go('/account');
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(context.strings.accountSignIn)),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  context.strings.signInWithADemoAccount,
                  style: context.textStyles.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  context.strings.chooseADemoAccountBelowOrEnter,
                  style: context.textStyles.bodyMedium?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: demoAccounts
                      .map(
                        (cred) => ActionChip(
                          avatar: const AppIcon(tabler.User.new, size: 16),
                          label: Text(cred.label),
                          onPressed: () {
                            _emailController.text = cred.email;
                            _passwordController.text = cred.password;
                          },
                        ),
                      )
                      .toList(growable: false),
                ),
                const SizedBox(height: AppSpacing.lg),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: context.strings.email,
                    prefixIcon: const AppIcon(tabler.Mail.new),
                  ),
                  validator: (v) {
                    if (v == null || !v.contains('@')) {
                      return context.strings.enterAValidEmailAddress;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: context.strings.password,
                    prefixIcon: const AppIcon(tabler.Lock.new),
                  ),
                  validator: (v) {
                    if (v == null || v.trim().length < 6) {
                      return context.strings.useAtLeastCharacters;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.md),
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (state.errorMessage != null) ...[
                          Text(
                            state.errorMessage!,
                            style: context.textStyles.bodySmall?.copyWith(
                              color: context.colors.error,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                        ],
                        FilledButton.icon(
                          onPressed: state.status == AuthStatus.loading
                              ? null
                              : _submit,
                          icon: state.status == AuthStatus.loading
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const AppIcon(tabler.Login.new, directional: true),
                          label: Text(context.strings.signIn),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
