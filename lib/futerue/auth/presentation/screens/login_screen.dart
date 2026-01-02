import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:the_coman_flutter/core/api/dio_consumer.dart';
import 'package:the_coman_flutter/core/binding/binding_builder.dart';
import 'package:the_coman_flutter/core/config/dev_config.dart';
import 'package:the_coman_flutter/futerue/auth/controllers/login_controller.dart';
import 'package:the_coman_flutter/futerue/auth/data/services/auth_services.dart';
import 'package:the_coman_flutter/futerue/auth/presentation/widgets/sdui_renderer.dart';
import 'package:the_coman_flutter/futerue/sebha/presentation/screens/sebha_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // إنشاء الكنترولر (نسخة واحدة)
    final loginController = LoginController(
      authServices: AuthServicesImpl(apiConsumer: DioConsumer(dio: Dio())),
    );

    final theme = loginSchema['theme'];
    final List content = loginSchema['content'];

    return BindingBuilder<Map<int, dynamic>?>(
      binding: loginController.states,
      builder: (context, states) {
        // --- قسم هندلة التنبيهات (Side Effects) ---
        if (states != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            // 1. حالة النجاح (Key: 2)
            if (states.containsKey(2) && states[2] != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("تم تسجيل الدخول بنجاح!"),
                  backgroundColor: Colors.green,
                  behavior: SnackBarBehavior.floating,
                ),
              );
              // تصفير الحالة بعد العرض لكي لا تتكرر الرسالة عند إعادة الرسم
              states.remove(2);
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const SebhaScreen()),
              );
            }

            // 2. حالة الخطأ (Key: 3)
            if (states.containsKey(3) && states[3] != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("خطأ: ${states[3]}"),
                  backgroundColor: Colors.redAccent,
                  behavior: SnackBarBehavior.floating,
                ),
              );
              // تصفير الحالة بعد العرض
              states.remove(3);
            }
          });
        }

        return Scaffold(
          body: ModalProgressHUD(
            // مراقبة حالة التحميل (Key: 1)
            inAsyncCall: states?[1] ?? false,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: (theme['background_gradient'] as List)
                      .map(
                        (color) =>
                            Color(int.parse(color.replaceAll('#', '0xff'))),
                      )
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
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 20,
                            offset: Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: content
                            .map(
                              (item) => buildSduiRenderer(
                                item,
                                context,
                                loginController,
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
