import 'dart:math';
import 'package:riverpod/riverpod.dart';

final stockPriceProvider = StreamProvider<double>((ref) async* {
  final random = Random();
  double currentPrice = 100.0; //starting stock price
  while (true) {
    await Future.delayed(Duration(seconds: 1));

    //simulate price flunctuation
    currentPrice +=
        random.nextDouble() * 4 - 2; //Random change between -2 to +2
    //throw ('No Internet Connection');
    yield double.parse(currentPrice.toStringAsFixed(2)); //Emit the update price
  }
});
