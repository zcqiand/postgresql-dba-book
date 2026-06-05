-- 创建权限角色（不可登录，只用于分组）
CREATE ROLE read_only_perms;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_perms;

CREATE ROLE write_perms;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO write_perms;

-- 创建具体业务角色，继承权限组合
CREATE ROLE junior_developer WITH NOLOGIN;
GRANT read_only_perms TO junior_developer;

CREATE ROLE senior_developer WITH NOLOGIN;
GRANT read_only_perms TO senior_developer;
GRANT write_perms TO senior_developer;