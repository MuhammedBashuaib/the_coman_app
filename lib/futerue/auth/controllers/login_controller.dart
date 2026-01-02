import 'package:the_coman_flutter/core/binding/binding.dart';
import 'package:the_coman_flutter/futerue/auth/data/models/user_model.dart';
import 'package:the_coman_flutter/futerue/auth/data/services/auth_services.dart';
import 'package:the_coman_flutter/core/errors/exceptions.dart';

class LoginController {
  final AuthServices authServices;

  // 1. تعريف الـ Bindings الخاصة بحقول الإدخال
  final Binding<String> username = Binding<String>("");
  final Binding<String> password = Binding<String>("");

  // 2. تعريف الـ Bindings الخاصة بحالة الواجهة (UI State)
  // final Binding<bool> isLoading = Binding<bool>(false);
  final Binding<Map<int, dynamic>?> states = Binding<Map<int, dynamic>?>(null);
  // final Binding<String?> errorMessage = Binding<String?>(null);
  // final Binding<UserModel?> userModle = Binding<UserModel?>(null);

  LoginController({required this.authServices});

  // 3. وظيفة تسجيل الدخول
  Future<void> login() async {
    _resetState();
    states.value = {1: true}; // بدء التحميل (True) وليس False

    try {
      UserModel? user = await authServices.login(
        username: username.value,
        password: password.value,
      );
      // حالة النجاح (رقم 2)
      states.value = {2: user};
      _onLoginSuccess(user);
    } on ServerException catch (e) {
      // حالة الخطأ (رقم 3)
      states.value = {3: e.errorModel.message};
    } finally {
      // إيقاف التحميل مع الحفاظ على النتيجة (النجاح أو الخطأ) في الخريطة
      final currentState = states.value ?? {};
      states.value = {...currentState, 1: false};
    }
  }

  // دالة مساعدة لتصغير الحالة قبل البدء
  void _resetState() {
    states.value = null;
  }

  void _onLoginSuccess(UserModel user) {
    print("تم تسجيل الدخول بنجاح: ${user.firstName} ${user.lastName}");
    // انتقل للشاشة التالية أو احفظ البيانات
  }
}
