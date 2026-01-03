import 'package:flutter/material.dart';
import 'package:the_coman_flutter/core/config/dev_config.dart';
import 'package:the_coman_flutter/futerue/sebha/controller/tsbeh_controller.dart';
import 'package:the_coman_flutter/futerue/sebha/presentation/widgets/build_sebha_render.dart';

class SebhaScreen extends StatelessWidget {
  const SebhaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // نصيحة للاختبار: قم بتعريف الـ Controller الخاص بك هنا
    // واستخدم الـ BindingBuilder حول العناصر التي تريد تحديثها فقط.

    final theme = sebhaSchema['theme'];
    final List content = sebhaSchema['content'];

    final TasbehController tasbehController = TasbehController();

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: (theme['primary_gradient'] as List)
                .map((color) => Color(int.parse(color.replaceAll('#', '0xff'))))
                .toList(),
            // [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2c5364)],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: content
                .map(
                  (item) =>
                      buildSebhaSduiRenderer(item, context, tasbehController),
                )
                .toList(),

            // [
            //   // 1. Header
            //   const Column(
            //     children: [
            //       Text(
            //         "سُبْحَة",
            //         style: TextStyle(
            //           fontSize: 40,
            //           color: Colors.white,
            //           fontWeight: FontWeight.bold,
            //           letterSpacing: 4,
            //         ),
            //       ),
            //       Text(
            //         "أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ",
            //         style: TextStyle(fontSize: 16, color: Colors.white70),
            //       ),
            //     ],
            //   ),

            //   // 2. Digital Counter Display (مكان التحدي الأول: اربط الـ Binding هنا)
            //   Container(
            //     width: 250,
            //     height: 250,
            //     decoration: BoxDecoration(
            //       shape: BoxShape.circle,
            //       color: Colors.white.withOpacity(0.05),
            //       border: Border.all(
            //         color: Colors.cyanAccent.withOpacity(0.3),
            //         width: 2,
            //       ),
            //       boxShadow: [
            //         BoxShadow(
            //           color: Colors.cyanAccent.withOpacity(0.1),
            //           blurRadius: 40,
            //           spreadRadius: 5,
            //         ),
            //       ],
            //     ),
            //     child: const Center(
            //       child: Text(
            //         "0", // استبدل هذا بـ BindingBuilder لمراقبة العداد
            //         style: TextStyle(
            //           fontSize: 90,
            //           color: Colors.cyanAccent,
            //           fontWeight: FontWeight.w300,
            //           fontFamily: 'monospace',
            //         ),
            //       ),
            //     ),
            //   ),

            //   // 3. Tasbeeh Button (مكان التحدي الثاني: اربط دالة الـ increment هنا)
            //   GestureDetector(
            //     onTap: () {
            //       // نادِ دالة التسبيح هنا
            //     },
            //     child: Container(
            //       width: 150,
            //       height: 150,
            //       decoration: BoxDecoration(
            //         shape: BoxShape.circle,
            //         gradient: const LinearGradient(
            //           colors: [Color(0xFF00c6ff), Color(0xFF0072ff)],
            //         ),
            //         boxShadow: [
            //           BoxShadow(
            //             color: Colors.blue.withOpacity(0.4),
            //             blurRadius: 20,
            //             offset: const Offset(0, 10),
            //           ),
            //         ],
            //       ),
            //       child: const Icon(
            //         Icons.touch_app,
            //         size: 50,
            //         color: Colors.white,
            //       ),
            //     ),
            //   ),

            //   // 4. Reset Action (مكان التحدي الثالث: اربط دالة الـ reset هنا)
            //   TextButton.icon(
            //     onPressed: () {
            //       // نادِ دالة التصفير هنا
            //     },
            //     icon: const Icon(Icons.refresh, color: Colors.white70),
            //     label: const Text(
            //       "تصفير العداد",
            //       style: TextStyle(color: Colors.white70, fontSize: 18),
            //     ),
            //   ),
            // ],
          ),
        ),
      ),
    );
  }
}
