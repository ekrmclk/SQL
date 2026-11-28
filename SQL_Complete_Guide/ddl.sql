-- ==========================================
-- 1. VERİTABANI OLUŞTURMA VE SEÇME
-- ==========================================
CREATE DATABASE IF NOT EXISTS winkel;       -- 'winkel' adında veritabanı yoksa oluşturur (varsa hata vermez)
CREATE DATABASE geoict;                     -- Kontrol yapmadan doğrudan 'geoict' veritabanını oluşturur
USE winkel;                                 -- Oluşturulan veritabanını aktif hale getirir

-- ==========================================
-- 2. TABLO OLUŞTURMA VE SLAYTLARDAKİ VERİ TİPLERİ
-- ==========================================
CREATE TABLE IF NOT EXISTS kleuren (        -- 'kleuren' tablosu yoksa oluşturur
    kleurcode TINYINT UNSIGNED PRIMARY KEY, -- 0-255 arası pozitif tam sayı ve Birincil Anahtar (PK)
    kleur VARCHAR(30)                       -- En fazla 30 karakterlik değişken uzunluklu metin
);

CREATE TABLE IF NOT EXISTS products (       -- 'products' tablosu yoksa oluşturur
    id INTEGER PRIMARY KEY,                 -- Standart tam sayı (INT olarak da yazılır) ve Birincil Anahtar (PK)
    productnaam CHAR(40),                   -- Sabit 40 karakterlik metin (az karakter girilse bile 40 yer kaplar)
    prijs REAL,                             -- Ondalıklı sayılar (örneğin 19.95) için kullanılır
    aanmaak_datum DATE,                     -- Sadece yıl-ay-gün ('1999-01-05') formatında tarih tutar
    laatste_update DATETIME,                -- Tarih ve saati birlikte ('1999-01-05 14:30:00') tutar
    kleurcode TINYINT UNSIGNED              -- 'kleuren' tablosuna bağlanacak Yabancı Anahtar (FK) sütunu
);

-- ==========================================
-- 3. MEVCUT TABLO YAPISINI DEĞİŞTİRME (ALTER)
-- ==========================================
ALTER TABLE products ADD COLUMN gewicht REAL;                     -- Tabloya 'gewicht' adında yeni bir sütun ekler
ALTER TABLE products CHANGE COLUMN productnaam naam VARCHAR(50);  -- Mevcut sütunun adını ve veri tipini değiştirir
ALTER TABLE products DROP COLUMN gewicht;                         -- 'gewicht' sütununu tablodan kalıcı olarak siler

-- ==========================================
-- 4. KALICI SİLME İŞLEMLERİ (DROP - GERİ DÖNÜŞÜ YOKTUR)
-- ==========================================
DROP TABLE products;                        -- 'products' tablosunu içindeki tüm verilerle birlikte tamamen siler
DROP DATABASE winkel;                       -- 'winkel' veritabanını içindeki tüm tablolarla birlikte siler
