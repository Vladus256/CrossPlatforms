import 'package:flutter/material.dart';
import '../api_service.dart';
import 'signup_screen.dart';
import 'reset_password_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();

  final ApiService _apiService = ApiService();

  // ---------------------------------------------------------
  // 1. ВСТАВИТИ ФУНКЦІЮ ОСЬ ТУТ (перед dispose або _handleLogin)
  // ---------------------------------------------------------
  void _showDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Success"),
          content: Text(message),
          actions: [
            TextButton(
              child: const Text("OK"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
  // ---------------------------------------------------------

  @override
  void dispose() {
    _loginController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      try {
        await _apiService.postData('login', {
          'login': _loginController.text,
          'password': _passwordController.text,
        });

        if (!mounted) return;

        // ---------------------------------------------------------
        // 2. ВИКЛИКАТИ ФУНКЦІЮ ОСЬ ТУТ (після успішного запиту)
        // ---------------------------------------------------------
        _showDialog(context, "Login successful");

        // (Можна залишити або видалити SnackBar, якщо він не потрібен)
        // ScaffoldMessenger.of(context).showSnackBar(...);

      } catch (e) {
        if (!mounted) return; // Перевірка mounted перед показом помилки
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Помилка відправки: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Авторизація")),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.login, size: 80, color: Colors.teal),
                const SizedBox(height: 30),

                TextFormField(
                  controller: _loginController,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Введіть Email';
                    if (!value.contains('@')) return 'Некоректний Email';
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Пароль',
                    prefixIcon: Icon(Icons.lock),
                  ),
                  validator: (value) {
                    if (value == null || value.length < 7) {
                      return 'Мінімум 7 символів';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),

                ElevatedButton(
                  onPressed: _handleLogin,
                  child: const Text("УВІЙТИ"),
                ),
                const SizedBox(height: 16),

                OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SignupScreen()),
                    );
                  },
                  child: const Text("ЗАРЕЄСТРУВАТИСЯ"),
                ),

                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ResetPasswordScreen()),
                    );
                  },
                  child: const Text("Забули пароль?"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}