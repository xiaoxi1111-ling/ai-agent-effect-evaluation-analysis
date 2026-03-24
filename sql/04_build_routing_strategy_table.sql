USE ai_service_project;

DROP TABLE IF EXISTS ai_routing_strategy;

CREATE TABLE ai_routing_strategy AS
SELECT 'Order Inquiry' AS issue_type, 'AI优先独立处理' AS routing_strategy, '高频、标准化、AI解决率和满意度表现较好' AS strategy_reason
UNION ALL
SELECT 'Coupon', 'AI优先独立处理', '规则清晰、知识库覆盖度高、响应效率优势明显'
UNION ALL
SELECT 'Logistics', 'AI优先独立处理', '查询型问题占比高，AI适合优先承接'
UNION ALL
SELECT 'Product Inquiry', 'AI承接基础问答，复杂问题转人工', '基础商品咨询适合AI，复杂咨询仍需人工判断'
UNION ALL
SELECT 'Payment', '早识别、早转人工', '问题复杂且敏感，AI解决率和满意度相对较低'
UNION ALL
SELECT 'Refund', '早识别、早转人工', '情绪强、规则复杂，AI与转接链路体验均偏弱';

SELECT *
FROM ai_routing_strategy;