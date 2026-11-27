import 'package:flutter/material.dart';
import '../widgets/custom_text_field.dart';
import 'form_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const FormScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sharing opportunities')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 28),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Image.network(
                'https://imgs.search.brave.com/m2Fh2VJzlJwirYWTmPBrRwHvm0sGyfmNrUjZj80eYeo/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9tZWRp/YS5nZXR0eWltYWdl/cy5jb20vaWQvMjE4/NTczMjU1Mi9waG90/by9tYWRyaWQtc3Bh/aW4tbWFkcmlkLXJl/Z2lvbmFsLXByZXNp/ZGVudC1pc2FiZWwt/ZCVDMyVBRGF6LWF5/dXNvLWF0dGVuZHMt/dGhlLWRlbGl2ZXJ5/LW9mLXRoZS04NXRo/LmpwZz9zPTYxMng2/MTImdz0wJms9MjAm/Yz15dGNhN0NBak9p/RGlaQkxEY1dpVVdM/ZlhzZjRZSmhFZkZD/Q3lDRDhIbjhJPQ',
                width: 220,
                height: 220,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 28),
              CustomTextField(
                label: 'Username',
                controller: _usernameController,
                obscureText: false,
                validator: (v) =>
                (v == null || v.trim().isEmpty) ? 'Ingresa tu usuario' : null,
              ),
              const SizedBox(height: 20),
              CustomTextField(
                label: 'Password',
                controller: _passwordController,
                obscureText: true,
                validator: (v) =>
                (v == null || v.isEmpty) ? 'Ingresa tu contraseña' : null,
              ),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: _submit,
                child: const Text('Entrar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}