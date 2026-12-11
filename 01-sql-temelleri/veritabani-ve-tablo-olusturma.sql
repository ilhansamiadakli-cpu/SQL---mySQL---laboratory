-- *CREATE DATABASE IF NOT EXISTS universite
-- "universite" adında bir veritabanı oluşturur.
-- *IF NOT EXISTS, veritabanı zaten varsa hata oluşmasını önler.
-- *CHARACTER SET utf8mb4, Unicode karakterlerin (Türkçe karakterler ve emojiler dahil) saklanmasını sağlar.
-- COLLATE utf8mb4_unicode_ci, metinlerin Unicode kurallarına göre karşılaştırılıp sıralanmasını sağlar.
CREATE DATABASE IF NOT EXISTS universite
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

-- USE universite
-- Sonraki SQL komutlarının "universite" veritabanında çalışmasını sağlar.
USE universite;

--* CREATE TABLE IF NOT EXISTS ogrenciler
-- "ogrenciler" adında bir tablo oluşturur.
-- IF NOT EXISTS, tablo zaten varsa hata oluşmasını önler.
-- OGRENCI_ID INT AUTO_INCREMENT PRIMARY KEY:
--   Her öğrenci için otomatik artan tam sayı kimliği oluşturur; bu sütun tablonun benzersiz birincil anahtarıdır.
-- AD VARCHAR(255) NOT NULL: En fazla 255 karakterlik, boş bırakılamayan öğrenci adı.
-- SOYAD VARCHAR(255) NOT NULL: En fazla 255 karakterlik, boş bırakılamayan öğrenci soyadı.
-- YAS INT NOT NULL: Boş bırakılamayan öğrenci yaşı (tam sayı).
-- BOLUM VARCHAR(255): En fazla 255 karakterlik bölüm bilgisi; NULL olabilir.
CREATE TABLE IF NOT EXISTS ogrenciler(
    OGRENCI_ID INT AUTO_INCREMENT PRIMARY KEY,
    AD Varchar(255) NOT NULL,
    SOYAD Varchar(255) NOT NULL,
    YAS INT NOT NULL,
    BOLUM Varchar(255) 
);
--* FOREIGN KEY (sutun_adi)
-- Bu kısıtlama, ilişkili olmayan bir kaydın eklenmesini önleyerek tablolar arasındaki tutarlılığı korur.
--* REFERENCES hedef_tablo(hedef_sutun)
-- REFERENCES hedef_tablo(hedef_sutun), yabancı anahtarın hangi tablonun hangi sütununa başvuracağını belirtir.
--* ON UPDATE CASCADE
-- ON UPDATE CASCADE, başvurulan sütundaki değer değişince bağlı tablodaki yabancı anahtar değerini de günceller.
--* ON DELETE CASCADE
-- ON DELETE CASCADE, başvurulan kayıt silinince ona bağlı kayıtları da siler.
-- Not: "ON CASCADE" tek başına geçerli bir MySQL ifadesi değildir; ON UPDATE veya ON DELETE ile kullanılmalıdır.