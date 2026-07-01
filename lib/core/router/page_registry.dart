import 'package:flutter/material.dart';
import 'package:flutter_ioc/features/dashboard_tinh/tong_quan/tong_quan_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/thong_tin_chung/thong_tin_chung_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/nghi_quyet_tru_cot/nghi_quyet_tru_cot_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/tang_truong/tang_truong_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/giam_sat_luong_xanh/giam_sat_luong_xanh_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/dich_vu_cong/dich_vu_cong_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/nhiem_vu_tinh_uy/nhiem_vu_tinh_uy_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/nhiem_vu_hdnd/nhiem_vu_hdnd_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/nhiem_vu_ubnd/nhiem_vu_ubnd_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/nhiem_vu_mttq/nhiem_vu_mttq_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/to_chuc_dang/to_chuc_dang_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/cong_chuc_dang/cong_chuc_dang_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/tai_san_cong/tai_san_cong_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/y_te/y_te_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/nha_o_xa_hoi/nha_o_xa_hoi_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/chuong_trinh_mt_quoc_gia/chuong_trinh_mt_quoc_gia_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/an_sinh_xa_hoi/an_sinh_xa_hoi_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/giao_duc/giao_duc_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/khoa_hoc_cong_nghe/khoa_hoc_cong_nghe_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/dan_toc_ton_giao/dan_toc_ton_giao_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/van_hoa_the_thao_du_lich/van_hoa_the_thao_du_lich_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/tu_phap/tu_phap_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/cong_thuong/cong_thuong_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/ngoai_vu/ngoai_vu_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/thanh_tra_tinh/thanh_tra_tinh_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/grdp/grdp_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/thu_ngan_sach/thu_ngan_sach_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/chi_ngan_sach/chi_ngan_sach_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/thu_hut_dau_tu/thu_hut_dau_tu_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/doanh_nghiep/doanh_nghiep_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/cong_nghiep/cong_nghiep_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/von_dau_tu/von_dau_tu_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/dau_tu_cong/dau_tu_cong_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/thuong_mai_dich_vu/thuong_mai_dich_vu_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/cpi/cpi_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/hoat_dong_ngan_hang/hoat_dong_ngan_hang_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/du_an_trong_diem/du_an_trong_diem_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/de_an_quan_trong/de_an_quan_trong_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/ke_hoach_2026_2030/ke_hoach_2026_2030_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/nq_57_nq_tw/nq_57_nq_tw_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/nq_59_nq_tw/nq_59_nq_tw_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/nq_66_nq_tw/nq_66_nq_tw_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/nq_68_nq_tw/nq_68_nq_tw_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/nq_70_nq_tw/nq_70_nq_tw_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/nq_71_nq_tw/nq_71_nq_tw_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/nq_72_nq_tw/nq_72_nq_tw_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/nq_79_nq_tw/nq_79_nq_tw_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/nq_80_nq_tw/nq_80_nq_tw_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/nq_dh_xiv/nq_dh_xiv_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/nq_10_nq_tw/nq_10_nq_tw_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/cac_co_quan_thuoc_tinh_uy/cac_co_quan_thuoc_tinh_uy_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/doan_dbqh_va_hdnd_tinh/doan_dbqh_va_hdnd_tinh_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/uy_ban_mttq_viet_nam_tinh/uy_ban_mttq_viet_nam_tinh_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/cac_so_ban_nganh/cac_so_ban_nganh_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/cac_xa_phuong/cac_xa_phuong_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/dang_vien/dang_vien_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/ket_nap_dang_vien/ket_nap_dang_vien_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/su_dung_so_tay_dang_vien/su_dung_so_tay_dang_vien_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/cong_chuc/cong_chuc_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/kham_suc_khoe/kham_suc_khoe_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/kinh_te_vat_lieu_xd/kinh_te_vat_lieu_xd_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/quan_ly_dau_tu_xd/quan_ly_dau_tu_xd_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/quy_hoach_kien_truc/quy_hoach_kien_truc_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/thong_ke_lam_sach_du_lieu_dat_dai/thong_ke_lam_sach_du_lieu_dat_dai_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/lao_dong_viec_lam/lao_dong_viec_lam_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/to_chuc_khcn/to_chuc_khcn_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/nhiem_vu_khcn/nhiem_vu_khcn_page.dart';
import 'package:flutter_ioc/features/dashboard_tinh/doanh_nghiep_cong_nghe_so/doanh_nghiep_cong_nghe_so_page.dart';

class PageRegistry {
  PageRegistry._();

  static final Map<String, WidgetBuilder> _registry = {
    // Root pages
    'tong-quan':                    (ctx) => const TongQuanPage(),
    'thong-tin-chung':              (ctx) => const ThongTinChungPage(),
    'nghi-quyet-tru-cot':           (ctx) => const NghiQuyetTruCotPage(),
    'tang-truong':                  (ctx) => const TangTruongPage(),
    'giam-sat-luong-xanh':          (ctx) => const GiamSatLuongXanhPage(),
    'dich-vu-cong':                 (ctx) => const DichVuCongPage(),
    'nhiem-vu-tinh-uy':             (ctx) => const NhiemVuTinhUyPage(),
    'nhiem-vu-hdnd':                (ctx) => const NhiemVuHdndPage(),
    'nhiem-vu-ubnd':                (ctx) => const NhiemVuUbndPage(),
    'nhiem-vu-mttq':                (ctx) => const NhiemVuMttqPage(),
    'to-chuc-dang':                 (ctx) => const ToChucDangPage(),
    'cong-chuc-dang':               (ctx) => const CongChucDangPage(),
    'tai-san-cong':                 (ctx) => const TaiSanCongPage(),
    'y-te':                         (ctx) => const YTePage(),
    'nha-o-xa-hoi':                 (ctx) => const NhaOXaHoiPage(),
    'chuong-trinh-mt-quoc-gia':     (ctx) => const ChuongTrinhMtQuocGiaPage(),
    'an-sinh-xa-hoi':               (ctx) => const AnSinhXaHoiPage(),
    'giao-duc':                     (ctx) => const GiaoDucPage(),
    'khoa-hoc-cong-nghe':           (ctx) => const KhoaHocCongNghePage(),
    'dan-toc-ton-giao':             (ctx) => const DanTocTonGiaoPage(),
    'van-hoa-the-thao-du-lich':     (ctx) => const VanHoaTheThaoDuLichPage(),
    'tu-phap':                      (ctx) => const TuPhapPage(),
    'cong-thuong':                  (ctx) => const CongThuongPage(),
    'ngoai-vu':                     (ctx) => const NgoaiVuPage(),
    'thanh-tra-tinh':               (ctx) => const ThanhTraTinhPage(),
    // Tang truong children
    'grdp':                         (ctx) => const GrdpPage(),
    'thu-ngan-sach':                (ctx) => const ThuNganSachPage(),
    'chi-ngan-sach':                (ctx) => const ChiNganSachPage(),
    'thu-hut-dau-tu':               (ctx) => const ThuHutDauTuPage(),
    'doanh-nghiep':                 (ctx) => const DoanhNghiepPage(),
    'cong-nghiep':                  (ctx) => const CongNghiepPage(),
    'von-dau-tu':                   (ctx) => const VonDauTuPage(),
    'dau-tu-cong':                  (ctx) => const DauTuCongPage(),
    'thuong-mai-dich-vu':           (ctx) => const ThuongMaiDichVuPage(),
    'cpi':                          (ctx) => const CpiPage(),
    'hoat-dong-ngan-hang':          (ctx) => const HoatDongNganHangPage(),
    'du-an-trong-diem':             (ctx) => const DuAnTrongDiemPage(),
    'de-an-quan-trong':             (ctx) => const DeAnQuanTrongPage(),
    'ke-hoach-2026-2030':           (ctx) => const KeHoach20262030Page(),
    // NQ tru cot children (2-segment keys)
    'nghi-quyet-tru-cot/nq-57-nq-tw': (ctx) => const Nq57NqTwPage(),
    'nghi-quyet-tru-cot/nq-59-nq-tw': (ctx) => const Nq59NqTwPage(),
    'nghi-quyet-tru-cot/nq-66-nq-tw': (ctx) => const Nq66NqTwPage(),
    'nghi-quyet-tru-cot/nq-68-nq-tw': (ctx) => const Nq68NqTwPage(),
    'nghi-quyet-tru-cot/nq-70-nq-tw': (ctx) => const Nq70NqTwPage(),
    'nghi-quyet-tru-cot/nq-71-nq-tw': (ctx) => const Nq71NqTwPage(),
    'nghi-quyet-tru-cot/nq-72-nq-tw': (ctx) => const Nq72NqTwPage(),
    'nghi-quyet-tru-cot/nq-79-nq-tw': (ctx) => const Nq79NqTwPage(),
    'nghi-quyet-tru-cot/nq-80-nq-tw': (ctx) => const Nq80NqTwPage(),
    'nghi-quyet-tru-cot/nq-dh-xiv':   (ctx) => const NqDhXivPage(),
    'nghi-quyet-tru-cot/nq-10-nq-tw': (ctx) => const Nq10NqTwPage(),
    // Thong tin chung children
    'cac-co-quan-thuoc-tinh-uy':    (ctx) => const CacCoQuanThuocTinhUyPage(),
    'doan-dbqh-va-hdnd-tinh':       (ctx) => const DoanDbqhVaHdndTinhPage(),
    'uy-ban-mttq-viet-nam-tinh':    (ctx) => const UyBanMttqVietNamTinhPage(),
    'cac-so-ban-nganh':             (ctx) => const CacSoBanNganhPage(),
    'cac-xa-phuong':                (ctx) => const CacXaPhuongPage(),
    // To chuc dang children
    'dang-vien':                    (ctx) => const DangVienPage(),
    'ket-nap-dang-vien':            (ctx) => const KetNapDangVienPage(),
    'su-dung-so-tay-dang-vien':     (ctx) => const SuDungSoTayDangVienPage(),
    // Cong chuc dang children
    'cong-chuc':                    (ctx) => const CongChucPage(),
    // Y te children
    'kham-suc-khoe':                (ctx) => const KhamSucKhoePage(),
    // Xay dung children
    'kinh-te-vat-lieu-xd':          (ctx) => const KinhTeVatLieuXdPage(),
    'quan-ly-dau-tu-xd':            (ctx) => const QuanLyDauTuXdPage(),
    'quy-hoach-kien-truc':          (ctx) => const QuyHoachKienTrucPage(),
    // Nong nghiep children
    'thong-ke-lam-sach-du-lieu-dat-dai': (ctx) => const ThongKeLamSachDuLieuDatDaiPage(),
    // Noi vu children
    'lao-dong-viec-lam':            (ctx) => const LaoDongViecLamPage(),
    // KHCN children
    'to-chuc-khcn':                 (ctx) => const ToChucKhcnPage(),
    'nhiem-vu-khcn':                (ctx) => const NhiemVuKhcnPage(),
    'doanh-nghiep-cong-nghe-so':    (ctx) => const DoanhNghiepCongNgheSoPage(),
  };

  static WidgetBuilder? layBuilder(String code) => _registry[code];

  static bool coPage(String menuPath) {
    final key = menuPath.startsWith('/') ? menuPath.substring(1) : menuPath;
    return _registry.containsKey(key);
  }
}
