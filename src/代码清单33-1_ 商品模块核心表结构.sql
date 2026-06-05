-- 商品分类表（支持多级分类）
CREATE TABLE category (
    id SERIAL PRIMARY KEY,
    parent_id INTEGER REFERENCES category(id),  -- 上级分类，支持多级
    name VARCHAR(100) NOT NULL,
    level SMALLINT NOT NULL DEFAULT 1,         -- 层级深度
    path ltree,                                 -- 分类路径，用于快速查询子类
    sort_order INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- SPU 表（商品公共信息）
CREATE TABLE spu (
    id SERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES category(id),
    brand VARCHAR(50),
    name VARCHAR(200) NOT NULL,
    description TEXT,
    main_image_url VARCHAR(500),
    status SMALLINT DEFAULT 1,                   -- 1:上架 2:下架 3:软删除
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- SKU 表（具体可售商品）
CREATE TABLE sku (
    id SERIAL PRIMARY KEY,
    spu_id INTEGER REFERENCES spu(id) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,            -- 商品编码
    price DECIMAL(10, 2) NOT NULL,               -- 售价
    cost DECIMAL(10, 2),                         -- 成本价
    stock INTEGER NOT NULL DEFAULT 0,             -- 库存数量
    reserved_stock INTEGER NOT NULL DEFAULT 0,   -- 预留库存（订单锁定）
    attributes JSONB NOT NULL DEFAULT '{}',     -- 规格属性：{"颜色":"蓝色","容量":"256GB"}
    status SMALLINT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 商品评价表
CREATE TABLE review (
    id SERIAL PRIMARY KEY,
    sku_id INTEGER REFERENCES sku(id) NOT NULL,
    user_id INTEGER REFERENCES users(id) NOT NULL,
    rating SMALLINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    content TEXT,
    images JSONB DEFAULT '[]',                  -- 评价图片列表
    is_anonymous BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);