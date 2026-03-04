import 'package:flutter_riverpod/legacy.dart';

//A familyProvider that takes an integer parameter and returns an integer.
final multiProvider = StateProvider.family<int, Map<String, dynamic>>((
  ref,
  number,
) {
  return number['id'] * 6; //multiply that input number by 2
});
