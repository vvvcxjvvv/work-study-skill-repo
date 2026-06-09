# 论文类型识别参考

## 四类论文的特征与判断依据

### 1. 理论类
**核心特征**：以定理、证明、数学推导为主要贡献
**常见关键词**：theorem, proof, bound, convergence, regret, optimality, guarantee
**典型章节结构**：Problem Formulation → Assumptions → Main Results (Theorem) → Proof Sketch → Discussion
**判断依据**：
- 核心贡献是"证明了什么"，而非"设计了什么"
- 实验部分通常较短，仅用于验证理论结果
- 方法部分以数学推导为主，算法伪代码为辅
**典型会议/期刊**：COLT, ALT, IEEE TIT, JMLR (theory track)

### 2. 实验类
**核心特征**：以提出新方法/模型并在标准 benchmark 上验证为主要贡献
**常见关键词**：SOTA, benchmark, outperform, propose, architecture, framework
**典型章节结构**：Introduction → Related Work → Method → Experiments → Conclusion
**判断依据**：
- 核心贡献是"提出了新方法 X"
- 实验部分是论文主体，通常占 1/3 以上篇幅
- 有明确的对比 baseline 和消融实验
**典型会议/期刊**：NeurIPS, ICML, ICLR, CVPR, ACL, AAAI

### 3. 系统类
**核心特征**：以工程实现、系统设计、性能优化为主要贡献
**常见关键词**：throughput, latency, scalability, deployment, distributed, GPU memory
**典型章节结构**：Introduction → System Design/Architecture → Implementation → Evaluation → Related Work
**判断依据**：
- 核心贡献是"构建了系统/框架 Y"
- 实验以性能指标为主（吞吐、延迟、资源消耗），而非精度
- 关注工程挑战（并行化、内存管理、通信优化）
**典型会议/期刊**：OSDI, SOSP, NSDI, MLSys, EuroSys

### 4. 综述类
**核心特征**：以文献整理、分类框架、趋势分析为主要贡献
**常见关键词**：survey, review, taxonomy, categorization, landscape, comprehensive
**典型章节结构**：Introduction → Taxonomy → Detailed Review by Category → Discussion/Challenges → Future Directions
**判断依据**：
- 核心贡献是"梳理了领域，提出了分类框架"
- 引用量通常很大（>100 篇）
- 不提出新方法，而是对已有方法进行归类对比
**典型期刊**：ACM Computing Surveys, IEEE TPAMI, arXiv

## 边界情况处理

- 如果论文既有理论分析又有实验验证 → 看主要贡献在哪个维度，按主要贡献归类
- 如果论文是"position paper"或"vision paper" → 按实验类处理，重点评估论证逻辑而非实验
- 如果无法确定类型 → 默认按实验类处理
