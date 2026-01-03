import 'package:the_coman_flutter/core/binding/binding.dart';

class TasbehController {
  Binding<int> count = Binding<int>(0);

  void increment() {
    count.value++;
  }

  void reset() {
    count.value = 0;
  }
}
