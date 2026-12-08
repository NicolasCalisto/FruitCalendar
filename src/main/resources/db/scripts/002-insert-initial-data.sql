INSERT INTO data_sources (id, code, name, website_url) VALUES
    (1, 'CEASA_PE', 'Ceasa Pernambuco', 'https://www.ceasape.org.br');

INSERT INTO geographic_regions (id, name, state_code, region_type) VALUES
    (1, 'Recife', 'PE', 'MUNICIPIO'),
    (2, 'Região Metropolitana do Recife', 'PE', 'REGIAO'),
    (3, 'Mata Norte', 'PE', 'REGIAO'),
    (4, 'Mata Sul', 'PE', 'REGIAO'),
    (5, 'Agreste Central', 'PE', 'REGIAO'),
    (6, 'Agreste Meridional', 'PE', 'REGIAO'),
    (7, 'Agreste Setentrional', 'PE', 'REGIAO'),
    (8, 'Sertão Central', 'PE', 'REGIAO'),
    (9, 'Sertão do Araripe', 'PE', 'REGIAO'),
    (10, 'Sertão do Moxotó', 'PE', 'REGIAO'),
    (11, 'Sertão do Pajeú', 'PE', 'REGIAO'),
    (12, 'Vale do São Francisco Pernambucano', 'PE', 'REGIAO');

INSERT INTO markets (id, name, municipality, state_code, source_id) VALUES
    (1, 'CEASA/PE - Recife', 'Recife', 'PE', 1);

INSERT INTO fruits (id, name) VALUES
    (1, 'Abacate'),
    (2, 'Abacaxi'),
    (3, 'Acerola'),
    (4, 'Banana'),
    (5, 'Cajá'),
    (6, 'Cajá-umbu'),
    (7, 'Caju'),
    (8, 'Coco'),
    (9, 'Goiaba'),
    (10, 'Graviola'),
    (11, 'Jaca'),
    (12, 'Laranja'),
    (13, 'Limão'),
    (14, 'Mamão'),
    (15, 'Manga'),
    (16, 'Maracujá'),
    (17, 'Melancia'),
    (18, 'Morango'),
    (19, 'Pera'),
    (20, 'Tangerina'),
    (21, 'Uva');

INSERT INTO fruit_varieties (id, fruit_id, name, origin_type) VALUES
    (1, 1, 'Abacate manteiga', 'NACIONAL'),
    (2, 2, 'Abacaxi pérola', 'NACIONAL'),
    (3, 3, 'Acerola', 'NACIONAL'),
    (4, 4, 'Banana maçã', 'NACIONAL'),
    (5, 4, 'Banana pacovan', 'NACIONAL'),
    (6, 4, 'Banana prata', 'NACIONAL'),
    (7, 5, 'Cajá', 'NACIONAL'),
    (8, 6, 'Cajá-umbu', 'NACIONAL'),
    (9, 7, 'Caju', 'NACIONAL'),
    (10, 8, 'Coco seco', 'NACIONAL'),
    (11, 8, 'Coco verde', 'NACIONAL'),
    (12, 9, 'Goiaba', 'NACIONAL'),
    (13, 10, 'Graviola', 'NACIONAL'),
    (14, 11, 'Jaca', 'NACIONAL'),
    (15, 12, 'Laranja mimo', 'NACIONAL'),
    (16, 12, 'Laranja pera', 'NACIONAL'),
    (17, 13, 'Limão taiti', 'NACIONAL'),
    (18, 14, 'Mamão formosa', 'NACIONAL'),
    (19, 14, 'Mamão havaí', 'NACIONAL'),
    (20, 15, 'Manga espada', 'NACIONAL'),
    (21, 15, 'Manga rosa', 'NACIONAL'),
    (22, 15, 'Manga tommy', 'NACIONAL'),
    (23, 16, 'Maracujá', 'NACIONAL'),
    (24, 17, 'Melancia', 'NACIONAL'),
    (25, 18, 'Morango', 'NACIONAL'),
    (26, 19, 'Pera danjour', 'IMPORTADA'),
    (27, 20, 'Tangerina cravo', 'NACIONAL'),
    (28, 20, 'Tangerina murcote', 'NACIONAL'),
    (29, 21, 'Uva itália', 'NACIONAL');

INSERT INTO fruit_aliases (variety_id, alias, normalized_alias) VALUES
    (1, 'ABACATE MANTEIGA', 'ABACATE MANTEIGA'),
    (2, 'ABACAXI PÉROLA', 'ABACAXI PEROLA'),
    (3, 'ACEROLA', 'ACEROLA'),
    (4, 'BANANA MAÇÃ', 'BANANA MACA'),
    (5, 'BANANA PACOVAN', 'BANANA PACOVAN'),
    (6, 'BANANA PRATA', 'BANANA PRATA'),
    (7, 'CAJÁ', 'CAJA'),
    (8, 'CAJÁ UMBU', 'CAJA UMBU'),
    (9, 'CAJU', 'CAJU'),
    (10, 'COCO SECO', 'COCO SECO'),
    (11, 'COCO VERDE', 'COCO VERDE'),
    (12, 'GOIABA', 'GOIABA'),
    (13, 'GRAVIOLA', 'GRAVIOLA'),
    (14, 'JACA', 'JACA'),
    (15, 'LARANJA MIMO', 'LARANJA MIMO'),
    (16, 'LARANJA PERA', 'LARANJA PERA'),
    (17, 'LIMÃO TAITI', 'LIMAO TAITI'),
    (18, 'MAMÃO FORMOSA', 'MAMAO FORMOSA'),
    (19, 'MAMÃO HAVAÍ', 'MAMAO HAVAI'),
    (20, 'MANGA ESPADA', 'MANGA ESPADA'),
    (21, 'MANGA ROSA', 'MANGA ROSA'),
    (22, 'MANGA TOMMY', 'MANGA TOMMY'),
    (23, 'MARACUJÁ', 'MARACUJA'),
    (24, 'MELANCIA', 'MELANCIA'),
    (25, 'MORANGO', 'MORANGO'),
    (26, 'PERA DANJOUR IMPORTADA', 'PERA DANJOUR'),
    (27, 'TANGERINA CRAVO', 'TANGERINA CRAVO'),
    (28, 'TANGERINA MURCOTE', 'TANGERINA MURCOTE'),
    (29, 'UVA ITÁLIA', 'UVA ITALIA');

INSERT INTO source_documents (
    id,
    source_id,
    title,
    document_url
) VALUES (
    1,
    1,
    'Calendário de Comercialização de Hortigranjeiros - CEASA-PE',
    'https://www.ceasape.org.br/assets/repositorio/calendario/16708588784785-calendariosafra.pdf'
);

WITH seasonality_calendar (
    variety_id,
    historical_average_price,
    monthly_pattern
) AS (
    VALUES
        (1, 3.87, 'RGGGGYRRYRRR'),
        (2, 1.38, 'RYRRRRGGGRRR'),
        (3, 2.57, 'GGGRRGGYGRRR'),
        (4, 3.16, 'RRGGGGGGRRRR'),
        (5, 0.99, 'RRGGGGGGRRRR'),
        (6, 0.90, 'GGGRRRRRRGGG'),
        (7, 4.37, 'RRRRRGGGGGGG'),
        (8, 3.50, 'RGGGRYGRRRRR'),
        (9, 2.79, 'RRRGGGGGGYRR'),
        (10, 2.46, 'GGGGGRRRRRRG'),
        (11, 0.69, 'RGRRGYGYRRYG'),
        (12, 2.44, 'GGGYRRYRRGRG'),
        (13, 3.70, 'GRRRRRRRRGRG'),
        (14, 1.66, 'GGGGGRRRRRRY'),
        (15, 1.51, 'YGGGGYRRRRRG'),
        (16, 1.28, 'RRRYRRRRGGGY'),
        (17, 2.10, 'GGRRRRRRYGGG'),
        (18, 1.24, 'RRGGGYRGGRRR'),
        (19, 2.33, 'RRGRRRRGGGYG'),
        (20, 1.68, 'RRRGRGGGGRRR'),
        (21, 2.25, 'RGGGGGGGRRRR'),
        (22, 2.07, 'GRRRRRRRGGRG'),
        (23, 2.93, 'GYGRRRRRYGGG'),
        (26, 4.82, 'RRRRRRRRRRRR'),
        (27, 1.55, 'YGGGGYRRRRRR'),
        (28, 1.84, 'GGGGRRRRGRGG'),
        (29, 3.20, 'GGGGYRRRRRRR')
)
INSERT INTO fruit_seasonality (
    variety_id,
    market_id,
    source_document_id,
    region_id,
    month_number,
    offer_level,
    historical_average_price,
    price_unit
)
SELECT
    calendar.variety_id,
    1,
    1,
    NULL,
    month_number,
    CASE SUBSTRING(calendar.monthly_pattern FROM month_number FOR 1)
        WHEN 'R' THEN 'HIGH'
        WHEN 'Y' THEN 'REGULAR'
        WHEN 'G' THEN 'LOW_OR_NONE'
    END,
    calendar.historical_average_price,
    'R$/kg'
FROM seasonality_calendar AS calendar
CROSS JOIN generate_series(1, 12) AS month_number;

SELECT setval(
    pg_get_serial_sequence('data_sources', 'id'),
    (SELECT MAX(id) FROM data_sources)
);
SELECT setval(
    pg_get_serial_sequence('geographic_regions', 'id'),
    (SELECT MAX(id) FROM geographic_regions)
);
SELECT setval(
    pg_get_serial_sequence('markets', 'id'),
    (SELECT MAX(id) FROM markets)
);
SELECT setval(
    pg_get_serial_sequence('fruits', 'id'),
    (SELECT MAX(id) FROM fruits)
);
SELECT setval(
    pg_get_serial_sequence('fruit_varieties', 'id'),
    (SELECT MAX(id) FROM fruit_varieties)
);
SELECT setval(
    pg_get_serial_sequence('source_documents', 'id'),
    (SELECT MAX(id) FROM source_documents)
);
