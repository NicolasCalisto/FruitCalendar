CREATE TABLE data_sources (
    id SERIAL PRIMARY KEY,
    code VARCHAR(30) NOT NULL UNIQUE,
    name VARCHAR(120) NOT NULL,
    website_url TEXT NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE geographic_regions (
    id SERIAL PRIMARY KEY,
    name VARCHAR(80) NOT NULL UNIQUE,
    state_code CHAR(2) NOT NULL,
    region_type VARCHAR(30) NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT chk_geographic_region_state
        CHECK (state_code = 'PE')
);

CREATE TABLE markets (
    id SERIAL PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    municipality VARCHAR(120) NOT NULL,
    state_code CHAR(2) NOT NULL,
    source_id INT NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT fk_market_source
        FOREIGN KEY (source_id)
            REFERENCES data_sources(id),
    CONSTRAINT chk_market_location
        CHECK (municipality = 'Recife' AND state_code = 'PE'),
    CONSTRAINT uq_market_source
        UNIQUE (name, municipality, source_id)
);

CREATE TABLE fruits (
    id SERIAL PRIMARY KEY,
    name VARCHAR(80) NOT NULL UNIQUE,
    description TEXT,
    nutrition_facts TEXT,
    image_url TEXT
);

CREATE TABLE fruit_varieties (
    id SERIAL PRIMARY KEY,
    fruit_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    origin_type VARCHAR(20) NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT fk_variety_fruit
        FOREIGN KEY (fruit_id)
            REFERENCES fruits(id),
    CONSTRAINT chk_variety_origin
        CHECK (origin_type IN ('NACIONAL', 'IMPORTADA')),
    CONSTRAINT uq_fruit_variety
        UNIQUE (fruit_id, name)
);

CREATE TABLE fruit_aliases (
    id SERIAL PRIMARY KEY,
    variety_id INT NOT NULL,
    alias VARCHAR(120) NOT NULL,
    normalized_alias VARCHAR(120) NOT NULL UNIQUE,
    CONSTRAINT fk_alias_variety
        FOREIGN KEY (variety_id)
            REFERENCES fruit_varieties(id)
);

CREATE TABLE source_documents (
    id SERIAL PRIMARY KEY,
    source_id INT NOT NULL,
    title VARCHAR(180) NOT NULL,
    document_url TEXT NOT NULL,
    valid_from DATE,
    valid_until DATE,
    retrieved_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_source_document
        FOREIGN KEY (source_id)
            REFERENCES data_sources(id),
    CONSTRAINT chk_source_document_period
        CHECK (valid_until IS NULL OR valid_from IS NULL OR valid_until >= valid_from)
);

CREATE TABLE fruit_seasonality (
    id BIGSERIAL PRIMARY KEY,
    variety_id INT NOT NULL,
    market_id INT NOT NULL,
    source_document_id INT NOT NULL,
    region_id INT,
    month_number SMALLINT NOT NULL,
    offer_level VARCHAR(20) NOT NULL,
    historical_average_price NUMERIC(12, 2),
    price_unit VARCHAR(30),
    CONSTRAINT fk_seasonality_variety
        FOREIGN KEY (variety_id)
            REFERENCES fruit_varieties(id),
    CONSTRAINT fk_seasonality_market
        FOREIGN KEY (market_id)
            REFERENCES markets(id),
    CONSTRAINT fk_seasonality_source_document
        FOREIGN KEY (source_document_id)
            REFERENCES source_documents(id),
    CONSTRAINT fk_seasonality_region
        FOREIGN KEY (region_id)
            REFERENCES geographic_regions(id),
    CONSTRAINT chk_seasonality_month
        CHECK (month_number BETWEEN 1 AND 12),
    CONSTRAINT chk_seasonality_offer
        CHECK (offer_level IN ('HIGH', 'REGULAR', 'LOW_OR_NONE'))
);

CREATE TABLE market_quotes (
    id BIGSERIAL PRIMARY KEY,
    variety_id INT NOT NULL,
    market_id INT NOT NULL,
    quote_date DATE NOT NULL,
    origin_location VARCHAR(120),
    package_unit VARCHAR(40) NOT NULL,
    product_type VARCHAR(80),
    minimum_price NUMERIC(12, 2),
    common_price NUMERIC(12, 2) NOT NULL,
    maximum_price NUMERIC(12, 2),
    market_status VARCHAR(40),
    retrieved_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_quote_variety
        FOREIGN KEY (variety_id)
            REFERENCES fruit_varieties(id),
    CONSTRAINT fk_quote_market
        FOREIGN KEY (market_id)
            REFERENCES markets(id),
    CONSTRAINT chk_quote_price_range
        CHECK (
            (minimum_price IS NULL OR minimum_price <= common_price)
            AND (maximum_price IS NULL OR common_price <= maximum_price)
        )
);

CREATE INDEX idx_fruit_varieties_fruit
    ON fruit_varieties(fruit_id);

CREATE INDEX idx_fruit_seasonality_calendar
    ON fruit_seasonality(market_id, month_number, offer_level);

CREATE INDEX idx_fruit_seasonality_region
    ON fruit_seasonality(region_id, month_number);

CREATE UNIQUE INDEX uq_fruit_seasonality_market
    ON fruit_seasonality(
        variety_id,
        market_id,
        source_document_id,
        COALESCE(region_id, 0),
        month_number
    );

CREATE INDEX idx_market_quotes_latest
    ON market_quotes(market_id, variety_id, quote_date DESC);

CREATE UNIQUE INDEX uq_market_quote
    ON market_quotes(
        variety_id,
        market_id,
        quote_date,
        COALESCE(origin_location, ''),
        package_unit,
        COALESCE(product_type, '')
    );
