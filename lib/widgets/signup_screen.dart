import 'package:flutter/material.dart';
import '../api_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  final ApiService _apiService = ApiService();

  // ---------------------------------------------------------
  // 1. ДОДАНО ФУНКЦІЮ ДЛЯ ВІКНА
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
                Navigator.of(context).pop(); // Закриває саме діалогове вікно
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
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignup() async {
    if (_formKey.currentState!.validate()) {
      try {
        await _apiService.postData('signup', {
          'username': _nameController.text,
          'login': _emailController.text,
          'password': _passwordController.text,
        });

        if (!mounted) return;

        // ---------------------------------------------------------
        // 2. ВИКЛИК ФУНКЦІЇ ТУТ
        // ---------------------------------------------------------
        _showDialog(context, "Registration successful");

        // SnackBar можна прибрати, якщо він більше не потрібен
        // ScaffoldMessenger.of(context).showSnackBar(
        //   const SnackBar(content: Text('Реєстрація успішна! Дані відправлено.')),
        // );

      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Помилка: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Реєстрація")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Icon(Icons.person_add, size: 80, color: Colors.teal),
              const SizedBox(height: 20),

              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: "Ім'я користувача"),
                validator: (value) => value!.isEmpty ? "Ім'я обов'язкове" : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Логін (Email)'),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Введіть логін';
                  final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                  if (!emailRegex.hasMatch(value)) return 'Некоректний Email';
                  return null;
                },
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Пароль'),
                validator: (value) => (value != null && value.length >= 7)
                    ? null
                    : 'Пароль має містити мінімум 7 символів',
              ),
              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: _handleSignup,
                child: const Text("ПІДТВЕРДИТИ"),
              ),
              const SizedBox(height: 10),

              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("НАЗАД"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}