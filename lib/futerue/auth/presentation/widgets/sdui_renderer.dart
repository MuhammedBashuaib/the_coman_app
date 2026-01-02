import 'package:flutter/material.dart';
import 'package:the_coman_flutter/futerue/auth/controllers/login_controller.dart';

/// المحرك الأساسي لتحويل بيانات الـ JSON إلى عناصر واجهة مستخدم Flutter
/// [data]: هي الخريطة التي تمثل المكون القادم من السيرفر.
/// [controller]: المتحكم الذي يحتوي على الـ Bindings لربط البيانات.
Widget buildSduiRenderer(
  Map<String, dynamic> data,
  BuildContext context,
  LoginController controller,
) {
  switch (data['type']) {
    // 1. عرض الشعار (Logo)
    case 'logo':
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Image.network(
          data['url'],
          height: 80,
          errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.broken_image, size: 50),
        ),
      );

    // 2. النصوص الرأسية (Header & Subtitle)
    case 'header':
      return Column(
        children: [
          Text(
            data['title'],
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Color(0xFF333333),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            data['subtitle'],
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          ),
          const SizedBox(height: 25),
        ],
      );

    // 3. حقول الإدخال الذكية (Reactive Inputs)
    case 'input':
      return Padding(
        padding: const EdgeInsets.only(bottom: 15),
        child: TextField(
          // الربط التفاعلي: تحديث قيمة الـ Binding في الكنترولر لحظياً
          onChanged: (value) {
            if (data['is_password'] == true) {
              controller.password.value = value;
            } else {
              controller.username.value = value;
            }
          },
          obscureText: data['is_password'] ?? false,
          style: const TextStyle(fontSize: 16),
          decoration: InputDecoration(
            prefixIcon: Icon(
              _getIcon(data['icon']),
              color: const Color(0xFF667eea),
            ),
            hintText: data['hint'],
            filled: true,
            fillColor: Colors.grey[100],
            contentPadding: const EdgeInsets.symmetric(
              vertical: 18,
              horizontal: 20,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: const BorderSide(
                color: Color(0xFF667eea),
                width: 1.5,
              ),
            ),
          ),
        ),
      );

    // 4. روابط النصوص (Forgot Password, etc.)
    case 'text_link':
      return Align(
        alignment: data['alignment'] == 'right'
            ? Alignment.centerRight
            : Alignment.centerLeft,
        child: TextButton(
          onPressed: () => _handleAction(
            // data['action'],
            context,
            controller,
          ),
          child: Text(
            data['text'],
            style: const TextStyle(
              color: Color(0xFF764ba2),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );

    // 5. الزر الرئيسي بتصميم متدرج (Gradient Action Button)
    case 'button':
      return Container(
        width: double.infinity,
        height: 58,
        margin: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: const LinearGradient(
            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
          ),
          boxShadow: data['has_shadow'] == true
              ? [
                  BoxShadow(
                    color: Colors.indigo.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ]
              : [],
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          // استدعاء دالة تسجيل الدخول عند النقر
          onPressed: () => _handleAction(
            // data['action'],
            context,
            controller,
          ),
          child: Text(
            data['text'],
            style: const TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );

    // 6. الفاصل (Divider with Text)
    case 'divider':
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Row(
          children: [
            const Expanded(child: Divider(thickness: 1)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                data['text'],
                style: TextStyle(color: Colors.grey[500], fontSize: 12),
              ),
            ),
            const Expanded(child: Divider(thickness: 1)),
          ],
        ),
      );

    // 7. أزرار التواصل الاجتماعي (Social Login)
    case 'social_row':
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: (data['platforms'] as List)
            .map(
              (p) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: IconButton(
                  icon: Icon(_getSocialIcon(p)),
                  iconSize: 30,
                  color: _getSocialColor(p),
                  onPressed: () {},
                  // =>
                  //     _handleAction("social_$p", context, controller),
                ),
              ),
            )
            .toList(),
      );

    default:
      return const SizedBox.shrink();
  }
}

// --- وظائف مساعدة (Helper Functions) ---

IconData _getIcon(String? name) {
  switch (name) {
    case 'mail_outline':
      return Icons.mail_outline;
    case 'lock_outline':
      return Icons.lock_outline;
    default:
      return Icons.help_outline;
  }
}

IconData _getSocialIcon(String platform) {
  if (platform == 'google') return Icons.g_mobiledata;
  if (platform == 'apple') return Icons.apple;
  return Icons.facebook;
}

Color _getSocialColor(String platform) {
  if (platform == 'google') return Colors.red;
  if (platform == 'apple') return Colors.black;
  return Colors.blue;
}

/// إدارة الأكشنز (Action Handler)
void _handleAction(
  // String? action,
  BuildContext context,
  LoginController controller,
) {
  // if (action == 'login_submit') {
  // إطلاق عملية تسجيل الدخول من الكنترولر
  controller.login();
  // } else {
  //   // تنفيذ أوامر أخرى قادمة من السيرفر
  //   ScaffoldMessenger.of(
  //     context,
  //   ).showSnackBar(SnackBar(content: Text("Action Triggered: $action")));
  // }
}
