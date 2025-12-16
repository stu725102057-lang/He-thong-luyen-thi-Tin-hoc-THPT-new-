-- ============================================
-- HỆ THỐNG LUYỆN THI THPT QUỐC GIA MÔN TIN HỌC
-- Database Export Script
-- Ngày xuất: 14/12/2025
-- Phiên bản: 1.0.0
-- ============================================

-- Tạo database
CREATE DATABASE IF NOT EXISTS `thi_thpt_tin_hoc` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `thi_thpt_tin_hoc`;

-- ============================================
-- 1. BẢNG TÀI KHOẢN
-- ============================================
CREATE TABLE `taikhoan` (
  `MaTK` int(11) NOT NULL AUTO_INCREMENT,
  `TenDangNhap` varchar(50) NOT NULL,
  `MatKhau` varchar(255) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Role` enum('hocsinh','giaovien','admin') NOT NULL DEFAULT 'hocsinh',
  `TrangThai` tinyint(1) NOT NULL DEFAULT 1,
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`MaTK`),
  UNIQUE KEY `TenDangNhap` (`TenDangNhap`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dữ liệu mẫu cho taikhoan
-- Mật khẩu đã được mã hóa bằng bcrypt
-- admin/admin123, giaovien/123456, hocsinh/123456
INSERT INTO `taikhoan` (`MaTK`, `TenDangNhap`, `MatKhau`, `Email`, `Role`, `TrangThai`) VALUES
(1, 'admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin@example.com', 'admin', 1),
(2, 'giaovien', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'giaovien@example.com', 'giaovien', 1),
(3, 'hocsinh', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'hocsinh@example.com', 'hocsinh', 1),
(4, 'giaovien2', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'giaovien2@example.com', 'giaovien', 1),
(5, 'hocsinh2', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'hocsinh2@example.com', 'hocsinh', 1);

-- ============================================
-- 2. BẢNG HỌC SINH
-- ============================================
CREATE TABLE `hocsinh` (
  `MaHS` int(11) NOT NULL AUTO_INCREMENT,
  `MaTK` int(11) NOT NULL,
  `HoTen` varchar(100) NOT NULL,
  `NgaySinh` date DEFAULT NULL,
  `GioiTinh` enum('Nam','Nữ','Khác') DEFAULT NULL,
  `Lop` varchar(20) DEFAULT NULL,
  `Truong` varchar(100) DEFAULT NULL,
  `SoDienThoai` varchar(15) DEFAULT NULL,
  `DiaChi` text DEFAULT NULL,
  PRIMARY KEY (`MaHS`),
  KEY `MaTK` (`MaTK`),
  CONSTRAINT `hocsinh_ibfk_1` FOREIGN KEY (`MaTK`) REFERENCES `taikhoan` (`MaTK`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dữ liệu mẫu
INSERT INTO `hocsinh` (`MaHS`, `MaTK`, `HoTen`, `NgaySinh`, `GioiTinh`, `Lop`, `Truong`, `SoDienThoai`) VALUES
(1, 3, 'Nguyễn Văn A', '2007-05-15', 'Nam', '12A1', 'THPT Chu Văn An', '0912345678'),
(2, 5, 'Trần Thị B', '2007-08-20', 'Nữ', '12A2', 'THPT Chu Văn An', '0923456789');

-- ============================================
-- 3. BẢNG GIÁO VIÊN
-- ============================================
CREATE TABLE `giaovien` (
  `MaGV` int(11) NOT NULL AUTO_INCREMENT,
  `MaTK` int(11) NOT NULL,
  `HoTen` varchar(100) NOT NULL,
  `NgaySinh` date DEFAULT NULL,
  `GioiTinh` enum('Nam','Nữ','Khác') DEFAULT NULL,
  `Truong` varchar(100) DEFAULT NULL,
  `SoDienThoai` varchar(15) DEFAULT NULL,
  `ChuyenMon` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`MaGV`),
  KEY `MaTK` (`MaTK`),
  CONSTRAINT `giaovien_ibfk_1` FOREIGN KEY (`MaTK`) REFERENCES `taikhoan` (`MaTK`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dữ liệu mẫu
INSERT INTO `giaovien` (`MaGV`, `MaTK`, `HoTen`, `NgaySinh`, `GioiTinh`, `Truong`, `SoDienThoai`, `ChuyenMon`) VALUES
(1, 2, 'Phạm Văn C', '1985-03-10', 'Nam', 'THPT Chu Văn An', '0934567890', 'Tin học'),
(2, 4, 'Lê Thị D', '1988-07-25', 'Nữ', 'THPT Lê Quý Đôn', '0945678901', 'Tin học');

-- ============================================
-- 4. BẢNG CÂU HỎI
-- ============================================
CREATE TABLE `cauhoi` (
  `MaCH` varchar(20) NOT NULL,
  `NoiDung` text NOT NULL,
  `DapAnA` text NOT NULL,
  `DapAnB` text NOT NULL,
  `DapAnC` text NOT NULL,
  `DapAnD` text NOT NULL,
  `DapAn` enum('A','B','C','D') NOT NULL,
  `DoKho` enum('Dễ','Trung bình','Khó') DEFAULT 'Trung bình',
  `ChuDe` varchar(100) DEFAULT NULL,
  `MaGV` int(11) DEFAULT NULL,
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`MaCH`),
  KEY `MaGV` (`MaGV`),
  KEY `ChuDe` (`ChuDe`),
  KEY `DoKho` (`DoKho`),
  CONSTRAINT `cauhoi_ibfk_1` FOREIGN KEY (`MaGV`) REFERENCES `giaovien` (`MaGV`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dữ liệu mẫu câu hỏi
INSERT INTO `cauhoi` (`MaCH`, `NoiDung`, `DapAnA`, `DapAnB`, `DapAnC`, `DapAnD`, `DapAn`, `DoKho`, `ChuDe`, `MaGV`) VALUES
('CH001', 'Trong Excel, hàm nào dùng để tính tổng các ô?', 'SUM()', 'AVERAGE()', 'COUNT()', 'MAX()', 'A', 'Dễ', 'Tin học', 1),
('CH002', 'HTML là viết tắt của cụm từ nào?', 'HyperText Markup Language', 'High Tech Modern Language', 'Home Tool Markup Language', 'Hyperlinks and Text Markup Language', 'A', 'Dễ', 'Tin học', 1),
('CH003', 'Trong Python, từ khóa nào dùng để định nghĩa hàm?', 'def', 'function', 'func', 'define', 'A', 'Trung bình', 'Tin học', 1),
('CH004', 'CSS là viết tắt của gì?', 'Cascading Style Sheets', 'Computer Style Sheets', 'Creative Style Sheets', 'Colorful Style Sheets', 'A', 'Dễ', 'Tin học', 1),
('CH005', 'Trong MySQL, lệnh nào dùng để lấy dữ liệu từ bảng?', 'SELECT', 'GET', 'FETCH', 'RETRIEVE', 'A', 'Trung bình', 'Tin học', 1),
('CH006', 'Ngôn ngữ lập trình nào được sử dụng để phát triển Android?', 'Java', 'Python', 'C++', 'Ruby', 'A', 'Trung bình', 'Tin học', 1),
('CH007', 'Trong Excel, hàm VLOOKUP có tác dụng gì?', 'Tìm kiếm giá trị theo chiều dọc', 'Tính tổng các giá trị', 'Đếm số lượng ô', 'Tính trung bình', 'A', 'Khó', 'Tin học', 1),
('CH008', 'Thuật toán sắp xếp nào có độ phức tạp tốt nhất O(n log n)?', 'Quick Sort', 'Bubble Sort', 'Selection Sort', 'Insertion Sort', 'A', 'Khó', 'Tin học', 1),
('CH009', 'Trong C++, từ khóa nào dùng để khai báo hằng số?', 'const', 'final', 'constant', 'static', 'A', 'Trung bình', 'Tin học', 1),
('CH010', 'Giao thức nào được sử dụng để truyền trang web?', 'HTTP', 'FTP', 'SMTP', 'TCP', 'A', 'Dễ', 'Tin học', 1),
('CH011', 'RAM là viết tắt của gì?', 'Random Access Memory', 'Read Access Memory', 'Rapid Access Memory', 'Real Access Memory', 'A', 'Dễ', 'Tin học', 1),
('CH012', 'Trong Excel, công thức nào đúng để tính trung bình?', '=AVERAGE(A1:A10)', '=AVG(A1:A10)', '=MEAN(A1:A10)', '=MEDIAN(A1:A10)', 'A', 'Dễ', 'Tin học', 1),
('CH013', 'Trong Python, lệnh nào dùng để in ra màn hình?', 'print()', 'console.log()', 'echo', 'System.out.println()', 'A', 'Dễ', 'Tin học', 1),
('CH014', 'SQL là viết tắt của gì?', 'Structured Query Language', 'Simple Query Language', 'Standard Query Language', 'System Query Language', 'A', 'Dễ', 'Tin học', 1),
('CH015', 'Trong lập trình, loop là gì?', 'Vòng lặp', 'Hàm', 'Biến', 'Mảng', 'A', 'Dễ', 'Tin học', 1),
('CH016', 'Trong Java, từ khóa nào dùng để kế thừa lớp?', 'extends', 'inherits', 'implements', 'derives', 'A', 'Trung bình', 'Tin học', 1),
('CH017', 'Cấu trúc dữ liệu Stack hoạt động theo nguyên tắc nào?', 'LIFO (Last In First Out)', 'FIFO (First In First Out)', 'LILO (Last In Last Out)', 'FILO (First In Last Out)', 'A', 'Trung bình', 'Tin học', 1),
('CH018', 'Trong HTML, thẻ nào dùng để tạo liên kết?', '<a>', '<link>', '<href>', '<url>', 'A', 'Dễ', 'Tin học', 1),
('CH019', 'JSON là viết tắt của gì?', 'JavaScript Object Notation', 'Java Standard Object Notation', 'JavaScript Online Notation', 'Java Simple Object Notation', 'A', 'Trung bình', 'Tin học', 1),
('CH020', 'Trong Excel, phím tắt nào để lưu file?', 'Ctrl + S', 'Ctrl + L', 'Alt + S', 'Shift + S', 'A', 'Dễ', 'Tin học', 1);

-- ============================================
-- 5. BẢNG ĐỀ THI
-- ============================================
CREATE TABLE `dethi` (
  `MaDe` varchar(20) NOT NULL,
  `TenDe` varchar(255) NOT NULL,
  `ChuDe` varchar(100) DEFAULT NULL,
  `ThoiGianLamBai` int(11) NOT NULL,
  `SoLuongCauHoi` int(11) NOT NULL,
  `MoTa` text DEFAULT NULL,
  `MaGV` int(11) DEFAULT NULL,
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp(),
  `TrangThai` tinyint(1) NOT NULL DEFAULT 1,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`MaDe`),
  KEY `MaGV` (`MaGV`),
  CONSTRAINT `dethi_ibfk_1` FOREIGN KEY (`MaGV`) REFERENCES `giaovien` (`MaGV`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dữ liệu mẫu đề thi
INSERT INTO `dethi` (`MaDe`, `TenDe`, `ChuDe`, `ThoiGianLamBai`, `SoLuongCauHoi`, `MoTa`, `MaGV`, `TrangThai`) VALUES
('DE001', 'Đề ôn tập Tin học cơ bản', 'Tin học', 30, 15, 'Đề thi ôn tập các kiến thức tin học cơ bản cho học sinh THPT', 1, 1),
('DE002', 'Đề thi thử THPT Quốc gia môn Tin học', 'Tin học', 45, 20, 'Đề thi thử theo cấu trúc kỳ thi THPT Quốc gia', 1, 1),
('DE003', 'Đề ôn tập Excel nâng cao', 'Tin học', 35, 15, 'Các bài tập Excel từ cơ bản đến nâng cao', 1, 1),
('DE004', 'Đề thi thử Lập trình Python', 'Tin học', 40, 15, 'Kiểm tra kiến thức lập trình Python cơ bản', 1, 1),
('DE005', 'Đề tổng hợp kiến thức Tin học THPT', 'Tổng hợp', 50, 20, 'Đề thi tổng hợp toàn bộ kiến thức Tin học THPT', 1, 1);

-- ============================================
-- 6. BẢNG ĐỀ THI - CÂU HỎI (Quan hệ nhiều-nhiều)
-- ============================================
CREATE TABLE `dethi_cauhoi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `MaDe` varchar(20) NOT NULL,
  `MaCH` varchar(20) NOT NULL,
  `ThuTu` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_exam_question` (`MaDe`,`MaCH`),
  KEY `MaCH` (`MaCH`),
  CONSTRAINT `dethi_cauhoi_ibfk_1` FOREIGN KEY (`MaDe`) REFERENCES `dethi` (`MaDe`) ON DELETE CASCADE,
  CONSTRAINT `dethi_cauhoi_ibfk_2` FOREIGN KEY (`MaCH`) REFERENCES `cauhoi` (`MaCH`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dữ liệu mẫu - Đề DE001 (15 câu)
INSERT INTO `dethi_cauhoi` (`MaDe`, `MaCH`, `ThuTu`) VALUES
('DE001', 'CH001', 1),
('DE001', 'CH002', 2),
('DE001', 'CH003', 3),
('DE001', 'CH004', 4),
('DE001', 'CH005', 5),
('DE001', 'CH010', 6),
('DE001', 'CH011', 7),
('DE001', 'CH012', 8),
('DE001', 'CH013', 9),
('DE001', 'CH014', 10),
('DE001', 'CH015', 11),
('DE001', 'CH018', 12),
('DE001', 'CH019', 13),
('DE001', 'CH020', 14),
('DE001', 'CH006', 15);

-- Dữ liệu mẫu - Đề DE002 (20 câu)
INSERT INTO `dethi_cauhoi` (`MaDe`, `MaCH`, `ThuTu`) VALUES
('DE002', 'CH001', 1),
('DE002', 'CH002', 2),
('DE002', 'CH003', 3),
('DE002', 'CH004', 4),
('DE002', 'CH005', 5),
('DE002', 'CH006', 6),
('DE002', 'CH007', 7),
('DE002', 'CH008', 8),
('DE002', 'CH009', 9),
('DE002', 'CH010', 10),
('DE002', 'CH011', 11),
('DE002', 'CH012', 12),
('DE002', 'CH013', 13),
('DE002', 'CH014', 14),
('DE002', 'CH015', 15),
('DE002', 'CH016', 16),
('DE002', 'CH017', 17),
('DE002', 'CH018', 18),
('DE002', 'CH019', 19),
('DE002', 'CH020', 20);

-- Dữ liệu mẫu - Đề DE003 (15 câu Excel)
INSERT INTO `dethi_cauhoi` (`MaDe`, `MaCH`, `ThuTu`) VALUES
('DE003', 'CH001', 1),
('DE003', 'CH007', 2),
('DE003', 'CH012', 3),
('DE003', 'CH020', 4),
('DE003', 'CH002', 5),
('DE003', 'CH004', 6),
('DE003', 'CH010', 7),
('DE003', 'CH011', 8),
('DE003', 'CH013', 9),
('DE003', 'CH014', 10),
('DE003', 'CH015', 11),
('DE003', 'CH016', 12),
('DE003', 'CH018', 13),
('DE003', 'CH019', 14),
('DE003', 'CH005', 15);

-- ============================================
-- 7. BẢNG BÀI LÀM
-- ============================================
CREATE TABLE `bailam` (
  `MaBaiLam` varchar(50) NOT NULL,
  `MaDe` varchar(20) NOT NULL,
  `MaHS` int(11) NOT NULL,
  `ThoiGianBatDau` timestamp NOT NULL DEFAULT current_timestamp(),
  `ThoiGianKetThuc` timestamp NULL DEFAULT NULL,
  `ThoiGianLamBai` int(11) DEFAULT NULL,
  `Diem` decimal(4,2) DEFAULT NULL,
  `SoCauDung` int(11) DEFAULT NULL,
  `TrangThai` enum('dangLam','daHoanThanh','luuNhap') DEFAULT 'dangLam',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`MaBaiLam`),
  KEY `MaDe` (`MaDe`),
  KEY `MaHS` (`MaHS`),
  CONSTRAINT `bailam_ibfk_1` FOREIGN KEY (`MaDe`) REFERENCES `dethi` (`MaDe`) ON DELETE CASCADE,
  CONSTRAINT `bailam_ibfk_2` FOREIGN KEY (`MaHS`) REFERENCES `hocsinh` (`MaHS`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dữ liệu mẫu bài làm
INSERT INTO `bailam` (`MaBaiLam`, `MaDe`, `MaHS`, `ThoiGianBatDau`, `ThoiGianKetThuc`, `ThoiGianLamBai`, `Diem`, `SoCauDung`, `TrangThai`) VALUES
('BL001', 'DE001', 1, '2025-12-13 14:30:00', '2025-12-13 14:55:00', 25, 8.67, 13, 'daHoanThanh'),
('BL002', 'DE002', 1, '2025-12-12 10:00:00', '2025-12-12 10:40:00', 40, 7.50, 15, 'daHoanThanh'),
('BL003', 'DE001', 2, '2025-12-13 15:00:00', '2025-12-13 15:28:00', 28, 9.33, 14, 'daHoanThanh');

-- ============================================
-- 8. BẢNG CHI TIẾT BÀI LÀM
-- ============================================
CREATE TABLE `chitiet_bailam` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `MaBaiLam` varchar(50) NOT NULL,
  `MaCH` varchar(20) NOT NULL,
  `DapAnChon` enum('A','B','C','D') DEFAULT NULL,
  `DungSai` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_answer` (`MaBaiLam`,`MaCH`),
  KEY `MaCH` (`MaCH`),
  CONSTRAINT `chitiet_bailam_ibfk_1` FOREIGN KEY (`MaBaiLam`) REFERENCES `bailam` (`MaBaiLam`) ON DELETE CASCADE,
  CONSTRAINT `chitiet_bailam_ibfk_2` FOREIGN KEY (`MaCH`) REFERENCES `cauhoi` (`MaCH`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dữ liệu mẫu chi tiết bài làm
INSERT INTO `chitiet_bailam` (`MaBaiLam`, `MaCH`, `DapAnChon`, `DungSai`) VALUES
('BL001', 'CH001', 'A', 1),
('BL001', 'CH002', 'A', 1),
('BL001', 'CH003', 'B', 0),
('BL001', 'CH004', 'A', 1),
('BL001', 'CH005', 'A', 1),
('BL001', 'CH006', 'A', 1),
('BL001', 'CH010', 'A', 1),
('BL001', 'CH011', 'A', 1),
('BL001', 'CH012', 'A', 1),
('BL001', 'CH013', 'A', 1),
('BL001', 'CH014', 'B', 0),
('BL001', 'CH015', 'A', 1),
('BL001', 'CH018', 'A', 1),
('BL001', 'CH019', 'A', 1),
('BL001', 'CH020', 'A', 1);

-- ============================================
-- 9. BẢNG PHÁT HIỆN GIAN LẬN
-- ============================================
CREATE TABLE `phathien_gianlan` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `MaBaiLam` varchar(50) NOT NULL,
  `LoaiViPham` enum('thoatTab','copySao','thoatFullScreen','khac') NOT NULL,
  `MoTa` text DEFAULT NULL,
  `ThoiGian` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `MaBaiLam` (`MaBaiLam`),
  CONSTRAINT `phathien_gianlan_ibfk_1` FOREIGN KEY (`MaBaiLam`) REFERENCES `bailam` (`MaBaiLam`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 10. BẢNG SAO LƯU
-- ============================================
CREATE TABLE `saoluu` (
  `MaSaoLuu` varchar(50) NOT NULL,
  `TenFile` varchar(255) NOT NULL,
  `DuongDan` varchar(500) NOT NULL,
  `KichThuoc` bigint(20) DEFAULT NULL,
  `MoTa` text DEFAULT NULL,
  `NgayTao` timestamp NOT NULL DEFAULT current_timestamp(),
  `NguoiTao` int(11) DEFAULT NULL,
  PRIMARY KEY (`MaSaoLuu`),
  KEY `NguoiTao` (`NguoiTao`),
  CONSTRAINT `saoluu_ibfk_1` FOREIGN KEY (`NguoiTao`) REFERENCES `taikhoan` (`MaTK`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 11. BẢNG PERSONAL ACCESS TOKENS (Laravel Sanctum)
-- ============================================
CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TẠO INDEX ĐỂ TỐI ƯU HIỆU SUẤT
-- ============================================
CREATE INDEX idx_bailam_trangthai ON bailam(TrangThai);
CREATE INDEX idx_dethi_trangthai ON dethi(TrangThai);
CREATE INDEX idx_cauhoi_chude ON cauhoi(ChuDe);
CREATE INDEX idx_taikhoan_role ON taikhoan(Role);
CREATE INDEX idx_taikhoan_trangthai ON taikhoan(TrangThai);
CREATE INDEX idx_bailam_mahs ON bailam(MaHS);
CREATE INDEX idx_bailam_made ON bailam(MaDe);

-- ============================================
-- THÔNG TIN TÀI KHOẢN MẶC ĐỊNH
-- ============================================
-- 
-- ADMIN:
--   Username: admin
--   Password: admin123
--   Email: admin@example.com
-- 
-- GIÁO VIÊN:
--   Username: giaovien
--   Password: 123456
--   Email: giaovien@example.com
-- 
-- HỌC SINH:
--   Username: hocsinh
--   Password: 123456
--   Email: hocsinh@example.com
-- 
-- ⚠️ LƯU Ý: Đổi mật khẩu ngay sau khi đăng nhập lần đầu!
-- 
-- ============================================
-- KẾT THÚC DATABASE SCRIPT
-- ============================================
