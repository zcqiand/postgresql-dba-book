WITH RECURSIVE category_tree AS (
    -- 起始点：顶级分类
    SELECT id, name, parent_id, 1 as level, name::text as path
    FROM categories
    WHERE parent_id IS NULL

    UNION ALL

    -- 递归部分：向下延伸
    SELECT c.id, c.name, c.parent_id, ct.level + 1, ct.path || ' > ' || c.name
    FROM categories c
    JOIN category_tree ct ON ct.id = c.parent_id
)
SELECT id, name, level, path
FROM category_tree
ORDER BY path;