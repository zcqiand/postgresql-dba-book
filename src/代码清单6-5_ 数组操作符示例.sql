-- 数组包含：@>
SELECT username FROM techtrade.users WHERE role_names @> ARRAY['admin'];

-- 数组重叠：&&
SELECT username FROM techtrade.users WHERE role_names && ARRAY['vip', 'svip'];

-- 展开数组：unnest()
SELECT user_id, unnest(role_names) AS role FROM techtrade.users WHERE user_id = 1;