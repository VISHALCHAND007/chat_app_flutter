import 'package:chat_app/core/enums/ui_state.dart';
import 'package:chat_app/core/notifications/notifications.dart';
import 'package:chat_app/feature/auth/model/auth_state_model.dart';
import 'package:chat_app/feature/auth/view_model/auth_view_model.dart'
    as view_model;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthScreen extends ConsumerStatefulWidget {
  const AuthScreen({super.key});

  @override
  ConsumerState<AuthScreen> createState() {
    return _AuthScreenState();
  }
}

class _AuthScreenState extends ConsumerState<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passController = TextEditingController();

  void _validate(
    view_model.AuthStateNotifier authNotifier,
    AuthStateModel authState,
  ) {
    final isValid = _formKey.currentState?.validate();
    if (isValid != null && isValid) {
      _formKey.currentState?.save();
      FocusScope.of(context).unfocus();

      if (authState.isLogin) {
        authNotifier.login(
          email: _emailController.text.trim(),
          password: _passController.text.trim(),
        );
      } else {
        authNotifier.signup(
          email: _emailController.text.trim(),
          password: _passController.text.trim(),
          userImage: null,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(view_model.authViewModel);
    final authNotifier = ref.watch(view_model.authViewModel.notifier);

    ref.listen<AuthStateModel>(view_model.authViewModel, ((previous, next) {
      if (next.currentUIState == UiState.error) {
        Notifications.showError(context, next.errorMessage!);
        authNotifier.clearError();
      }
    }));

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const .all(20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  margin: const .fromLTRB(20, 30, 20, 20),
                  width: 150,
                  child: Image.asset('assets/images/chat.png'),
                ),
                Card(
                  child: Padding(
                    padding: const .all(20),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          ///email
                          TextFormField(
                            controller: _emailController,
                            keyboardType: .emailAddress,
                            autocorrect: false,
                            textCapitalization: .none,
                            decoration: const InputDecoration(
                              labelText: 'Email',
                              prefixIcon: Icon(Icons.email),
                            ),
                            validator: (value) {
                              if (value == null ||
                                  value.isEmpty ||
                                  !value.contains('@')) {
                                return 'Enter a valid email.';
                              }
                              return null;
                            },
                            onSaved: (value) {},
                          ),

                          ///password
                          TextFormField(
                            controller: _passController,
                            obscureText: !authState.shouldShowPassword,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              prefixIcon: const Icon(Icons.password),
                              suffixIcon: IconButton(
                                onPressed: () =>
                                    authNotifier.toggleShouldShowPassword(),
                                icon: Icon(
                                  authState.shouldShowPassword
                                      ? Icons.visibility
                                      : Icons.visibility_off,
                                ),
                              ),
                            ),
                            validator: (value) {
                              if (value == null ||
                                  value.isEmpty ||
                                  value.length < 4) {
                                return 'Password must contains at least 4 characters.';
                              }
                              return null;
                            },
                            onSaved: (value) {},
                          ),
                          const SizedBox(height: 16),
                          authState.currentUIState == UiState.loading
                              ? const CircularProgressIndicator()
                              : ElevatedButton(
                                  onPressed: () =>
                                      _validate(authNotifier, authState),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Theme.of(
                                      context,
                                    ).colorScheme.primaryContainer,
                                  ),
                                  child: Text(
                                    authState.isLogin ? 'Login' : 'Signup',
                                  ),
                                ),
                          TextButton(
                            onPressed: authNotifier.toggleIsLogin,
                            child: Text(
                              authState.isLogin
                                  ? 'Create an account'
                                  : 'Already have an account',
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
      ),
    );
  }
}
