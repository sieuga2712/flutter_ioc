import 'package:flutter_riverpod/flutter_riverpod.dart';

class CaNhanController extends StateNotifier<List<String>> {
  CaNhanController() : super(List.generate(30, (i) => 'Mục ${i + 1}'));
}

final caNhanProvider =
    StateNotifierProvider<CaNhanController, List<String>>((ref) {
  return CaNhanController();
});
