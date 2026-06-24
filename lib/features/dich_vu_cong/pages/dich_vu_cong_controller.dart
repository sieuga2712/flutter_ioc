import 'package:flutter_riverpod/flutter_riverpod.dart';

class DichVuCongController extends StateNotifier<List<String>> {
  DichVuCongController() : super(List.generate(30, (i) => 'Mục ${i + 1}'));
}

final dichVuCongProvider =
    StateNotifierProvider<DichVuCongController, List<String>>((ref) {
  return DichVuCongController();
});
