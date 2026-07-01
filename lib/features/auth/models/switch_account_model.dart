class ThongTinUser {
  final int id;
  final String tenDangNhap;
  final String hoTen;
  final String tenantId;
  final String maTenant;
  final String tenTenant;
  final String loaiTenant;
  final int idDonVi;
  final String tenDonVi;
  final String capBac;
  final int idVaiTro;
  final String vaiTro;
  final List<String> quyens;

  const ThongTinUser({
    required this.id,
    required this.tenDangNhap,
    required this.hoTen,
    required this.tenantId,
    required this.maTenant,
    required this.tenTenant,
    required this.loaiTenant,
    required this.idDonVi,
    required this.tenDonVi,
    required this.capBac,
    required this.idVaiTro,
    required this.vaiTro,
    required this.quyens,
  });

  factory ThongTinUser.fromJson(Map<String, dynamic> json) {
    return ThongTinUser(
      id:          json['id']           as int? ?? 0,
      tenDangNhap: json['ten_dang_nhap'] as String? ?? '',
      hoTen:       json['ho_ten']        as String? ?? '',
      tenantId:    json['tenant_id']     as String? ?? '',
      maTenant:    json['ma_tenant']     as String? ?? '',
      tenTenant:   json['ten_tenant']    as String? ?? '',
      loaiTenant:  json['loai_tenant']   as String? ?? '',
      idDonVi:     json['id_don_vi']     as int? ?? 0,
      tenDonVi:    json['ten_don_vi']    as String? ?? '',
      capBac:      json['cap_bac']       as String? ?? '',
      idVaiTro:    json['id_vai_tro']    as int? ?? 0,
      vaiTro:      json['vai_tro']       as String? ?? '',
      quyens: List<String>.from(json['quyens'] as List? ?? []),
    );
  }
}

class KetQuaChuyenTaiKhoan {
  final String accessToken;
  final String tokenType;
  final int expiresIn;
  final ThongTinUser user;

  const KetQuaChuyenTaiKhoan({
    required this.accessToken,
    required this.tokenType,
    required this.expiresIn,
    required this.user,
  });

  factory KetQuaChuyenTaiKhoan.fromJson(Map<String, dynamic> json) {
    return KetQuaChuyenTaiKhoan(
      accessToken: json['access_token'] as String,
      tokenType:   json['token_type']   as String? ?? 'Bearer',
      expiresIn:   json['expires_in']   as int? ?? 0,
      user:        ThongTinUser.fromJson(json['user'] as Map<String, dynamic>),
    );
  }
}
