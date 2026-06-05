-- 以 JSON 格式输出，便于程序化分析
EXPLAIN (FORMAT JSON)
SELECT o.order_id, u.username, o.total_amount
FROM orders o
JOIN users u ON o.customer_id = u.user_id
WHERE o.status = 'shipped';

-- 典型输出（简化版）：
-- [
--   {
--     "Plan": {
--       "Node Type": "Hash Join",
--       "Join Type": "Inner",
--       "Startup Cost": 15.30,
--       "Total Cost": 16280.50,
--       "Plan Rows": 3500,
--       "Plans": [
--         {
--           "Node Type": "Seq Scan",
--           "Relation Name": "orders",
--           "Alias": "o",
--           "Filter": "(status = 'shipped'::text)"
--         },
--         {
--           "Node Type": "Seq Scan",
--           "Relation Name": "users",
--           "Alias": "u"
--         }
--       ]
--     }
--   }
-- ]
--
-- JSON 格式优势：可以清晰地看到 Hash Join 节点下有两个子计划