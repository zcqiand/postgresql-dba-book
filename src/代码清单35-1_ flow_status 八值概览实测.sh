-- 连接演示库（库名沿用第 33 章约定）
$ psql -d lab_mgmt
-- flow_status 八个枚举值：大写是 Java 枚举常量名，库中经 FlowStatusConverter
-- 以小写 wire 值 text 存取（第 33 章已确立，本章不展开 converter 细节）：
--   RECEIVING(receiving) → TASK_ASSIGNMENT(task_assignment) → DATA_ENTRY(data_entry)
--   → REVIEW(review) → APPROVAL(approval) → ISSUANCE(issuance) → ARCHIVED(archived)
--   → COMPLETED(completed)
-- 口径：前 7 个值各对应一个 act 阶段（POST /<stage>/act 共 7 个端点）；
-- COMPLETED 是终态枚举，不参与 act 阶段轮转；仓内暂无写入路径
-- （SUBMIT_NEXT 不含 ARCHIVED→COMPLETED），实际数据里见不到它。
lab_mgmt=# SELECT flow_status, count(*) FROM sample_receipts GROUP BY 1 ORDER BY 1;
 flow_status     | count
-----------------+-------
 approval        |     3
 archived        |    12
 data_entry      |     5
 issuance        |     2
 receiving       |     4
 review          |     6
 task_assignment |     3
(7 rows)