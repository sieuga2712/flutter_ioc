class TaiKhoanDangNhap {
  final int idTaiKhoan;
  final String username;
  final String hoTen;
  final int idDonVi;
  final String tenDonVi;
  final String tenantId;
  final String tenTenant;
  final bool laMacDinh;

  const TaiKhoanDangNhap({
    required this.idTaiKhoan,
    required this.username,
    required this.hoTen,
    required this.idDonVi,
    required this.tenDonVi,
    required this.tenantId,
    required this.tenTenant,
    required this.laMacDinh,
  });

  factory TaiKhoanDangNhap.fromJson(Map<String, dynamic> json) {
    return TaiKhoanDangNhap(
      idTaiKhoan: json['idTaiKhoan'] as int,
      username:   json['username']   as String? ?? '',
      hoTen:      json['hoTen']      as String? ?? '',
      idDonVi:    json['id_don_vi']  as int? ?? 0,
      tenDonVi:   json['ten_don_vi'] as String? ?? '',
      tenantId:   json['tenant_id']  as String? ?? '',
      tenTenant:  json['ten_tenant'] as String? ?? '',
      laMacDinh:  json['la_mac_dinh'] as bool? ?? false,
    );
  }
}

class KetQuaDangNhap {
  final int ssoIdentityId;
  final String username;
  final String displayName;
  final String ssoAccessToken;
  final bool requiresAccountSelection;
  final List<TaiKhoanDangNhap> accounts;

  const KetQuaDangNhap({
    required this.ssoIdentityId,
    required this.username,
    required this.displayName,
    required this.ssoAccessToken,
    required this.requiresAccountSelection,
    required this.accounts,
  });

  factory KetQuaDangNhap.fromJson(Map<String, dynamic> json) {
    return KetQuaDangNhap(
      ssoIdentityId:            json['sso_identity_id']           as int? ?? 0,
      username:                 json['username']                  as String? ?? '',
      displayName:              json['display_name']              as String? ?? '',
      ssoAccessToken:           json['sso_access_token']          as String,
      requiresAccountSelection: json['requires_account_selection'] as bool? ?? false,
      accounts: (json['accounts'] as List<dynamic>)
          .map((e) => TaiKhoanDangNhap.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
