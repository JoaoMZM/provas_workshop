import 'package:edu_jp2026_mb_pm/widget_tree.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController senhaController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            spacing: 16,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Form(
                key: formKey,
                child: Column(
                  spacing: 16,
                  children: [
                    TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hint: Text('Email'),
                      ),
                      validator: (value) {
                        if (value == null ||
                            !value.contains('@') ||
                            !value.contains('.')) {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(title: Text('Invalid email'));
                            },
                          );
                          return '';
                        }
                        return null;
                      },
                    ),
                    TextFormField(
                      controller: senhaController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hint: Text('Senha'),
                      ),
                      validator: (value) {
                        if (value == null || value.length < 6) {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                title: Text('Invalid password'),
                              );
                            },
                          );
                          return '';
                        }
                      },
                    ),
                  ],
                ),
              ),
              FilledButton(
                onPressed: () {
                  if (!formKey.currentState!.validate()) {
                    return;
                  }
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => WidgetTree()),
                  );
                },
                child: Text('Sign In'),
              ),
              TextButton(onPressed: () {}, child: Text('Forgot Password?')),
            ],
          ),
        ),
      ),
    );
  }
}
