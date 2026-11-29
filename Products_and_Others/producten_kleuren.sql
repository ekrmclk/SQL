USE producten;

DROP TABLE IF EXISTS kleuren;

CREATE TABLE kleuren (
    kleurcode TINYINT UNSIGNED PRIMARY KEY,
    kleur VARCHAR(30)
);

INSERT INTO kleuren (kleurcode, kleur) VALUES
(1, 'blauw'),
(2, 'rood'),
(3, 'groen'),
(4, 'geel'),
(5, 'zwart'),
(6, 'wit'),
(7, 'paars'),
(8, 'grijs'),
(9, 'lichtblauw'),
(10, 'lichtgroen');

SELECT * FROM kleuren;
