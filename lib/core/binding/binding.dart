// import 'package:flutter/scheduler.dart' show SchedulerBinding, SchedulerPhase, VoidCallback;
// import 'package:flutter/widgets.dart' show BuildContext, Element, ValueNotifier, VoidCallback;

// // Binding<String> m = Binding<String>("example");

// /// Extend [ValueNotifier] so that [Element] objects in the build tree can
// /// respond to changes in the value.

// class Binding<T> extends ValueNotifier<T> {
//   Binding(super.value);

//   /// Subscribe the current build [context] and return the current value.
//   /// Rebuilds at most once per change; resubscribes on the next build.
//   T of(BuildContext context) => _subscribe(context);

//   /// Alias to `of(context)` — reads nicer at callsites.
//   T watch(BuildContext context) => _subscribe(context);

//   final Expando<bool> _subscribed = Expando<bool>();
//   final Finalizer<VoidCallback> _finalizer = Finalizer((cb) => cb());

//   T _subscribe(BuildContext context) {
//     assert(context is Element,
//     'Binding.of/watch must be called during a widget build.');
//     final element = context as Element;

//     if (_subscribed[element] == true) {
//       return value;
//     }
//     _subscribed[element] = true;

//     final entry = _ListenerEntry(WeakReference<Element>(element));

//     entry.listener = () {
//       // Don’t allow state changes to trigger rebuild *during* a build pass.
//       assert(
//       SchedulerBinding.instance.schedulerPhase
//           != SchedulerPhase.persistentCallbacks,
//       'Do not mutate state (notifyListeners) during build. '
//           'Use addPostFrameCallback/scheduleTask instead.',
//       );

//       final target = entry.elementRef.target;
//       if (target != null && target.mounted) {
//         target.markNeedsBuild();
//         _subscribed[target] = null;
//         _finalizer.detach(target);
//       }

//       if (!entry.removed) {
//         entry.removed = true;
//         removeListener(entry.listener);
//       }
//     };

//     addListener(entry.listener);

//     // If the Element is GC’d before the next rebuild, clean up the listener.
//     _finalizer.attach(
//       element,
//           () {
//         if (!entry.removed) {
//           entry.removed = true;
//           // Safe: guarded by `removed` to avoid debug asserts.
//           removeListener(entry.listener);
//         }
//       },
//       detach: element,
//     );

//     return value;
//   }

//   /// Call this when mutating the *inside* of the value (e.g., a List/Map/Set)
//   /// without assigning a new instance.
//   void notifyChanged() {
//     // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
//     notifyListeners();
//   }
// }

// class _ListenerEntry {
//   final WeakReference<Element> elementRef;
//   late final VoidCallback listener;
//   bool removed = false;
//   _ListenerEntry(this.elementRef);
// }

import 'package:flutter/scheduler.dart'
    show SchedulerBinding, SchedulerPhase, VoidCallback;
import 'package:flutter/widgets.dart'
    show BuildContext, Element, ValueNotifier, VoidCallback;

/// [Binding] هو "المحرك النفاث" لإدارة الحالة.
/// يمتد من [ValueNotifier] ليسمح للأشياء الحية في شجرة البناء (Elements)
/// بالاستجابة الفورية للتغيرات دون الحاجة لوسطاء.
class Binding<T> extends ValueNotifier<T> {
  Binding(super.value);

  /// دالة الاشتراك [of]:
  /// تستخدم داخل دالة الـ build لربط الودجت الحالي بهذا المتغير.
  /// تعيد القيمة الحالية وتضمن إعادة البناء عند حدوث أي تغيير.
  T of(BuildContext context) => _subscribe(context);

  /// اسم مستعار لـ [of]:
  /// برمجياً "watch" تعطي معنى أعمق داخل الكود (راقب هذا المتغير).
  T watch(BuildContext context) => _subscribe(context);

  /// [Expando]: خزنة سرية ذكية لتخزين حالة الاشتراك لكل [Element].
  /// تتميز بأنها لا تمنع الـ Garbage Collector من حذف العناصر من الذاكرة.
  final Expando<bool> _subscribed = Expando<bool>();

  /// [Finalizer]: "عامل النظافة" البرمجي.
  /// يقوم بتنفيذ كود التنظيف تلقائياً بمجرد حذف الـ Element من الذاكرة.
  final Finalizer<VoidCallback> _finalizer = Finalizer((cb) => cb());

  /// الدالة الجوهرية [_subscribe]:
  /// هنا يحدث "السحر التقني" للربط المباشر بمحرك فلاتر.
  T _subscribe(BuildContext context) {
    // التأكد من أن الاستدعاء يتم فقط أثناء مرحلة بناء الودجت.
    assert(
      context is Element,
      'يجب استدعاء Binding.of/watch أثناء عملية بناء الودجت فقط.',
    );
    final element = context as Element;

    // إذا كان الـ Element مشتركاً بالفعل في هذه الدورة، لا تكرر الاشتراك.
    if (_subscribed[element] == true) {
      return value;
    }
    _subscribed[element] = true;

    // إنشاء مرجع ضعيف (WeakReference) لـ Element لضمان عدم تسريب الذاكرة (Memory Leak).
    final entry = _ListenerEntry(WeakReference<Element>(element));

    // تعريف المستمع (Listener) الذي سيتم استدعاؤه عند تغير القيمة.
    entry.listener = () {
      // حماية: يمنع تغيير الحالة أثناء قيام فلاتر برسم الإطار الحالي.
      assert(
        SchedulerBinding.instance.schedulerPhase !=
            SchedulerPhase.persistentCallbacks,
        'لا تقم بتعديل الحالة أثناء البناء! استخدم addPostFrameCallback بدلاً من ذلك.',
      );

      final target = entry.elementRef.target;
      // إذا كان الـ Element لا يزال موجوداً في الشجرة (mounted).
      if (target != null && target.mounted) {
        // الأمر السحري: أخبر فلاتر أن هذا الجزء "متسخ" ويحتاج لإعادة رسم فورية.
        target.markNeedsBuild();
        // تصفير حالة الاشتراك ليتمكن من إعادة الربط في دورة البناء القادمة.
        _subscribed[target] = null;
        _finalizer.detach(target);
      }

      // إزالة المستمع بعد التنفيذ لضمان كفاءة الأداء وعدم التكرار.
      if (!entry.removed) {
        entry.removed = true;
        removeListener(entry.listener);
      }
    };

    // إضافة المستمع إلى قائمة المتابعين لـ ValueNotifier.
    addListener(entry.listener);

    // ربط الـ Finalizer بالعنصر: إذا تم حذفه من الذاكرة قبل إعادة البناء،
    // سيقوم تلقائياً بإزالة المستمع لمنع أي تسريب للذاكرة.
    _finalizer.attach(element, () {
      if (!entry.removed) {
        entry.removed = true;
        removeListener(entry.listener);
      }
    }, detach: element);

    return value;
  }

  /// دالة التنبيه اليدوي [notifyChanged]:
  /// تستخدم عندما تقوم بتعديل محتوى داخلي (مثل إضافة عنصر لـ List)
  /// دون تغيير المرجع (Instance) الخاص بالمتغير.
  void notifyChanged() {
    // ignore: invalid_use_of_protected_member, invalid_use_of_visible_for_testing_member
    notifyListeners();
  }
}

/// كلاس مساعد [_ListenerEntry]:
/// يمثل "تذكرة الاشتراك" التي تربط بين الـ Element والمستمع بشكل آمن.
class _ListenerEntry {
  final WeakReference<Element> elementRef; // مرجع ضعيف لا يمسك الذاكرة بقوة.
  late final VoidCallback listener; // الوظيفة التي ستنفذ عند التغيير.
  bool removed = false; // علامة لضمان عدم حذف المستمع مرتين.
  _ListenerEntry(this.elementRef);
}
