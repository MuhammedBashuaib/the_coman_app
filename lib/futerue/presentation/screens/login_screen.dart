import 'package:flutter/material.dart';
import 'package:the_coman_flutter/core/config/dev_config.dart';
import 'package:the_coman_flutter/futerue/presentation/widgets/sdui_renderer.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // محاكاة استلام البيانات
    final theme = loginSchema['theme'];
    final List content = loginSchema['content'];

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: (theme['background_gradient'] as List)
                .map((color) => Color(int.parse(color.replaceAll('#', '0xff'))))
                .toList(),
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    const BoxShadow(
                      color: Colors.black26,
                      blurRadius: 20,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: content
                      .map((item) => buildSduiRenderer(item, context))
                      .toList(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
