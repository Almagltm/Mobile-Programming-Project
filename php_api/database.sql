CREATE DATABASE IF NOT EXISTS stok_barang;
USE stok_barang;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    imagePath VARCHAR(255) NOT NULL,
    category VARCHAR(255) NOT NULL,
    code VARCHAR(50) NOT NULL,
    stockIn INT DEFAULT 0,
    stockOut INT DEFAULT 0,
    stockRemaining INT DEFAULT 0
);

-- Seed Data (Optional, similar to dummy_data.dart)
INSERT INTO products (name, imagePath, category, code, stockIn, stockOut, stockRemaining) VALUES
('Potabe barbeque 68 gr', 'assets/images/potabe.png', 'Makanan', '12468', 10, 5, 55),
('Dairy Milk Chocolate', 'assets/images/coklat.png', 'Makanan', '55221', 50, 10, 100),
('Susu Milo Chocolate', 'assets/images/milo.png', 'Minuman', '66255', 200, 20, 55),
('SCARLETT Whitening', 'assets/images/parfume.png', 'Kosmetik', '88212', 150, 50, 55),
('Minyak Kayu Putih', 'assets/images/minyak.png', 'Kosmetik', '99123', 0, 5, 55),
('Hasaplants Koyo', 'assets/images/koyo.png', 'Kosmetik', '77213', 0, 0, 0),
('Pocari Sweat', 'assets/images/pocari.png', 'Minuman', '53791', 0, 110, 10),
('Biskuit Marie Regal', 'assets/images/marie.png', 'Makanan', '11342', 240, 120, 120),
('Insto Regular 7.5ml', 'assets/images/insto.jpg', 'Obat-Obatan', '99881', 50, 10, 40),
('Binder Joyko A5', 'assets/images/binder.jpg', 'Lainnya', '77665', 30, 5, 25),
('Minyak Goreng Sania 2L', 'assets/images/goreng.jpg', 'Makanan', '33445', 100, 20, 80),
('Indomie Goreng', 'assets/images/indomie.jpg', 'Makanan', '22334', 500, 100, 400),
('Sunscreen Azarine', 'assets/images/sunscreen.webp', 'Kosmetik', '55667', 80, 30, 50),
('Tisu Wajah', 'assets/images/tisu.jpg', 'Toiletries', '11223', 200, 50, 150);
