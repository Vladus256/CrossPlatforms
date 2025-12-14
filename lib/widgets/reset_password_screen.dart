import 'package:flutter/material.dart';
import '../api_service.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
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
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _handleReset() async {
    if (_formKey.currentState!.validate()) {
      try {
        await _apiService.postData('reset_password', {
          'email': _emailController.text,
        });

        if (!mounted) return;

        // ---------------------------------------------------------
        // 2. ВИКЛИК ФУНКЦІЇ ТУТ
        // ---------------------------------------------------------
        _showDialog(context, "Password reset email sent");

        // SnackBar можна прибрати
        // ScaffoldMessenger.of(context).showSnackBar(
        //   const SnackBar(content: Text('Запит на скидання відправлено!')),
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
      appBar: AppBar(title: const Text("Відновлення паролю")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Введіть Email для скидання пароля"),
              const SizedBox(height: 20),

              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Поле не може бути пустим';
                  if (!value.contains('@')) return 'Введіть дійсну пошту';
                  return null;
                },
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: _handleReset,
                child: const Text("СКИНУТИ ПАРОЛЬ"),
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