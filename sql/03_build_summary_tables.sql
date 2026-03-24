USE ai_service_project;

DROP TABLE IF EXISTS ai_service_summary_by_group;

CREATE TABLE ai_service_summary_by_group AS
SELECT
    group_type,
    COUNT(*) AS session_cnt,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM ai_service_session), 2) AS session_share_pct,
    ROUND(AVG(first_response_seconds), 2) AS avg_first_response_seconds,
    ROUND(AVG(resolution_minutes), 2) AS avg_resolution_minutes,
    ROUND(AVG(is_resolved) * 100, 2) AS resolve_rate_pct,
    ROUND(AVG(is_transferred_to_human) * 100, 2) AS transfer_rate_pct,
    ROUND(AVG(satisfaction_score), 2) AS avg_satisfaction_score,
    ROUND(AVG(is_followup_contact) * 100, 2) AS followup_rate_pct,
    ROUND(AVG(retained_7d) * 100, 2) AS retained_7d_rate_pct,
    ROUND(AVG(pay_amount_7d), 2) AS avg_pay_amount_7d,
    ROUND(AVG(coupon_cost), 2) AS avg_coupon_cost
FROM ai_service_session
GROUP BY group_type;

DROP TABLE IF EXISTS ai_service_summary_by_issue_group;

CREATE TABLE ai_service_summary_by_issue_group AS
SELECT
    issue_type,
    group_type,
    COUNT(*) AS session_cnt,
    ROUND(AVG(first_response_seconds), 2) AS avg_first_response_seconds,
    ROUND(AVG(resolution_minutes), 2) AS avg_resolution_minutes,
    ROUND(AVG(is_resolved) * 100, 2) AS resolve_rate_pct,
    ROUND(AVG(is_transferred_to_human) * 100, 2) AS transfer_rate_pct,
    ROUND(AVG(satisfaction_score), 2) AS avg_satisfaction_score,
    ROUND(AVG(is_followup_contact) * 100, 2) AS followup_rate_pct,
    ROUND(AVG(retained_7d) * 100, 2) AS retained_7d_rate_pct,
    ROUND(AVG(pay_amount_7d), 2) AS avg_pay_amount_7d
FROM ai_service_session
GROUP BY issue_type, group_type;

DROP TABLE IF EXISTS ai_issue_diagnosis;

CREATE TABLE ai_issue_diagnosis AS
SELECT
    issue_type,
    MAX(CASE WHEN group_type = 'AI' THEN session_cnt END) AS ai_session_cnt,
    MAX(CASE WHEN group_type = 'Human' THEN session_cnt END) AS human_session_cnt,
    MAX(CASE WHEN group_type = 'AI_to_Human' THEN session_cnt END) AS ai_to_human_session_cnt,

    MAX(CASE WHEN group_type = 'AI' THEN resolve_rate_pct END) AS ai_resolve_rate_pct,
    MAX(CASE WHEN group_type = 'Human' THEN resolve_rate_pct END) AS human_resolve_rate_pct,
    MAX(CASE WHEN group_type = 'AI_to_Human' THEN resolve_rate_pct END) AS ai_to_human_resolve_rate_pct,

    MAX(CASE WHEN group_type = 'AI' THEN avg_satisfaction_score END) AS ai_avg_satisfaction_score,
    MAX(CASE WHEN group_type = 'Human' THEN avg_satisfaction_score END) AS human_avg_satisfaction_score,
    MAX(CASE WHEN group_type = 'AI_to_Human' THEN avg_satisfaction_score END) AS ai_to_human_avg_satisfaction_score,

    MAX(CASE WHEN group_type = 'AI' THEN transfer_rate_pct END) AS ai_transfer_rate_pct,
    MAX(CASE WHEN group_type = 'AI' THEN avg_first_response_seconds END) AS ai_avg_first_response_seconds,
    MAX(CASE WHEN group_type = 'Human' THEN avg_first_response_seconds END) AS human_avg_first_response_seconds,
    MAX(CASE WHEN group_type = 'AI_to_Human' THEN avg_first_response_seconds END) AS ai_to_human_avg_first_response_seconds,

    MAX(CASE WHEN group_type = 'AI' THEN retained_7d_rate_pct END) AS ai_retained_7d_rate_pct,
    MAX(CASE WHEN group_type = 'Human' THEN retained_7d_rate_pct END) AS human_retained_7d_rate_pct,
    MAX(CASE WHEN group_type = 'AI_to_Human' THEN retained_7d_rate_pct END) AS ai_to_human_retained_7d_rate_pct

FROM ai_service_summary_by_issue_group
GROUP BY issue_type;

DROP TABLE IF EXISTS ai_service_dashboard_overview;

CREATE TABLE ai_service_dashboard_overview AS
SELECT
    COUNT(*) AS total_sessions,
    ROUND(AVG(first_response_seconds), 2) AS avg_first_response_seconds,
    ROUND(AVG(resolution_minutes), 2) AS avg_resolution_minutes,
    ROUND(AVG(is_resolved) * 100, 2) AS overall_resolve_rate_pct,
    ROUND(AVG(is_transferred_to_human) * 100, 2) AS overall_transfer_rate_pct,
    ROUND(AVG(satisfaction_score), 2) AS overall_satisfaction_score,
    ROUND(AVG(is_followup_contact) * 100, 2) AS overall_followup_rate_pct,
    ROUND(AVG(retained_7d) * 100, 2) AS overall_retained_7d_rate_pct,
    ROUND(AVG(pay_amount_7d), 2) AS overall_avg_pay_amount_7d,
    ROUND(SUM(coupon_cost), 2) AS total_coupon_cost
FROM ai_service_session;