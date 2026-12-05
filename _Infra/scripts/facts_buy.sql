DO $$
BEGIN

    BEGIN

    CREATE SEQUENCE IF NOT EXISTS seq_fact_buy;

    CREATE TABLE IF NOT EXISTS fact_buy
    (
        id INT PRIMARY KEY DEFAULT nextval('public.seq_fact_buy'),
        product_id INT NOT NULL,
        range_id INT NOT NULL,
        category_id INT NOT NULL,
        vendor_id INT NOT NULL,
        quantity NUMERIC(10,3) NOT NULL,
        amount NUMERIC(10,3) NOT NULL,  
        date_add TIMESTAMP NOT NULL DEFAULT NOW(),
        time_id INT NOT NULL
    );

    COMMENT ON TABLE fact_buy IS 'Таблица фактов учета закупок';
    COMMENT ON COLUMN fact_buy.product_id IS 'Код номенклатуры';
    COMMENT ON COLUMN fact_buy.range_id IS 'Код единицы измерения';
    COMMENT ON COLUMN fact_buy.category_id IS 'Код группы номенклатуры';
    COMMENT ON COLUMN fact_buy.vendor_id IS 'Код поставщика';
    COMMENT ON COLUMN fact_buy.quantity IS 'Количество';
    COMMENT ON COLUMN fact_buy.amount IS 'Сумма';
    COMMENT ON COLUMN fact_buy.date_add IS 'Дата вставки';
    COMMENT ON COLUMN fact_buy.time_id IS 'Код временного отрезка';

    END;


    BEGIN

    ALTER TABLE fact_buy DROP CONSTRAINT IF EXISTS fk_fact_buy_product;
    ALTER TABLE fact_buy DROP CONSTRAINT IF EXISTS fk_fact_buy_range;
    ALTER TABLE fact_buy DROP CONSTRAINT IF EXISTS fk_fact_buy_category;
    ALTER TABLE fact_buy DROP CONSTRAINT IF EXISTS fk_fact_buy_vendor;
    ALTER TABLE fact_buy DROP CONSTRAINT IF EXISTS fk_fact_buy_time;

    ALTER TABLE fact_buy
        ADD CONSTRAINT fk_fact_buy_product
        FOREIGN KEY (product_id) REFERENCES dim_products (id);

    ALTER TABLE fact_buy
        ADD CONSTRAINT fk_fact_buy_range
        FOREIGN KEY (range_id) REFERENCES dim_ranges (id);

    ALTER TABLE fact_buy
        ADD CONSTRAINT fk_fact_buy_category
        FOREIGN KEY (category_id) REFERENCES dim_categories (id);

    ALTER TABLE fact_buy
        ADD CONSTRAINT fk_fact_buy_vendor
        FOREIGN KEY (vendor_id) REFERENCES dim_vendors (id);

    ALTER TABLE fact_buy
        ADD CONSTRAINT fk_fact_buy_time
        FOREIGN KEY (time_id) REFERENCES dim_time (id);

    END;

END $$;

