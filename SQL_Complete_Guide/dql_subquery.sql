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
