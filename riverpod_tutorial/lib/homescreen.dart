import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

//To read constant value

final name = Provider<String>((ref) {
  return "Rohit";
});
final age = Provider<int>((ref) {
  return 20;
});

//use the stateful widget

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});
  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final name1 = ref.watch(name);
    final age1 = ref.watch(age);
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Screen"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Name:$name1", style: TextStyle(fontSize: 30)),
            Text("Age: $age1", style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
//If you are using the stateless widget 
/*class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name1 = ref.watch(name);
    final age1 = ref.watch(age);
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Screen"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Name:$name1", style: TextStyle(fontSize: 30)),
            Text("Age: $age1", style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}*/
