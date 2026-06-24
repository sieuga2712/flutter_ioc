import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MucThongKe {
  final String tieuDe;
  final String giaTri;
  final IconData icon;

  const MucThongKe({
    required this.tieuDe,
    required this.giaTri,
    required this.icon,
  });
}

class DashboardController extends StateNotifier<List<MucThongKe>> {
  DashboardController()
      : super(const [
          MucThongKe(tieuDe: 'Doanh thu', giaTri: '12.5 tỷ', icon: Icons.attach_money),
          MucThongKe(tieuDe: 'Người dùng', giaTri: '1,234', icon: Icons.people_outlined),
          MucThongKe(tieuDe: 'Yêu cầu xử lý', giaTri: '56', icon: Icons.assignment_outlined),
          MucThongKe(tieuDe: 'Thông báo', giaTri: '8', icon: Icons.notifications_outlined),
        ]);
}

final dashboardProvider =
    StateNotifierProvider<DashboardController, List<MucThongKe>>((ref) {
  return DashboardController();
});
