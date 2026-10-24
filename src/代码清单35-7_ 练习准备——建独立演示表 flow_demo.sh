$ psql -d lab_mgmt
-- 练习专用示意表（草案）：独立于业务表，不要动 sample_receipts / test_records 等已有业务表
lab_mgmt=# CREATE TABLE flow_demo (
lab_mgmt(#   id          varchar(64) PRIMARY KEY,
lab_mgmt(#   flow_status text        NOT NULL,
lab_mgmt(#   updated_at  timestamptz NOT NULL DEFAULT now(),
lab_mgmt(#   result      text
lab_mgmt(# );
CREATE TABLE
-- flow_status 取值沿用小写 wire 值，与业务表口径一致
lab_mgmt=# INSERT INTO flow_demo (id, flow_status, result) VALUES
lab_mgmt-#   ('R-ex-01', 'receiving',  NULL),
lab_mgmt-#   ('R-ex-02', 'data_entry', 'qual-12'),
lab_mgmt-#   ('R-ex-03', 'review',     'qual-07');
INSERT 0 3