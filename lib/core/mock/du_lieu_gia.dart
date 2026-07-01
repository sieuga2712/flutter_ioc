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
}
