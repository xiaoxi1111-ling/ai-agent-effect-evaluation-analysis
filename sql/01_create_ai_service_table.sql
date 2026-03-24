CREATE DATABASE IF NOT EXISTS ai_service_project
CHARACTER SET utf8mb4
COLLATE utf8mb4_0900_ai_ci;

USE ai_service_project;

DROP TABLE IF EXISTS ai_service_session;

CREATE TABLE ai_service_session (
    session_id VARCHAR(50),
    user_id VARCHAR(50),
    session_date DATE,
    channel VARCHAR(30),
    user_type VARCHAR(20),
    issue_type VARCHAR(50),
    group_type VARCHAR(30),
    is_resolved INT,
    is_transferred_to_human INT,
    first_response_seconds INT,
    resolution_minutes INT,
    satisfaction_score DECIMAL(3,1),
    is_followup_contact INT,
    order_related INT,
    refund_related INT,
    coupon_cost DECIMAL(10,2),
    retained_7d INT,
    pay_amount_7d DECIMAL(10,2)
);