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

-- ==========================================
-- 4. KLASİK YÖNTEMLE TABLO BİRLEŞTİRME (WHERE İLE JOIN)
-- ==========================================
SELECT * FROM products, kleuren;                              -- WHERE şartı olmadığı için her ürünü tüm renklerle eşleştirir (Kartezyen Çarpım Hatası)

SELECT products.naam, products.prijs, kleuren.kleur           -- Ortak sütun üzerinden yalnızca eşleşen kayıtları birleştirir
FROM products, kleuren 
WHERE products.kleurcode = kleuren.kleurcode;

SELECT k.kleur RENK, SUM(p.prijs) TOPLAM_FIYAT                -- 'AS' kullanmadan sütunlara ve tablolara takma ad (Alias) vererek gruplar
FROM kleuren k, products p 
WHERE k.kleurcode = p.kleurcode 
GROUP BY k.kleur;

-- ==========================================
-- 5. MODERN JOIN TÜRLERİ VE OUTER JOIN (INNER, LEFT, RIGHT, FULL, { OJ })
-- ==========================================
-- INNER JOIN: Sadece rengi olan ve eşleşen ürünleri getirir (Monitor gelmez çünkü rengi NULL)
SELECT p.naam, p.prijs, k.kleur 
FROM products p 
INNER JOIN kleuren k ON p.kleurcode = k.kleurcode;

-- LEFT JOIN: Rengi olmasa bile soldaki (products) TÜM ürünleri getirir (Monitor gelir, kleur sütunu NULL görünür)
SELECT p.naam, p.prijs, k.kleur 
FROM products p 
LEFT JOIN kleuren k ON p.kleurcode = k.kleurcode;

-- RIGHT JOIN: Ürünü olmasa bile sağdaki (kleuren) TÜM renkleri getirir (Yeşil 'groen' gelir, ürün adı NULL görünür)
SELECT p.naam, p.prijs, k.kleur 
FROM products p 
RIGHT JOIN kleuren k ON p.kleurcode = k.kleurcode;

-- ODBC Tarzı OUTER JOIN: Slaytlardaki süslü parantezli dış birleştirme yazımı
SELECT kleuren.kleur, SUM(products.prijs) toplam_satis 
FROM { OJ products RIGHT OUTER JOIN kleuren ON kleuren.kleurcode = products.kleurcode } 
GROUP BY kleuren.kleur;

-- FULL JOIN (MySQL'de UNION ile simüle edilir): Hem rengi olmayan ürünleri hem de ürünü olmayan renkleri bir arada gösterir
SELECT p.naam, k.kleur FROM products p LEFT JOIN kleuren k ON p.kleurcode = k.kleurcode
UNION
SELECT p.naam, k.kleur FROM products p RIGHT JOIN kleuren k ON p.kleurcode = k.kleurcode;

-- ==========================================
-- 6. İÇ İÇE SORGULAR (SUBQUERY & GECORRELEERDE SUBQUERY)
-- ==========================================
-- Standart Subquery: İç sorgudan dönen renk koduna sahip ürünleri dış sorguda bulur
SELECT naam, prijs FROM products 
WHERE kleurcode IN (
    SELECT kleurcode FROM kleuren WHERE kleur LIKE '%blauw%'
);

-- İlişkili Alt Sorgu (Gecorreleerde Subquery): İç sorgu (a2), dıştaki sorgunun tablosuna (a1) bağımlı çalışır
SELECT SUM(a1.prijs) AS gekoppelde_totaalprijs 
FROM products a1 
WHERE a1.kleurcode IN (
    SELECT kleurcode FROM kleuren a2 
    WHERE a2.kleurcode = a1.kleurcode
);

-- ==========================================
-- 7. SINAV TAKTİKLERİ VE ÖZEL SORGU KALIPLARI (Tips Sunumu)
-- ==========================================
-- İpucu 1 ('elke' -> GROUP BY) ve HAVING içinde Alias (c) kullanımı (Slayt 7 ve 9):
SELECT kleurcode, COUNT(*) AS c                    -- Hesaplanan ürün sayısına 'c' takma adını verir
FROM products 
WHERE kleurcode IS NOT NULL 
GROUP BY kleurcode                                 -- Soruda 'her bir renk' (elke kleur) dendiği için gruplar
HAVING c < 3;                                      -- Takma adı (c) doğrudan HAVING şartı içinde karşılaştırır

-- İpucu 2 ('meeste' -> ORDER BY ... DESC LIMIT 1) ve Alfabetik Sıralama (Slayt 8):
SELECT naam, prijs FROM products ORDER BY naam ASC;                -- Ürünleri alfabetik sıraya (A'dan Z'ye) göre dizer
SELECT kleurcode, COUNT(*) AS aantal FROM products 
WHERE kleurcode IS NOT NULL GROUP BY kleurcode 
ORDER BY aantal DESC LIMIT 1;                                      -- En çok ürüne sahip (meeste) tek bir renk kodunu getirir

-- İpucu 3: Eşittir (=) yerine BETWEEN ile iki tabloyu veya aralığı bağlama mantığı (Slayt 4):
SELECT p.naam, k.kleur 
FROM products p, kleuren k 
WHERE p.kleurcode = k.kleurcode 
  AND p.aanmaak_datum BETWEEN '2026-11-10' AND '2026-11-11';       -- Tarih aralığı şartı ile birleştirmeyi daraltır

-- ==========================================
-- 8. İLERİ SEVİYE SORGULAR VE JOIN SAYMA (Twee Tabellen Sunumu)
-- ==========================================
-- İleri Seviye (Slayt 13-14): Ortalaması, 'donkerblauw' ürünlerin ortalama fiyatından yüksek olan renkleri bulur
SELECT k.kleur, AVG(p.prijs) AS gem_prijs             -- Her rengin adını ve ortalama fiyatını seçer
FROM kleuren k, products p                            -- İki tabloyu takma adlarla çağırır
WHERE k.kleurcode = p.kleurcode                       -- Ortak renk kodu üzerinden birleştirir
GROUP BY k.kleur                                      -- Renk adına göre gruplar
HAVING AVG(p.prijs) > (                               -- Ortalamayı, içerideki alt sorgunun ortalamasıyla kıyaslar
    SELECT AVG(p2.prijs)                              -- Alt sorgu: Sadece 'donkerblauw' ürünlerin ortalama fiyatını hesaplar
    FROM products p2, kleuren k2 
    WHERE k2.kleurcode = p2.kleurcode 
      AND k2.kleur = 'donkerblauw'
);

-- Slayt 22-23: MySQL'de UNION ile yapılan FULL JOIN'in toplam satır sayısını (COUNT) bulma
SELECT COUNT(*) AS full_join_totaal FROM (            -- Dış sorgu: İki birleşimin tekrarsız toplam satır sayısını sayar
    SELECT p.id, p.naam, k.kleur FROM products p LEFT JOIN kleuren k ON p.kleurcode = k.kleurcode
    UNION
    SELECT p.id, p.naam, k.kleur FROM products p RIGHT JOIN kleuren k ON p.kleurcode = k.kleurcode
) AS gecombineerde_tabel;                             -- MySQL'de FROM içindeki alt sorguya takma ad vermek zorunludur
