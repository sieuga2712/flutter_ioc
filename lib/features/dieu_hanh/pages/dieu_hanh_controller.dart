import 'package:flutter_riverpod/flutter_riverpod.dart';

class DieuHanhController extends StateNotifier<List<String>> {
  DieuHanhController() : super(List.generate(30, (i) => 'Mục ${i + 1}'));
}

final dieuHanhProvider =
    StateNotifierProvider<DieuHanhController, List<String>>((ref) {
  return DieuHanhController();
});
