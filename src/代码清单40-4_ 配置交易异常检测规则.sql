-- 40.3-c: 创建交易异常检测函数
-- 当同一账户 5 秒内出现 ≥3 次失败交易时触发告警
CREATE OR REPLACE FUNCTION fn_detect_failed_trade_pattern()
RETURNS TRIGGER AS $$
DECLARE
    v_count INTEGER;
    v_alert_message TEXT;
BEGIN
    -- 只检测失败交易（status = 'FAILED'）
    IF NEW.status != 'FAILED' THEN
        RETURN NEW;
    END IF;

    -- 统计 5 秒内该账户失败交易数
    SELECT COUNT(*) INTO v_count
    FROM trade_transactions
    WHERE account_id = NEW.account_id
      AND status = 'FAILED'
      AND created_at >= NEW.created_at - INTERVAL '5 seconds';

    IF v_count >= 3 THEN
        -- 写入告警表（由 Prometheus 采集）
        INSERT INTO trade_alerts (
            alert_type, account_id, transaction_id,
            alert_level, created_at, detail
        ) VALUES (
            'FAILED_TRADE_PATTERN', NEW.account_id, NEW.id,
            'HIGH',
            NOW(),
            json_build_object(
                'failed_count', v_count,
                'time_window', '5 seconds',
                'latest_txn_id', NEW.id
            )::TEXT
        );
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 创建触发器
CREATE TRIGGER trg_failed_trade_detection
AFTER INSERT ON trade_transactions
FOR EACH ROW
EXECUTE FUNCTION fn_detect_failed_trade_pattern();