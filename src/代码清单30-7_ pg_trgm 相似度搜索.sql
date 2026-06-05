-- 找出与 'databse' 拼写相似的单词
SELECT
    word,
    similarity(word, 'databse') AS similarity_score
FROM dictionary
WHERE word % 'databse'
ORDER BY similarity_score DESC;

-- 设置相似度阈值
SELECT name, similarity(name, '智能手机') AS sim
FROM products
WHERE name % '智能手机'
  AND similarity(name, '智能手机') > 0.3
ORDER BY sim DESC;