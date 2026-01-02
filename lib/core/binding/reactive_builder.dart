import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'binding.dart';

class ReactiveBuilder extends StatelessWidget {
  final List<Binding> bindings;
  final WidgetBuilder builder;

  const ReactiveBuilder({
    super.key,
    required this.bindings,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    // Subscribe to all bindings
    for (var binding in bindings) {
      binding.of(context);
    }
    return builder(context);
  }
}


//-------------------------
  //  Example Usage

/*

void main() => runApp(const MyApp());

final counter = Binding<int>(0);
final userName = Binding<String>("Guest");

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Binding Demo',
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Binding<T> Demo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BindingBuilder<int>(
              binding: counter,
              builder: (context, value) => Text("Counter: $value"),
            ),
            const SizedBox(height: 16),
            BindingBuilder<String>(
              binding: userName,
              builder: (context, name) => Text("Hello, $name!"),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => counter.value++,
              child: const Text("Increment"),
            ),
            ElevatedButton(
              onPressed: () => userName.value = "User ${DateTime.now().second}",
              child: const Text("Change Name"),
            ),
            const SizedBox(height: 32),
            const ReactiveExample()
          ],
        ),
      ),
    );
  }
}

class ReactiveExample extends StatelessWidget {
  const ReactiveExample({super.key});

  @override
  Widget build(BuildContext context) {
    return ReactiveBuilder(
      bindings: [counter, userName],
      builder: (context) {
        return Text("ReactiveBuilder -> $counter & $userName");
      },
    );
  }
}

// Single binding
@override
Widget build(BuildContext context) {
  final balance = balanceBinding.watch(context);
  return Text(balance);
}

// With builder
BindingBuilder<String>(
  binding: balanceBinding,
  builder: (_, v) => Text(v),
);

// Multiple bindings
ReactiveBuilder(
  bindings: [nameBinding, balanceBinding],
  builder: (_) => Column(
    children: [ Text(nameBinding.value), Text(balanceBinding.value) ],
  ),
);

*/

//-------------------------