-- TYPE YOUR SQL QUERY BELOW

-- PART 1: Create a SQL query that maps out the daily average users before and after the feature change
SELECT 
    DATE(login_timestamp, 'unixepoch') AS login_date,
    COUNT(DISTINCT user_id) AS daily_active_users
FROM login_history
GROUP BY login_date
ORDER BY login_date;

-- PART 2: Create a SQL query that indicates the number of status changes by card
SELECT 
    DATE(timestamp, 'unixepoch') AS change_date,
    cardId,
    COUNT(*) AS status_changes
FROM card_change_history
WHERE oldStatus != newStatus
GROUP BY change_date, cardId
ORDER BY change_date;
