import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_tutorial/search_provider.dart';

class HomeScreen1 extends ConsumerWidget {
  const HomeScreen1({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //final search = ref.watch(searchProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Screen 1'),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            onChanged: (value) {
              ref.read(searchProvider.notifier).search(value);
            },
          ),
          Consumer(
            builder: (context, ref, child) {
              final search = ref.watch(searchProvider);
              return Text(search.search);
            },
          ),
          Consumer(
            builder: (context, ref, child) {
              final isChange = ref.watch(
                searchProvider.select((state) => state.isChange),
              );
              return Switch(
                value: isChange,
                onChanged: (value) {
                  ref.read(searchProvider.notifier).onChange(value);
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
