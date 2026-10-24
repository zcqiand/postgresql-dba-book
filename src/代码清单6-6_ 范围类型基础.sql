-- 创建会议室预约表
CREATE TABLE techtrade.room_bookings (
    booking_id BIGINT PRIMARY KEY,
    room_name VARCHAR(100),
    time_slot TSTZRANGE,  -- 带时区的时间区间
    booker_name VARCHAR(100)
);

-- 插入范围值
INSERT INTO techtrade.room_bookings (booking_id, room_name, time_slot, booker_name)
VALUES (
    1,
    'Meeting Room A',
    tstzrange(
        '2026-06-04 14:00:00+08'::TIMESTAMPTZ,
        '2026-06-04 16:00:00+08'::TIMESTAMPTZ
    ),
    'zhangsan'
);

-- 查询：时间段重叠检查（使用 && 操作符）
SELECT booking_id, booker_name
FROM techtrade.room_bookings
WHERE room_name = 'Meeting Room A'
  AND tstzrange && tstzrange('2026-06-04 14:30:00+08', '2026-06-04 15:30:00+08');