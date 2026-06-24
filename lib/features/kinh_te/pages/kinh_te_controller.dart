import 'package:flutter_riverpod/flutter_riverpod.dart';

class KinhTeController extends StateNotifier<List<String>> {
  KinhTeController() : super(List.generate(30, (i) => 'Mục ${i + 1}'));
}

final kinhTeProvider =
    StateNotifierProvider<KinhTeController, List<String>>((ref) {
  return KinhTeController();
});
