import 'package:flutter/material.dart';
import 'package:the_coman_flutter/core/binding/binding_builder.dart';
import 'package:the_coman_flutter/futerue/sebha/controller/tsbeh_controller.dart';

Widget buildSebhaSduiRenderer(
  Map<String, dynamic> data,
  BuildContext context,
  TasbehController tasbehController,
) {
  //  final loginController = LoginController(
  //   authServices: AuthServicesImpl(apiConsumer: DioConsumer(dio: Dio())),
  // );
  switch (data['type']) {
    case "header_section":
      // 1. Header
      return Column(
        children: [
          Text(
            data["title"],
            style: TextStyle(
              fontSize: 40,
              color: Colors.white,
              fontWeight: FontWeight.bold,
              letterSpacing: 4,
            ),
          ),
          Text(
            data["subtitle"],
            style: TextStyle(fontSize: 16, color: Colors.white70),
          ),
        ],
      );
    case "digital_counter":
      // 2. Digital Counter Display (مكان التحدي الأول: اربط الـ Binding هنا)
      return Container(
        width: 250,
        height: 250,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withOpacity(0.05),
          border: Border.all(
            color: Colors.cyanAccent.withOpacity(0.3),
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.cyanAccent.withOpacity(0.1),
              blurRadius: 40,
              spreadRadius: 5,
            ),
          ],
        ),
        child: BindingBuilder(
          binding: tasbehController.count,
          builder: (BuildContext context, value) {
            return Center(
              child: Text(
                value.toString(), // استبدل هذا بـ BindingBuilder لمراقبة العداد
                style: TextStyle(
                  fontSize: 90,
                  color: Colors.cyanAccent,
                  fontWeight: FontWeight.w300,
                  fontFamily: 'monospace',
                ),
              ),
            );
          },
        ),
      );
    case "tasbeeh_button":
      // 3. Tasbeeh Button (مكان التحدي الثاني: اربط دالة الـ increment هنا)
      return GestureDetector(
        onTap: () {
          tasbehController.increment();
        },
        child: Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Color(0xFF00c6ff), Color(0xFF0072ff)],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.blue.withOpacity(0.4),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: const Icon(Icons.touch_app, size: 50, color: Colors.white),
        ),
      );

    case "reset_action":
      // 4. Reset Action (مكان التحدي الثالث: اربط دالة الـ reset هنا)
      return TextButton.icon(
        onPressed: () {
          tasbehController.reset();
        },
        icon: const Icon(Icons.refresh, color: Colors.white70),
        label: Text(
          data["text"],
          style: TextStyle(color: Colors.white70, fontSize: 18),
        ),
      );
    default:
      return const SizedBox.shrink();
  }
}
