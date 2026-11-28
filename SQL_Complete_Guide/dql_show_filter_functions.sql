USE winkel; -- 'winkel' veritabanını aktif hale getirir

-- ==========================================
-- 0. HAZIRLIK: TEST VERİLERİNİ DÜZENLEME (Alt + X ile seçip çalıştırın)
-- ==========================================
DELETE FROM products; -- Tablodaki eski test kayıtlarını temizler
INSERT INTO products VALUES (1, 'Laptop', 850.50, '2026-11-10', '2026-11-10 14:00:00', 1);      -- Mavi Laptop
INSERT INTO products VALUES (2, 'Muis', 25.00, '2026-11-11', '2026-11-11 15:00:00', 2);         -- Kırmızı Muis
INSERT INTO products VALUES (3, 'Toetsenbord', 75.90, '2026-11-11', NULL, 1);                  -- Mavi Toetsenbord (Saat alanı NULL)
INSERT INTO products VALUES (4, 'Monitor', 450.00, '2026-11-12', '2026-11-12 09:30:00', NULL); -- Rengi atanmamış Monitor (kleurcode NULL)

-- ==========================================
-- 1. TEMEL VERİ ÇEKME VE TEKİLLEŞTİRME
-- ==========================================
SELECT * FROM products;                     -- Tablodaki tüm sütunları ve tüm satırları getirir
SELECT naam, prijs FROM products;           -- Sadece belirtilen sütunları getirir
SELECT DISTINCT kleurcode FROM products;    -- Tekrar eden renk kodlarını eleyerek benzersiz kodları listeler

-- ==========================================
-- 2. KOŞULLU FİLTRELEME (WHERE, AND/OR, IN, BETWEEN, LIKE, IS NULL)
-- ==========================================
SELECT naam, prijs FROM products WHERE prijs > 100;                             -- Fiyatı 100'den büyük ürünleri getirir
SELECT * FROM products WHERE prijs > 50 AND kleurcode = 1;                      -- Her iki şartı da aynı anda sağlayan kayıtları getirir
SELECT * FROM products WHERE kleurcode = 1 OR kleurcode = 2;                    -- İki şarttan en az birini sağlayan kayıtları getirir
SELECT * FROM products WHERE kleurcode IN (1, 2);                               -- Renk kodu liste içindekilerden biri olanları getirir
SELECT * FROM products WHERE aanmaak_datum BETWEEN '2026-11-10' AND '2026-11-11'; -- İki tarih arasındaki kayıtları getirir
SELECT * FROM products WHERE naam LIKE '%top%';                                 -- Adının içinde 'top' geçen ürünleri bulur (% çoklu karakter)
SELECT * FROM products WHERE naam LIKE 'M_is';                                  -- İkinci harfi herhangi bir tek karakter olanı bulur (_ tek karakter)
SELECT * FROM products WHERE laatste_update IS NULL;                            -- Güncelleme saati boş (NULL) olan kayıtları getirir

-- ==========================================
-- 3. MATEMATİKSEL FONKSİYONLAR, GRUPLAMA, SIRALAMA VE SINIRLANDIRMA
-- ==========================================
SELECT COUNT(*) AS totaal_producten, SUM(prijs) AS totale_waarde, AVG(prijs) AS gem_prijs, MIN(prijs) AS min_prijs, MAX(prijs) AS max_prijs FROM products; -- Tüm hesaplama fonksiyonlarını gösterir

SELECT kleurcode, COUNT(*) AS aantal, AVG(prijs) AS gem_prijs -- Her renk kodunun ürün sayısını ve ortalama fiyatını hesaplar
FROM products                                                 -- Verinin çekileceği tabloyu belirtir
WHERE kleurcode IS NOT NULL                                   -- Rengi boş olmayan ürünleri dahil eder
GROUP BY kleurcode                                            -- Sonuçları renk koduna göre gruplar
HAVING AVG(prijs) > 50                                        -- Ortalaması 50'den büyük olan grupları filtreler (fonksiyon şartı)
ORDER BY gem_prijs DESC                                       -- Ortalamaya göre büyükten küçüğe sıralar (ASC: küçükten büyüğe)
LIMIT 2;                                                      -- Sadece en üstteki ilk 2 sonucu gösterir

SELECT * FROM products LIMIT 1, 2;                            -- İlk 1 kaydı atlar, 2. ve 3. sıradaki toplam 2 kaydı listeler