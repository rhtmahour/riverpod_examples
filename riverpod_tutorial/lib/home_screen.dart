import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_tutorial/slider_provider.dart';

class Homescreen extends ConsumerWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //final slider = ref.watch(sliderProvider);
    print('build');
    return Scaffold(
      appBar: AppBar(
        title: Text("Home Screen"),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Consumer(
            builder: (context, ref, child) {
              print('build eye');
              final slider = ref.watch(
                sliderProvider.select((state) => state.showPassword),
              );
              return InkWell(
                onTap: () {
                  final stateProvider = ref.read(sliderProvider.notifier);
                  ref.read(sliderProvider.notifier).state = stateProvider.state
                      .copyWith(showPassword: !slider);
                },
                child: Container(
                  height: 200,
                  width: 200,
                  color: Colors.amber.withOpacity(slider ? 1 : 0.5),
                  child: slider
                      ? Icon(Icons.remove_red_eye)
                      : Icon(Icons.remove_red_eye_outlined),
                ),
              );
            },
          ),
          Consumer(
            builder: (context, ref, child) {
              print('build container');
              final slider = ref.watch(
                sliderProvider.select((state) => state.slider),
              );
              return Container(
                height: 200,
                width: 200,
                color: Colors.amber.withOpacity(slider),
              );
            },
          ),
          Consumer(
            builder: (context, ref, child) {
              print('build slider');
              final slider = ref.watch(
                sliderProvider.select((state) => state.slider),
              );
              return Slider(
                value: slider,
                onChanged: (value) {
                  final stateProvider = ref.read(sliderProvider.notifier);
                  ref.read(sliderProvider.notifier).state = stateProvider.state
                      .copyWith(slider: value);
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
