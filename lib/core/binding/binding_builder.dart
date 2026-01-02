import 'package:flutter/material.dart';
import 'package:the_coman_flutter/core/binding/binding.dart';

extension BindingContextX on BuildContext {
  T watch<T>(Binding<T> binding) => binding.watch(this);
}

class BindingBuilder<T> extends StatelessWidget {
  final Binding<T> binding;
  final Widget Function(BuildContext context, T value) builder;
  const BindingBuilder({
    super.key,
    required this.binding,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    final value = binding.watch(context);
    return builder(context, value);
  }
}

class ReactiveBuilder extends StatelessWidget {
  final List<Binding<dynamic>> bindings;
  final WidgetBuilder builder;
  const ReactiveBuilder({
    super.key,
    required this.bindings,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    for (final b in bindings) {
      b.watch(context);
    }
    return builder(context);
  }
}
