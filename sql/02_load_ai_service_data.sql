USE ai_service_project;

LOAD DATA LOCAL INFILE 'D:/ai_project/ai_service_session.csv'
INTO TABLE ai_service_session
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(
    session_id,
    user_id,
    session_date,
    channel,
    user_type,
    issue_type,
    group_type,
    is_resolved,
    is_transferred_to_human,
    first_response_seconds,
    resolution_minutes,
    satisfaction_score,
    is_followup_contact,
    order_related,
    refund_related,
    coupon_cost,
    retained_7d,
    pay_amount_7d
);

SELECT COUNT(*) AS total_rows
FROM ai_service_session;

SELECT *
FROM ai_service_session
LIMIT 10;