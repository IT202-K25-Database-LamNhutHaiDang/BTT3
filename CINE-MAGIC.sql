```sql
CREATE DATABASE QuanLyRapPhim;
USE QuanLyRapPhim;

CREATE TABLE PhongChieu (
    ma_phong INT PRIMARY KEY,
    ten_phong VARCHAR(50),
    trang_thai VARCHAR(50)
);

CREATE TABLE Phim (
    ma_phim INT PRIMARY KEY,
    ten_phim VARCHAR(100),
    the_loai VARCHAR(50),
    thoi_luong INT
);

CREATE TABLE KhachHang (
    ma_khach_hang INT PRIMARY KEY,
    ho_ten VARCHAR(100),
    so_dien_thoai VARCHAR(20)
);

CREATE TABLE LichChieu (
    ma_lich_chieu INT PRIMARY KEY,
    ma_phim INT,
    ma_phong INT,
    ngay_chieu DATE,
    gio_chieu TIME,
    FOREIGN KEY (ma_phim) REFERENCES Phim(ma_phim) ON DELETE CASCADE,
    FOREIGN KEY (ma_phong) REFERENCES PhongChieu(ma_phong)
);

CREATE TABLE Ve (
    ma_ve INT PRIMARY KEY,
    ma_lich_chieu INT,
    ma_khach_hang INT,
    so_ghe VARCHAR(10),
    FOREIGN KEY (ma_lich_chieu) REFERENCES LichChieu(ma_lich_chieu) ON DELETE CASCADE,
    FOREIGN KEY (ma_khach_hang) REFERENCES KhachHang(ma_khach_hang) ON DELETE CASCADE
);

INSERT INTO PhongChieu VALUES
(1, 'Phong 1', 'Hoat dong'),
(2, 'Phong 2', 'Hoat dong'),
(3, 'Phong 3', 'Hoat dong');

INSERT INTO Phim VALUES
(1, 'Avengers', 'Hanh dong', 180),
(2, 'Conan', 'Hoat hinh', 120),
(3, 'Ma Nu', 'Kinh di', 100),
(4, 'Lat Mat', 'Hai', 110);

INSERT INTO KhachHang VALUES
(1, 'Nguyen Van A', '0987654321'),
(2, 'Tran Thi B', '0911111111'),
(3, 'Le Van C', '0922222222');

INSERT INTO LichChieu VALUES
(1, 1, 1, '2026-05-03', '18:00:00'),
(2, 2, 1, '2026-05-03', '20:00:00'),
(3, 3, 2, '2026-05-04', '19:00:00'),
(4, 4, 3, '2026-05-05', '21:00:00');

INSERT INTO Ve VALUES
(1, 1, 1, 'A1'),
(2, 2, 1, 'A2'),
(3, 3, 2, 'B1'),
(4, 4, 3, 'C1');

UPDATE PhongChieu
SET trang_thai = 'Dang bao tri'
WHERE ma_phong = 1;

UPDATE LichChieu
SET ma_phong = 2
WHERE ma_phong = 1;

DELETE FROM Ve
WHERE ma_khach_hang = (
    SELECT ma_khach_hang
    FROM KhachHang
    WHERE so_dien_thoai = '0987654321'
);

DELETE FROM Phim
WHERE ma_phim = 3;

SELECT * FROM PhongChieu;
SELECT * FROM Phim;
SELECT * FROM KhachHang;
SELECT * FROM LichChieu;
SELECT * FROM Ve;
```
