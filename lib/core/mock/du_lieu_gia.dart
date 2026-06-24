class DuLieuGia {
  DuLieuGia._();

  // Tài khoản hợp lệ
  static const Map<String, String> taiKhoan = {
    'admin': '123456',
    'admin1': '123456',
  };

  // Thông tin người dùng theo tài khoản
  static const Map<String, Map<String, String>> nguoiDung = {
    'admin': {
      'tenDayDu': 'Nguyễn Văn A',
      'chucDanh': 'Chuyên viên',
      'tenTat': 'A',
    },
    'admin1': {
      'tenDayDu': 'Trần Thị B',
      'chucDanh': 'Trưởng phòng',
      'tenTat': 'B',
    },
  };

  // Data trang Tổng quan
  static const List<Map<String, String>> thongKeTongQuan = [
    {'tieuDe': 'Doanh thu',      'giaTri': '12.5 tỷ', 'iconKey': 'attach_money'},
    {'tieuDe': 'Người dùng',     'giaTri': '1,234',   'iconKey': 'people_outlined'},
    {'tieuDe': 'Yêu cầu xử lý', 'giaTri': '56',      'iconKey': 'assignment_outlined'},
    {'tieuDe': 'Thông báo',      'giaTri': '8',       'iconKey': 'notifications_outlined'},
  ];
}
