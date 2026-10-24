# 教学草案：非仓内脚本。授权码消费后即删，但「签发后从未交换」的过期码会沉积；
# 已撤销且过期的刷新令牌同理。清理既控表体积，也缩短复制中断后的追赶时间
$ crontab -e
# 每 5 分钟清理过期授权码（与 TTL 同频）：
# */5 * * * * psql -d identity_saas -c "DELETE FROM oauth_code WHERE expires_at < now();"
# 每小时清理已撤销且过期的刷新令牌：
# 0 * * * * psql -d identity_saas -c "DELETE FROM oauth_refresh_token WHERE revoked = true AND expires_at < now();"
$ psql -d identity_saas -c "SELECT (SELECT count(*) FROM oauth_code) AS codes, (SELECT count(*) FROM oauth_refresh_token WHERE revoked) AS revoked_rt;"
-- 期望：两个计数稳态不随时间单调增长（示意）