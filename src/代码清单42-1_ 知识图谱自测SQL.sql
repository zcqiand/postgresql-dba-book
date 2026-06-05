-- 本练习旨在帮助你梳理本书知识点与自身能力对应关系
-- 运行以下SQL，记录你的能力评估结果

-- 1. 列出你已经掌握的知识点
SELECT '已掌握' as status, 
       '基础入门' as category, 
       count(*) as count
FROM (VALUES 
    ('安装配置'), ('SQL基础'), ('用户权限'), ('备份恢复'), 
    ('监控告警'), ('性能优化'), ('高可用'), ('自动化运维')
) as t(skill)
UNION ALL
SELECT '待提升' as status,
       '核心技能' as category,
       count(*) as count
FROM (VALUES 
    ('内核原理'), ('架构设计'), ('容灾规划'), ('团队管理')
) as t(skill);