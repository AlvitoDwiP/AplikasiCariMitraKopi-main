import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:server_coba/shared/helpers/app_feedback.dart';
import 'package:server_coba/shared/widgets/auth_text_field.dart';
import 'package:server_coba/utils/global.color.dart';

import 'home.view.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    final inputUsername = _usernameController.text;
    final inputPassword = _passwordController.text;
    final password2 = _confirmPasswordController.text;

    if (inputPassword != password2) {
      await AppFeedback.showErrorDialog(
        context,
        title: 'Invalid Password',
        message: 'Password and Confirmation Password do not match.',
      );
      return;
    }

    try {
      final value = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: inputUsername,
        password: inputPassword,
      );

      if (!mounted || value.user == null) {
        return;
      }

      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const Homepage()),
      );
    } catch (error) {
      if (!mounted) {
        return;
      }

      await AppFeedback.showErrorDialog(
        context,
        title: 'Sign-up Error',
        message: 'An error occurred during sign-up: $error',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: GlobalColors.background,
      body: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Hello! Register to get started',
                style: TextStyle(
                  color: GlobalColors.button,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 11),
              const SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  AuthTextField(
                    label: 'Email',
                    hintText: 'Masukkan Email',
                    controller: _usernameController,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 15),
                  AuthTextField(
                    label: 'Password',
                    hintText: 'Masukkan Password',
                    controller: _passwordController,
                    obscureText: true,
                  ),
                  const SizedBox(height: 15),
                  AuthTextField(
                    label: 'Konfirmasi Password',
                    hintText: 'Konfirmasi Password',
                    controller: _confirmPasswordController,
                    obscureText: true,
                  ),
                  const SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 15,
                        ),
                        backgroundColor: GlobalColors.button,
                      ),
                      onPressed: _register,
                      child: const Text("REGISTER"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
