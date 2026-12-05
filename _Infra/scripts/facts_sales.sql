DO $$
BEGIN

    BEGIN

    CREATE SEQUENCE IF NOT EXISTS seq_fact_sales;

    CREATE TABLE IF NOT EXISTS fact_sales
    (
        id INT PRIMARY KEY DEFAULT nextval('public.seq_fact_sales'),
        time_id INT NOT NULL,
        company_id INT NOT NULL,
        storage_id INT NOT NULL,
        transaction_type_id INT NOT NULL,
        product_id INT NOT NULL,
        range_id INT NOT NULL,
        category_id INT NOT NULL,
        personnel_id INT NOT NULL,
        ticket_number NUMERIC(16,0) NOT NULL,
        ticket_date TIMESTAMP NOT NULL,
        quantity NUMERIC(10,3) NOT NULL,
        price NUMERIC(10,3) NOT NULL,
        amount NUMERIC(10,3) NOT NULL,
        date_add TIMESTAMP NOT NULL DEFAULT NOW()

    );

    COMMENT ON TABLE fact_sales IS 'Таблица фактов по продажам';
    COMMENT ON COLUMN fact_sales.company_id IS 'Код организации';
    COMMENT ON COLUMN fact_sales.storage_id IS 'Код склада';
    COMMENT ON COLUMN fact_sales.transaction_type_id IS 'Код типа транзакции';
    COMMENT ON COLUMN fact_sales.product_id IS 'Код товара';
    COMMENT ON COLUMN fact_sales.range_id IS 'Код единицы измерения';
    COMMENT ON COLUMN fact_sales.category_id IS 'Код категории';
    COMMENT ON COLUMN fact_sales.personnel_id IS 'Код сотрудника';
    COMMENT ON COLUMN fact_sales.ticket_number IS 'Номер чека';
    COMMENT ON COLUMN fact_sales.ticket_date IS 'Дата чека';
    COMMENT ON COLUMN fact_sales.quantity IS 'Количество';
    COMMENT ON COLUMN fact_sales.price IS 'Цена';
    COMMENT ON COLUMN fact_sales.amount IS 'Сумма';


    END;


    BEGIN

    ALTER TABLE fact_sales DROP CONSTRAINT IF EXISTS fk_fact_sales_time;
    ALTER TABLE fact_sales DROP CONSTRAINT IF EXISTS fk_fact_sales_company;
    ALTER TABLE fact_sales DROP CONSTRAINT IF EXISTS fk_fact_sales_storage;
    ALTER TABLE fact_sales DROP CONSTRAINT IF EXISTS fk_fact_sales_transaction_type;
    ALTER TABLE fact_sales DROP CONSTRAINT IF EXISTS fk_fact_sales_product;
    ALTER TABLE fact_sales DROP CONSTRAINT IF EXISTS fk_fact_sales_range;
    ALTER TABLE fact_sales DROP CONSTRAINT IF EXISTS fk_fact_sales_category;
    ALTER TABLE fact_sales DROP CONSTRAINT IF EXISTS fk_fact_sales_personnel;


    ALTER TABLE fact_sales
        ADD CONSTRAINT fk_fact_sales_time
        FOREIGN KEY (time_id) REFERENCES dim_time (id);

    ALTER TABLE fact_sales
        ADD CONSTRAINT fk_fact_sales_company
        FOREIGN KEY (company_id) REFERENCES dim_companies (id);

    ALTER TABLE fact_sales
        ADD CONSTRAINT fk_fact_sales_storage
        FOREIGN KEY (storage_id) REFERENCES dim_storages (id);

    ALTER TABLE fact_sales
        ADD CONSTRAINT fk_fact_sales_transaction_type
        FOREIGN KEY (transaction_type_id) REFERENCES dim_transaction_types (id);

    ALTER TABLE fact_sales
        ADD CONSTRAINT fk_fact_sales_product
        FOREIGN KEY (product_id) REFERENCES dim_products (id);

    ALTER TABLE fact_sales
        ADD CONSTRAINT fk_fact_sales_range
        FOREIGN KEY (range_id) REFERENCES dim_ranges (id);

    ALTER TABLE fact_sales
        ADD CONSTRAINT fk_fact_sales_category
        FOREIGN KEY (category_id) REFERENCES dim_categories (id);

    ALTER TABLE fact_sales
        ADD CONSTRAINT fk_fact_sales_personnel
        FOREIGN KEY (personnel_id) REFERENCES dim_personnel (id);


    END;

END $$;
