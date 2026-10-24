-- 教学草案：非仓内迁移。主中心侧建发布：发配置类与两张令牌表，
-- oauth_code 不发布（秒级生命周期，复制追上时它已过期）
CREATE PUBLICATION token_pub FOR TABLE oauth_client, oauth_access_token, oauth_refresh_token;

-- DR 站点侧建订阅（连接串指向主中心，库名 identity_saas）：
-- CREATE SUBSCRIPTION token_sub
--   CONNECTION 'host=dc1-pgPrimary port=5432 dbname=identity_saas ...'
--   PUBLICATION token_pub;
-- DR 站点表只读：认证请求的令牌校验全部在主中心完成，
-- DR 站点只服务报表与灾备核对，不放行登录