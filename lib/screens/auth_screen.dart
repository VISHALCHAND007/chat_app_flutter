import 'package:flutter/material.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _AuthScreenState();
  }
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  var _isLogin = true;
  var _shouldShowPassword = true;

  @override
  Widget build(BuildContext context) {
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
                            keyboardType: .emailAddress,
                            autocorrect: false,
                            textCapitalization: .none,
                            decoration: const InputDecoration(
                              labelText: 'Email',
                              prefixIcon: Icon(Icons.email),
                            ),
                          ),

                          ///password
                          TextFormField(
                            obscureText: _shouldShowPassword,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              prefixIcon: const Icon(Icons.password),
                              suffixIcon: IconButton(
                                onPressed: () => setState(() {
                                  _shouldShowPassword = !_shouldShowPassword;
                                }),
                                icon: Icon(
                                  _shouldShowPassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Theme.of(context).colorScheme.primaryContainer
                            ),
                            child: Text(_isLogin ? 'Login' : 'Signup'),
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                _isLogin = !_isLogin;
                              });
                            },
                            child: Text(
                              _isLogin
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
