import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:futureprovider/stream_provider.dart';

class Homescreen1 extends ConsumerWidget {
  const Homescreen1({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    print('build');
    //final provider = ref.watch(stockPriceProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text("Stream Provider", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: Consumer(
        builder: (context, ref, child) {
          final provider = ref.watch(stockPriceProvider);
          return Center(
            child: provider.when(
              skipLoadingOnRefresh: false,
              data: (price) => Text(
                price.toStringAsFixed(2).toString(),
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              ),
              loading: () => CircularProgressIndicator(),
              error: (error, stack) => TextButton(
                onPressed: () {
                  ref.invalidate(stockPriceProvider);
                },
                child: Text('Error: $error'),
              ),
            ),
          );
        },
      ),
    );
  }
}
