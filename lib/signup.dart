import 'dart:io';

import 'package:dartnative/dartnative.dart';

final class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final _formKey = GlobalKey<FormState>();
  String? _email = '';
  String? _password = '';
  bool isVisible = false;
  String? _confirmPassword = '';
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 300, minWidth: 300),
            child: Form(
              key: _formKey,
              child: AutofillGroup(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Email'),
                    TextFormField(
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                      ),
                      clearButtonMode: ClearButtonMode.whileEditing,
                      keyboardType: TextInputType.emailAddress,
                      autocorrect: false,
                      autovalidateMode: AutovalidateMode.onUnfocus,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your email';
                        }
                        if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                          return 'Please enter a valid email';
                        }
                        return null;
                      },
                      initialValue: _email,
                      onChanged: (value) => _email = value,
                    ),
                    const SizedBox(height: 16),
                    const Text('Password'),
                    TextFormField(
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                      ),
                      suffixIcon: isVisible
                          ? CupertinoIcons.eye_slash
                          : CupertinoIcons.eye,
                      onSuffixIconTap: () {
                        setState(() {
                          isVisible = !isVisible;
                        });
                      },
                      clearButtonMode: ClearButtonMode.whileEditing,
                      obscureText: isVisible,
                      autocorrect: false,
                      autovalidateMode: AutovalidateMode.onUnfocus,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        if (value.length < 6) {
                          return 'Password must be at least 6 characters';
                        }
                        return null;
                      },
                      onChanged: (value) => _password = value,
                    ),
                    const SizedBox(height: 16),
                    const Text('Confirm Password'),
                    TextFormField(
                      decoration: InputDecoration(
                        border: const OutlineInputBorder(),
                      ),
                      obscureText: true,
                      initialValue: _confirmPassword,
                      autovalidateMode: AutovalidateMode.onUnfocus,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please confirm your password';
                        }
                        if (value != _password) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                      onChanged: (value) => _confirmPassword = value,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          _formKey.currentState!.save();
                          showToast(context, 'Thanks for signing up');
                        }
                      },
                      child: const Text('Sign Up'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
