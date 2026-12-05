DO $$
BEGIN

    BEGIN

    CREATE SEQUENCE IF NOT EXISTS seq_fact_personnel;

    CREATE TABLE IF NOT EXISTS fact_personnel
    (
        id INT PRIMARY KEY DEFAULT nextval('public.seq_fact_personnel'),
        time_id INT NOT NULL,
        personnel_id INT NOT NULL,
        job_id INT NOT NULL,
        job_title TEXT,
        start_date TIMESTAMP NOT NULL,
        stop_date TIMESTAMP,
        auto_hours NUMERIC(10,2),
        manual_hours NUMERIC(10,2),
        card_number TEXT NOT NULL
    );

    COMMENT ON TABLE fact_personnel IS 'Таблица фактов по персоналу';
    COMMENT ON COLUMN fact_personnel.personnel_id IS 'Код сотрудника';
    COMMENT ON COLUMN fact_personnel.job_id IS 'Код должности';
    COMMENT ON COLUMN fact_personnel.job_title IS 'Название должности';
    COMMENT ON COLUMN fact_personnel.start_date IS 'Начало смены';
    COMMENT ON COLUMN fact_personnel.stop_date IS 'Окончание смены';
    COMMENT ON COLUMN fact_personnel.auto_hours IS 'Время отработано (авто подсчёт)';
    COMMENT ON COLUMN fact_personnel.manual_hours IS 'Время отработано (ручной подсчёт)';
    COMMENT ON COLUMN fact_personnel.card_number IS 'Номер карты';

    END;


    BEGIN

    ALTER TABLE fact_personnel DROP CONSTRAINT IF EXISTS fk_fact_personnel_time;
    ALTER TABLE fact_personnel DROP CONSTRAINT IF EXISTS fk_fact_personnel_personnel;


    ALTER TABLE fact_personnel
        ADD CONSTRAINT fk_fact_personnel_time
        FOREIGN KEY (time_id) REFERENCES dim_time (id);

    ALTER TABLE fact_personnel
        ADD CONSTRAINT fk_fact_personnel_personnel
        FOREIGN KEY (personnel_id) REFERENCES dim_personnel (id);

    END;

END $$;
