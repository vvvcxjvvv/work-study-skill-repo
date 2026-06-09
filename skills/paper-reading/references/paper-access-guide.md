# 论文获取参考

## 常用论文获取方式

### arXiv API
```
# 通过 arXiv ID 获取元数据和摘要
https://export.arxiv.org/api/query?id_list=2301.xxxxx

# 搜索论文
https://export.arxiv.org/api/query?search_query=ti:title+AND+au:author&max_results=5

# PDF 链接格式
https://arxiv.org/pdf/2301.xxxxx.pdf
```

### Semantic Scholar API
```
# 通过 arXiv ID 查找
https://api.semanticscholar.org/graph/v1/paper/ArXiv:2301.xxxxx

# 通过标题搜索
https://api.semanticscholar.org/graph/v1/paper/search?query=title

# 获取引用和参考文献
https://api.semanticscholar.org/graph/v1/paper/ArXiv:2301.xxxxx?fields=citations,references
```

### 用户直接提供
- 粘贴论文全文或关键章节
- 提供 PDF 文件路径
- 提供已发布的会议/期刊页面链接

## 获取策略

1. 优先使用 arXiv API（无需 API key，响应快）
2. 如需引用关系、影响力等补充信息，使用 Semantic Scholar API
3. 如果 API 不可用或论文不在 arXiv 上，请求用户直接提供内容
4. 对于 PDF 文件，尝试提取文本内容
