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