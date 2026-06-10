-- ============================================
-- 模型名称：每日用户活跃统计
-- 作者：你的名字
-- 创建日期：2026-06-09
-- ============================================

WITH user_login AS (
    SELECT 
        user_id,
        login_date,
        device_type
    FROM ods_user_login_log
    WHERE dt = '{{ ds }}'
)

SELECT 
    login_date,
    COUNT(DISTINCT user_id) AS dau,                    -- 日活跃用户
    COUNT(DISTINCT CASE WHEN device_type = 'app' THEN user_id END) AS app_dau,
    COUNT(DISTINCT CASE WHEN device_type = 'web' THEN user_id END) AS web_dau,
    COUNT(DISTINCT CASE WHEN device_type = 'miniapp' THEN user_id END) AS mini_dau
FROM user_login
GROUP BY login_date;
