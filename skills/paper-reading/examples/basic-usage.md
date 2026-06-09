# paper-reading 基础用法示例

## 场景：通过 arXiv ID 读取论文

### 用户输入

```
帮我读一下这篇论文 arxiv.org/abs/2301.xxxxx
```

### 期望输出

```markdown
## 论文概览
- 论文类型: 实验类
- 标题: ...
- 作者: ...
- 年份: 2023
- 出处: NeurIPS 2023
- 一句总判断: 值得跟进，方法简洁有效且代码已开源

## 核心阅读问题集

### 通用问题
1. 这篇论文是关于什么的？
   - 用视觉-语言联合建模解决开放词汇检测

2. 它解决了什么问题？问题的价值和难度如何？
   - 传统检测器类别封闭，无法泛化到训练集外类别
   - 问题价值高：开放词汇是检测领域的核心趋势

3. 相关工作有哪些？与本文的差异在哪里？
   - GLIP / Grounding DINO 等基于 grounding 的方法
   - 本文差异：提出新的特征对齐方式，不需要额外 grounding 数据

4. 论文提出方案的关键点是什么？
   - 核心 insight：将预训练 VLM 的视觉-语言对齐表征直接迁移到检测 head

5. 这篇论文的贡献到底是什么？
   - 提出 X-Align 特征对齐模块
   - 在 LVIS / COCO 开放词汇 setting 上达到 SOTA
   - 不需要 grounding 标注数据，训练成本更低

### 实验类自适应问题
6. 实验是怎么设计的？
   - 主实验：LVIS / COCO 开放词汇 benchmark
   - 消融：对齐模块设计选择、预训练模型规模影响
   - 定性分析：可视化检测结果

7. 用了什么数据集和评价指标？代码是否开源？
   - 数据集: LVIS, COCO
   - 评价指标: AP, AP50, AP75
   - 代码开源: https://github.com/xxx

8. 实验结果是否充分支持论文的核心主张？
   - 主表结果支持"优于现有方法"的主张
   - 消融实验支持"特征对齐是关键"的主张
   - 但缺少跨域泛化实验（如从自然图像到医学图像）

## 批判性点评
- 问题定义: 清晰。开放词汇检测是公认重要问题，问题边界明确
- 关键假设: 依赖预训练 VLM 表征可迁移，该假设有初步验证但不够充分。消融显示模型规模敏感，说明表征质量高度依赖预训练
- 实验设计: baseline 覆盖较全（GLIP、Grounding DINO、OWL-ViT），但未包含 2024 年最新方法。消融实验维度合理，但缺少统计显著性检验
- 证据充分性: 对主结论基本支持。对"泛化性"的声称缺少跨域证据。"训练成本低"的声称缺少与 baseline 的定量对比

## 下一步动作
- 是否值得跟进: 是
- 可改进方向: 补做跨域泛化实验；探索更轻量的对齐方式
- 可迁移场景: 零样本工业缺陷检测、医学图像异常检测
```

### 关键行为验证

- [x] Stage 1: 通过 arXiv API 获取论文
- [x] Stage 2: 识别论文类型为实验类
- [x] Stage 3: 回答通用问题 + 实验类自适应问题
- [x] 四维 checklist 每项有具体发现
- [x] 区分了作者主张、实验证据、Agent 判断

## 场景：读理论类论文

### 用户输入

```
帮我读这篇关于 RL 收敛性证明的论文
```

### 期望输出（部分）

```markdown
## 论文概览
- 论文类型: 理论类
...

### 理论类自适应问题
6. 核心定理/结论是什么？
   - 定理 1: 在满足 L-smooth 和 μ-strongly convex 条件下，算法以 O(1/T) 速率收敛
   - 依赖前提: L-smooth, μ-strongly convex, unbiased gradient oracle

7. 证明是否完整？
   - 证明链条完整，关键步骤在 Appendix B.2
   - 边界条件讨论: 当 μ→0 时退化到 O(1/√T)，与已有下界一致
   - 未见明显 gap

8. 理论结果的实际意义？
   - 给出了步长的理论最优选择
   - 在 toy example 上验证了收敛速率，但缺少大规模实验
```

## 场景：多篇论文对比

### 用户输入

```
帮我对比这三篇 LLM 推理加速论文：SpecInfer、Medusa、Lookahead Decoding
```

### 期望输出

逐篇精读后追加：

```markdown
## 多篇对比
- 对比维度: 方法路径 / 实验设定 / 核心贡献
- SpecInfer vs Medusa vs Lookahead Decoding:
  - 相同点: 都基于投机采样框架；都在 MT-Bench 上评测
  - 差异点:
    - SpecInfer: 用小模型并行验证，依赖集成多个 draft model
    - Medusa: 在 LLM 上增加多个预测 head，无需额外 draft model
    - Lookahead Decoding: 用 Jacobi 迭代生成多个候选，无需训练额外模块
  - 各自优势:
    - SpecInfer: 加速比最高（2.8x），但需要维护多个 draft model
    - Medusa: 部署简单，只需 finetune head
    - Lookahead Decoding: 即插即用，不需要额外训练
  - 各自局限:
    - SpecInfer: draft model 质量是关键瓶颈
    - Medusa: 需要 finetune，对模型改动较大
    - Lookahead Decoding: 加速比相对较低（1.5x）
- 综合判断: 方向整体活跃，投机采样是主流范式。工程落地倾向于 Lookahead Decoding（无训练成本），追求极致加速选 SpecInfer。空白点：长文本生成的投机采样方法
```
