-- 找出与 'databse' 拼写相似的单词
SELECT
    word,
    similarity(word, 'databse') AS similarity_score
FROM dictionary
WHERE word % 'databse'
ORDER BY similarity_score DESC;

-- 设置相似度阈值
SELECT member_name, similarity(member_name, '欧阳明月') AS sim
FROM tenant_member
WHERE member_name % '欧阳明月'
  AND similarity(member_name, '欧阳明月') > 0.3
ORDER BY sim DESC;