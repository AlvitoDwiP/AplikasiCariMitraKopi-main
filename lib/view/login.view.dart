import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:server_coba/admin/mitra.adminview.dart';
import 'package:server_coba/auth/auth.service.dart';
import 'package:server_coba/shared/helpers/app_feedback.dart';
import 'package:server_coba/shared/widgets/auth_text_field.dart';
import 'package:server_coba/utils/global.color.dart';
import 'package:server_coba/view/daftar.view.dart';
import 'package:server_coba/view/home.view.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final GoogleAuth _googleAuth = GoogleAuth();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _loginWithEmail() async {
    if (_emailController.text == 'admin' &&
        _passwordController.text == 'admin123') {
      if (!mounted) {
        return;
      }

      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ViewMitraAdmin()),
      );
      return;
    }

    try {
      final value = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text,
        password: _passwordController.text,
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
        title: 'Login Error',
        message: 'An error occurred during sign-in: $error',
      );
    }
  }

  Future<void> _loginWithGoogle() async {
    try {
      final value = await _googleAuth.signInWithGoogle();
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
        title: 'Login Error',
        message: 'Google sign-in gagal: $error',
      );
    }
  }

  void _openRegister() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const Register()),
    );
  }

  void _showForgotPasswordMessage() {
    AppFeedback.showSnackBar(
      context,
      message: 'Fitur lupa password belum tersedia',
      backgroundColor: Colors.orange,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Selamat Datang",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 11),
              const Text(
                "Selamat datang kembali! Yuk login biar bisa akses fitur kita.",
                style: TextStyle(fontSize: 12),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  AuthTextField(
                    label: 'Username',
                    hintText: 'Masukkan Username',
                    controller: _emailController,
                  ),
                  const SizedBox(height: 15),
                  AuthTextField(
                    label: 'Password',
                    hintText: 'Masukkan Password',
                    controller: _passwordController,
                    obscureText: true,
                  ),
                  const SizedBox(height: 15),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const SizedBox(width: 110),
                  GestureDetector(
                    onTap: _showForgotPasswordMessage,
                    child: const Text(
                      "Forgot Password ?",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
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
                  onPressed: _loginWithEmail,
                  child: const Text("LOGIN"),
                ),
              ),
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                    backgroundColor: GlobalColors.background,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: const BorderSide(color: Colors.brown, width: 2),
                    ),
                  ),
                  onPressed: _loginWithGoogle,
                  icon: const Icon(Icons.account_circle),
                  label: const Text(
                    "Login Dengan Google",
                    style: TextStyle(color: Colors.brown),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Belum punya akun?"),
                  GestureDetector(
                    onTap: _openRegister,
                    child: const Text(
                      "Sign Up",
                      style: TextStyle(fontWeight: FontWeight.bold),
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
