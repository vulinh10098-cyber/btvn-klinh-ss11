-- bài 1
-- Tạo cơ sở dữ liệu (nếu chưa có)

CREATE DATABASE AlphaBooks;
USE AlphaBooks;

-- Tạo bảng Sach
CREATE TABLE Sach (
    id_sach INT PRIMARY KEY,
    ten_sach NVARCHAR(255),
    tac_gia NVARCHAR(100),
    gia_ban DECIMAL(10, 2)
);

-- Tạo bảng ChiTietDonHang
CREATE TABLE ChiTietDonHang (
    id_chi_tiet INT PRIMARY KEY,
    id_don_hang INT,
    id_sach INT,
    so_luong INT
);

-- Chèn dữ liệu mẫu vào Sach
INSERT INTO Sach (id_sach, ten_sach, tac_gia, gia_ban) VALUES
(101, N'Đắc Nhân Tâm', N'Dale Carnegie', 120000),
(102, N'Nhà Giả Kim', N'Paulo Coelho', 95000),
(103, N'Muôn Kiếp Nhân Sinh', N'Nguyên Phong', 150000),
(104, N'Tư Duy Nhanh và Chậm', N'Daniel Kahneman', 250000);

-- Chèn dữ liệu mẫu vào ChiTietDonHang
INSERT INTO ChiTietDonHang (id_chi_tiet, id_don_hang, id_sach, so_luong) VALUES
(1, 501, 102, 1),
(2, 501, 103, 2),
(3, 502, 101, 1),
(4, 503, 102, 3);


SELECT ctdh.id_don_hang, s.ten_sach, ctdh.so_luong, s.gia_ban
FROM ChiTietDonHang ctdh
INNER JOIN Sach s ON ctdh.id_sach = s.id_sach;

SELECT ctdh.id_don_hang, s.ten_sach, ctdh.so_luong, s.gia_ban, (ctdh.so_luong * s.gia_ban) AS doanh_thu_dong
FROM ChiTietDonHang ctdh
INNER JOIN Sach s ON ctdh.id_sach = s.id_sach;

SELECT ctdh.id_don_hang, s.ten_sach, ctdh.so_luong, s.gia_ban, (ctdh.so_luong * s.gia_ban) AS doanh_thu_dong
FROM ChiTietDonHang ctdh
INNER JOIN Sach s ON ctdh.id_sach = s.id_sach
ORDER BY doanh_thu_dong DESC;

-- Bài 2



-- Tạo cơ sở dữ liệu (nếu chưa có)
CREATE DATABASE TheCoffeeHouse;
USE TheCoffeeHouse;

-- Tạo bảng KhachHang
CREATE TABLE KhachHang (
    id_khach_hang INT PRIMARY KEY,
    ho_ten NVARCHAR(100),
    email VARCHAR(100)
);

-- Tạo bảng GiaoDich
CREATE TABLE GiaoDich (
    id_giao_dich INT PRIMARY KEY,
    id_khach_hang INT,
    ngay_giao_dich DATE,
    so_tien DECIMAL(10, 2)
);

-- Chèn dữ liệu mẫu vào KhachHang
INSERT INTO KhachHang (id_khach_hang, ho_ten, email) VALUES
(1, N'Nguyễn Văn An', 'an.nguyen@email.com'),
(2, N'Trần Thị Bình', 'binh.tran@email.com'),
(3, N'Lê Minh Cường', 'cuong.le@email.com'),
(4, N'Phạm Thị Dung', 'dung.pham@email.com');

-- Chèn dữ liệu mẫu vào GiaoDich
INSERT INTO GiaoDich (id_giao_dich, id_khach_hang, ngay_giao_dich, so_tien) VALUES
(1001, 1, '2023-10-25', 150000),
(1002, 3, '2023-10-26', 95000),
(1003, 1, '2023-10-28', 210000);


SELECT kh.ho_ten, kh.email, gd.id_giao_dich, gd.so_tien
FROM KhachHang kh
LEFT JOIN GiaoDich gd ON kh.id_khach_hang = gd.id_khach_hang;

SELECT kh.ho_ten, kh.email, gd.id_giao_dich, gd.so_tien
FROM KhachHang kh
LEFT JOIN GiaoDich gd ON kh.id_khach_hang = gd.id_khach_hang
WHERE gd.id_giao_dich IS NOT NULL
ORDER BY gd.so_tien DESC;

SELECT kh.ho_ten, kh.email, gd.id_giao_dich, gd.so_tien
FROM KhachHang kh
LEFT JOIN GiaoDich gd ON kh.id_khach_hang = gd.id_khach_hang
WHERE gd.id_giao_dich IS NULL;

-- Bài 3

-- Tạo cơ sở dữ liệu (nếu chưa có)
CREATE DATABASE FPTSoftware;
USE FPTSoftware;

-- Tạo bảng NhanVien
CREATE TABLE NhanVien (
    id_nhan_vien INT PRIMARY KEY,
    ho_ten NVARCHAR(100),
    chuc_vu NVARCHAR(100),
    id_quan_ly INT
);

-- Chèn dữ liệu mẫu vào NhanVien
INSERT INTO NhanVien (id_nhan_vien, ho_ten, chuc_vu, id_quan_ly) VALUES
(1, N'Nguyễn Thị Mai', N'Giám đốc dự án', NULL),
(2, N'Trần Văn Hùng', N'Trưởng nhóm Kỹ thuật', 1),
(3, N'Lê Bảo Anh', N'Lập trình viên Senior', 2),
(4, N'Phạm Minh Tuấn', N'Lập trình viên Junior', 2),
(5, N'Vũ Thu Trang', N'Trưởng nhóm Kiểm thử', 1);

SELECT nv.ho_ten AS TenNhanVien, nv.chuc_vu AS ChucVuNhanVien, ql.ho_ten AS TenQuanLy
FROM NhanVien nv
INNER JOIN NhanVien ql ON nv.id_quan_ly = ql.id_nhan_vien;

SELECT nv.ho_ten AS TenNhanVien, nv.chuc_vu AS ChucVuNhanVien, ql.ho_ten AS TenQuanLy
FROM NhanVien nv
INNER JOIN NhanVien ql ON nv.id_quan_ly = ql.id_nhan_vien
WHERE ql.ho_ten = N'Trần Văn Hùng';

SELECT nv.ho_ten AS TenNhanVien, nv.chuc_vu AS ChucVuNhanVien, ql.ho_ten AS TenQuanLy, ql.chuc_vu AS ChucVuQuanLy
FROM NhanVien nv
INNER JOIN NhanVien ql ON nv.id_quan_ly = ql.id_nhan_vien;

-- Bài 4

-- Tạo cơ sở dữ liệu (nếu chưa có)
CREATE DATABASE KhoHangDB;
USE KhoHangDB;

-- Tạo bảng SanPham
CREATE TABLE SanPham (
    id_san_pham VARCHAR(10) PRIMARY KEY,
    ten_san_pham NVARCHAR(255),
    danh_muc NVARCHAR(100)
);

-- Tạo bảng KhoHang
CREATE TABLE KhoHang (
    id_kho INT PRIMARY KEY,
    id_san_pham VARCHAR(10),
    so_luong_ton INT
);

-- Chèn dữ liệu mẫu vào SanPham
INSERT INTO SanPham (id_san_pham, ten_san_pham, danh_muc) VALUES
('SP001', N'Điện thoại iPhone 15', N'Điện tử'),
('SP002', N'Laptop Dell XPS', N'Điện tử'),
('SP003', N'Nồi chiên không dầu Philips', N'Gia dụng');

-- Chèn dữ liệu mẫu vào KhoHang
INSERT INTO KhoHang (id_kho, id_san_pham, so_luong_ton) VALUES
(1, 'SP001', 50),
(2, 'SP003', 120),
(3, 'SP004', 30),
(4, 'SP005', 15);

SELECT kh.id_kho, kh.id_san_pham, kh.so_luong_ton, sp.ten_san_pham
FROM SanPham sp
RIGHT JOIN KhoHang kh ON sp.id_san_pham = kh.id_san_pham;

SELECT kh.id_kho, kh.id_san_pham, kh.so_luong_ton, sp.ten_san_pham
FROM SanPham sp
RIGHT JOIN KhoHang kh ON sp.id_san_pham = kh.id_san_pham
WHERE sp.ten_san_pham IS NOT NULL;

SELECT kh.id_kho, kh.id_san_pham, kh.so_luong_ton, sp.ten_san_pham
FROM SanPham sp
RIGHT JOIN KhoHang kh ON sp.id_san_pham = kh.id_san_pham
WHERE sp.ten_san_pham IS NULL;

-- Bài 5

-- Tạo cơ sở dữ liệu (nếu chưa có)
CREATE DATABASE BanHangDB;
USE BanHangDB;

-- Tạo bảng NhaCungCap
CREATE TABLE NhaCungCap (
    id_ncc INT PRIMARY KEY,
    ten_ncc NVARCHAR(100)
);

-- Tạo bảng SanPham
CREATE TABLE SanPham (
    id_sp INT PRIMARY KEY,
    ten_sp NVARCHAR(100),
    id_ncc INT
);

-- Tạo bảng ChiTietDonHang
CREATE TABLE ChiTietDonHang (
    id_don_hang INT,
    id_sp INT,
    so_luong INT,
    PRIMARY KEY (id_don_hang, id_sp)
);

-- Chèn dữ liệu mẫu vào NhaCungCap
INSERT INTO NhaCungCap (id_ncc, ten_ncc) VALUES
(1, N'Vinamilk'),
(2, N'Orion'),
(3, N'Acecook');

-- Chèn dữ liệu mẫu vào SanPham
INSERT INTO SanPham (id_sp, ten_sp, id_ncc) VALUES
(101, N'Sữa tươi tiệt trùng', 1),
(102, N'Sữa chua Probi', 1),
(201, N'Bánh Chocopie', 2),
(301, N'Mì Hảo Hảo', 3);

-- Chèn dữ liệu mẫu vào ChiTietDonHang
INSERT INTO ChiTietDonHang (id_don_hang, id_sp, so_luong) VALUES
(1001, 101, 5),
(1001, 301, 10),
(1002, 201, 3),
(1003, 102, 12),
(1003, 101, 4);

SELECT ctdh.id_don_hang, sp.ten_sp, ncc.ten_ncc, ctdh.so_luong
FROM ChiTietDonHang ctdh
INNER JOIN SanPham sp ON ctdh.id_sp = sp.id_sp
INNER JOIN NhaCungCap ncc ON sp.id_ncc = ncc.id_ncc;

SELECT ctdh.id_don_hang, sp.ten_sp, ncc.ten_ncc, ctdh.so_luong
FROM ChiTietDonHang ctdh
INNER JOIN SanPham sp ON ctdh.id_sp = sp.id_sp
INNER JOIN NhaCungCap ncc ON sp.id_ncc = ncc.id_ncc
WHERE ncc.ten_ncc = N'Vinamilk';

SELECT ctdh.id_don_hang, sp.ten_sp, ncc.ten_ncc, ctdh.so_luong
FROM ChiTietDonHang ctdh
INNER JOIN SanPham sp ON ctdh.id_sp = sp.id_sp
INNER JOIN NhaCungCap ncc ON sp.id_ncc = ncc.id_ncc
WHERE ncc.ten_ncc = N'Vinamilk'
ORDER BY ctdh.so_luong DESC;

-- Bài 6

-- Tạo bảng KhachHang
CREATE TABLE KhachHang (
    id_kh INT PRIMARY KEY,
    ho_ten NVARCHAR(100),
    kenh_dang_ky NVARCHAR(50),
    id_nguoi_gioi_thieu INT NULL
);

-- Chèn dữ liệu vào bảng KhachHang
INSERT INTO KhachHang (id_kh, ho_ten, kenh_dang_ky, id_nguoi_gioi_thieu) VALUES
(1, N'An', N'Quảng cáo Facebook', NULL),
(2, N'Bình', N'Chi nhánh', NULL),
(3, N'Cường', N'Bạn bè giới thiệu', 1),
(4, N'Dũng', N'Google Ads', NULL),
(5, N'Giang', N'Bạn bè giới thiệu', 2),
(6, N'Hương', N'Bạn bè giới thiệu', 1);

SELECT 
    K1.ho_ten AS NguoiDuocGioiThieu,
    K2.ho_ten AS NguoiGioiThieu,
    K2.kenh_dang_ky AS KenhCuaNguoiGioiThieu
FROM 
    KhachHang K1
LEFT JOIN 
    KhachHang K2 ON K1.id_nguoi_gioi_thieu = K2.id_kh
WHERE
    K1.id_nguoi_gioi_thieu IS NOT NULL;
    
    SELECT 
    K1.ho_ten AS NguoiDuocGioiThieu,
    K2.ho_ten AS NguoiGioiThieu,
    K2.kenh_dang_ky AS KenhCuaNguoiGioiThieu
FROM 
    KhachHang K1
JOIN 
    KhachHang K2 ON K1.id_nguoi_gioi_thieu = K2.id_kh
WHERE
    K2.kenh_dang_ky = N'Quảng cáo Facebook';
    
    SELECT 
    K1.ho_ten AS NguoiDuocGioiThieu,
    K2.ho_ten AS NguoiGioiThieu,
    K2.kenh_dang_ky AS KenhCuaNguoiGioiThieu
FROM 
    KhachHang K1
JOIN 
    KhachHang K2 ON K1.id_nguoi_gioi_thieu = K2.id_kh
WHERE
    K2.kenh_dang_ky = N'Chi nhánh';
    
    /*
Dựa vào kết quả của nhiệm vụ 2 và 3:

- Kênh 'Quảng cáo Facebook' đã giới thiệu 2 khách hàng mới (Cường và Hương).
- Kênh 'Chi nhánh' chỉ giới thiệu 1 khách hàng mới (Giang).

Như vậy, 'Quảng cáo Facebook' dường như tạo ra những người giới thiệu tích cực hơn trong tập dữ liệu mẫu này do số lượng khách hàng được giới thiệu bởi người từ kênh này nhiều hơn. Điều này có thể chỉ ra hiệu quả lan tỏa tốt hơn của kênh này qua cơ chế giới thiệu.
*/


-- Bài 7

SELECT c.name AS Ten_The_Loai,
    COUNT(r.rental_id) AS So_Luot_Thue
FROM category c
INNER JOIN film_category fc ON c.category_id = fc.category_id
INNER JOIN film f ON fc.film_id = f.film_id
INNER JOIN inventory i ON f.film_id = i.film_id
INNER JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY c.name
ORDER BY So_Luot_Thue DESC
LIMIT 5;


SELECT f.title AS Ten_Phim_Chua_Nhap
FROM film f
LEFT JOIN inventory i ON f.film_id = i.film_id
WHERE i.inventory_id IS NULL;

/*
Nhận định về Danh mục:
- Dựa vào kết quả Nhiệm vụ 1, nên tập trung nhập hàng vào các thể loại có lượt thuê cao nhất vì đây là nhóm thể loại phim được khách hàng ưu chuộng, giúp tối đa hóa doanh thu và giảm tồn kho.
- Việc tập trung vào thể loại phổ biến cũng giúp cải thiện hiệu quả sử dụng vốn lưu kho và tăng tốc độ quay vòng hàng hóa.

Hành động với "Tồn Kho Chết":
- Những phim chưa từng được nhập kho hiện không tạo ra doanh thu nhưng vẫn tồn tại trong danh mục.
- Đề xuất phân tích thêm về nhu cầu thị trường cho các phim này, xem xét loại bỏ hoặc tạm dừng nhập các phim không phù hợp nhằm tối ưu hóa danh mục.
- Tuy nhiên, không nên loại bỏ ngay lập tức nếu có khả năng các phim này sẽ phù hợp trong tương lai hoặc để phục vụ nhu cầu đặc biệt.

Mở rộng Vấn đề:
- Một phim chưa từng được nhập kho có thể do nguyên nhân khác như:
    + Phim mới chưa được phân phối tới các cửa hàng.
    + Có thể là phim đặc biệt chỉ phục vụ kênh phân phối khác (ví dụ: cho thuê online hoặc sự kiện riêng biệt).
    + Hạn chế hợp đồng hoặc vấn đề bản quyền ngăn cản nhập kho.
    + Chiến lược thử nghiệm thị trường chưa được triển khai đầy đủ.
*/

-- Bài 8 

SELECT 
    c1.first_name + ' ' + c1.last_name AS Ten_Khach_Hang_1,
    c2.first_name + ' ' + c2.last_name AS Ten_Khach_Hang_2,
    c1.email AS Email_Khach_Hang_1,
    ci.city AS Ten_Thanh_Pho
FROM customer c1
INNER JOIN address a1 ON c1.address_id = a1.address_id
INNER JOIN city ci ON a1.city_id = ci.city_id
INNER JOIN customer c2 ON c1.customer_id < c2.customer_id  -- tránh trùng lặp và loại khách hàng chính nó
INNER JOIN address a2 ON c2.address_id = a2.address_id
WHERE a1.city_id = a2.city_id;


/*
Hiệu quả của Chiến dịch:
- Nếu số lượng cặp khách hàng sống cùng thành phố lớn, ý tưởng chiến dịch "Cùng xem phim, thêm bạn hiền" có tiềm năng tốt vì có nhiều khách hàng có thể giới thiệu nhau dựa trên địa lý.
- Tuy nhiên, nếu số lượng cặp thấp, chiến dịch cần bổ sung nhiều yếu tố khác để tăng khả năng kết nối, ví dụ như nhóm sở thích chung.

Rủi ro và Cân nhắc:
- Việc gửi email dựa trên thông tin "người hàng xóm" có thể gây lo ngại về quyền riêng tư nếu khách hàng cảm thấy thông tin cá nhân bị sử dụng không phù hợp hoặc bị lộ.
- Để vừa hiệu quả vừa tôn trọng khách hàng, cần:
  + Thiết kế email không tiết lộ thông tin cá nhân chi tiết của người khác.
  + Xin phép và cho phép khách hàng từ chối nhận email.
  + Dùng ngôn ngữ nhẹ nhàng, tập trung vào lợi ích chung và sự kiện, tránh xâm phạm quyền riêng tư.

Cải tiến phương pháp:
- Ngoài cùng thành phố, có thể kết hợp điều kiện:
  + Hai người từng thuê cùng một bộ phim hoặc cùng thể loại phim yêu thích (từ dữ liệu thuê và thể loại).
  + Thời gian thuê gần nhau để tăng khả năng tương tác.
  + Dựa trên địa chỉ cụ thể hơn như quận/huyện, hoặc bán kính địa lý gần trong thành phố (nếu có tọa độ).
- Việc này giúp xác định các cặp khách hàng có nhiều khả năng quen biết hoặc có sở thích chung, tăng hiệu quả chiến dịch.
*/

-- Bài 9

-- Tạo bảng ảo Ma trận Thể loại - Quốc gia
-- Tạo bảng ảo Ma trận Thể loại - Quốc gia
WITH Market_Matrix AS (
    SELECT 
        c.category_id,
        c.name AS Ten_The_Loai,
        co.country_id,
        co.country AS Ten_Quoc_Gia
    FROM 
        category c
    CROSS JOIN 
        country co  
        ), Actual_Performance AS (
    SELECT 
        co.country_id,
        c.category_id,
        COUNT(r.rental_id) AS Tong_So_Luot_Thue
    FROM 
        rental r
        INNER JOIN inventory i ON r.inventory_id = i.inventory_id
        INNER JOIN film f ON i.film_id = f.film_id
        INNER JOIN film_category fc ON f.film_id = fc.film_id
        INNER JOIN category c ON fc.category_id = c.category_id
        INNER JOIN customer cu ON r.customer_id = cu.customer_id
        INNER JOIN address a ON cu.address_id = a.address_id
        INNER JOIN city ci ON a.city_id = ci.city_id
        INNER JOIN country co ON ci.country_id = co.country_id
    GROUP BY 
        co.country_id,
        c.category_id
)

SELECT 
    mm.Ten_Quoc_Gia,
    mm.Ten_The_Loai,
    COALESCE(ap.Tong_So_Luot_Thue, 0) AS Tong_So_Luot_Thue
FROM 
    Market_Matrix mm
LEFT JOIN 
    Actual_Performance ap ON mm.country_id = ap.country_id 
                         AND mm.category_id = ap.category_id
ORDER BY 
    mm.Ten_Quoc_Gia,
    mm.Ten_The_Loai;
    /*
Phương pháp luận:
- CROSS JOIN tạo ra ma trận đầy đủ các cặp (thể loại, quốc gia), đảm bảo không bỏ sót bất kỳ khả năng nào trong thị trường tiềm năng.
- LEFT JOIN với dữ liệu thực tế cho phép xác định những cặp thể loại - quốc gia chưa có lượt thuê, tức khoảng trống tiềm năng.
- Phương pháp này vượt trội hơn INNER JOIN vì INNER JOIN chỉ trả về các cặp đã có hiện diện trong dữ liệu, không thể phản ánh cơ hội thị trường đang bị bỏ lỡ.

Ba Cơ hội Lớn nhất:
1. Thể loại 'Sports' ở quốc gia 'Canada' (ví dụ): Mức thuê hiện tại gần như 0 trong khi thể loại này rất phổ biến ở các quốc gia lân cận.
2. Thể loại 'Children' ở quốc gia 'France': Số lượt thuê thấp trong thị trường lớn, cơ hội khai thác khách hàng gia đình.
3. Thể loại 'Action' ở quốc gia 'Thailand' hoặc một thị trường đang tăng trưởng: Đây là thể loại phổ biến toàn cầu nhưng chưa được khai thác tương xứng.

Đề xuất Quy trình Hành động:
- Bước 1 (Phân tích): Quyết định chọn top 5 cơ hội bị bỏ lỡ dựa trên cột Tong_So_Luot_Thue = 0 hoặc rất thấp.
- Bước 2 (Thử nghiệm): Thực hiện chiến dịch marketing A/B test tại quốc gia đó cho thể loại phim được chọn, đo lường phản hồi khách hàng và lượt thuê.
- Bước 3 (Đo lường & Mở rộng): Nếu hiệu quả, mở rộng phân phối phim, tăng nhập thể loại đó và nhân rộng chiến dịch trên toàn bộ thị trường tương ứng.

Việc áp dụng quy trình này định kỳ hàng quý giúp chủ động phát hiện và khai thác cơ hội mới, tối ưu hóa tối đa chiến lược mở rộng danh mục sản phẩm và thị trường.
*/