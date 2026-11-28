USE winkel; -- İşlemlerin 'winkel' veritabanında yapılacağını garanti altına alır

-- ==========================================
-- 1. VERİ EKLEME (INSERT INTO)
-- ==========================================
-- Yöntem A: Tüm sütunlara sırasıyla değer girme
INSERT INTO kleuren VALUES (1, 'blauw');  -- 'kleuren' tablosuna mavi rengini ekler
INSERT INTO kleuren VALUES (2, 'rood');   -- 'kleuren' tablosuna kırmızı rengini ekler
INSERT INTO kleuren VALUES (3, 'groen');  -- 'kleuren' tablosuna yeşil rengini ekler

INSERT INTO products VALUES (1, 'Laptop', 850.50, '2026-11-11', '2026-11-11 22:00:00', 1); -- Sona renk kodu (1) eklendi
INSERT INTO products VALUES (2, 'Muis', 25.00, '2026-11-11', '2026-11-11 22:05:00', 2);    -- Sona renk kodu (2) eklendi


-- Yöntem B: Sütun adlarını belirterek değer girme (Slayttaki SET yöntemi)
INSERT INTO kleuren SET kleurcode = 4, kleur = 'geel';                                  -- Sütun adlarıyla sarı rengini ekler
INSERT INTO products SET id = 3, naam = 'Toetsenbord', prijs = 75.90, aanmaak_datum = '2026-11-11'; -- Saat alanını boş (NULL) bırakarak ürün ekler

-- ==========================================
-- 2. MEVCUT VERİYİ GÜNCELLEME (UPDATE)
-- ==========================================
UPDATE products SET prijs = 799.99 WHERE id = 1;            -- ID'si 1 olan Laptop'un fiyatını günceller
UPDATE kleuren SET kleur = 'donkerblauw' WHERE kleurcode = 1; -- Kodu 1 olan rengin adını günceller

-- ==========================================
-- 3. VERİ SİLME (DELETE FROM)
-- ==========================================
DELETE FROM kleuren WHERE kleurcode = 4;                    -- Sadece kodu 4 olan sarı rengini siler
-- DELETE FROM products;                                    -- Başındaki '--' kaldırılırsa tablodaki TÜM ürünleri siler (3. ders için kapalı tutuldu)
