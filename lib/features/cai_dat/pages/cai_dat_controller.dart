import 'package:flutter_riverpod/flutter_riverpod.dart';

class CaiDatController extends StateNotifier<List<String>> {
  CaiDatController() : super(List.generate(30, (i) => 'Mục ${i + 1}'));
}

final caiDatProvider =
    StateNotifierProvider<CaiDatController, List<String>>((ref) {
  return CaiDatController();
});
