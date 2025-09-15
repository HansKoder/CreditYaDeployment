--liquibase formatted sql

--changeset dev:credit_loan_service_02092025_2102
CREATE TABLE loan_types (
    id BIGSERIAL PRIMARY KEY,
    description VARCHAR(100) NOT NULL,
    interest_rate NUMERIC(5,2) NOT NULL
);

--changeset dev:credit_loan_service_02092025_2103
INSERT INTO loan_types (description, interest_rate) VALUES 
('PERSONAL', 18),
('MORTAGE', 10),
('AUTO', 12);

--changeset dev:credit_loan_service_08092025_2103
CREATE TABLE loan_events (
    event_id UUID PRIMARY KEY DEFAULT gen_random_uuid(), -- la DB genera la PK
    aggregate_id UUID DEFAULT gen_random_uuid(),         -- solo se genera la 1ª vez o si no lo mandas
    aggregate_type VARCHAR(50) NOT NULL,
    event_type VARCHAR(100) NOT NULL,
    payload JSONB NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT now()
);
