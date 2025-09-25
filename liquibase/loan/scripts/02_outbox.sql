--liquibase formatted sql

--changeset dev:credit_loan_service_17092025_1900
create table OUTBOX_EVENTS (
    outbox_id uuid DEFAULT gen_random_uuid() NOT NULL,
    aggregate_id VARCHAR(200),
    aggregate_name VARCHAR(100),
    event_type VARCHAR(100),
    outbox_status VARCHAR(20) NOT NULL CHECK (outbox_status IN ('STARTED', 'COMPLETED', 'FAILED')),
    payload JSONB NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT now()
);