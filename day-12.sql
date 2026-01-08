-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH msg_dtl AS (
    SELECT 
        DATE(np.sent_at) AS chat_day,
        n.user_id,n.user_name,
        COUNT(*) AS msg_cont
    FROM npn_messages np
    JOIN npn_users n 
        ON np.sender_id = n.user_id
    GROUP BY DATE(np.sent_at), n.user_id, n.user_name
),
ranked_users AS (
    SELECT
        chat_day,user_id,user_name,msg_cont,
        RANK() OVER (PARTITION BY chat_day ORDER BY msg_cont DESC
        ) AS daily_rank
    FROM msg_dtl
)
SELECT
    chat_day,user_name,msg_cont
FROM ranked_users
WHERE daily_rank = 1
ORDER BY chat_day, user_name
