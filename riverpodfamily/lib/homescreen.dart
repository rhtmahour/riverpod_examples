import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpodfamily/post_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //multiprovider with the parameter passed in is 10

    Map<String, dynamic> map = {'id': 20};
    final result = ref.watch(multiProvider(map));
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: Center(
        child: Text(result.toString(), style: TextStyle(fontSize: 40)),
      ),
    );
  }
}
