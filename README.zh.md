# 量子通信与网络

[English](README.md) · [规划与台账](https://github.com/quantum-atlas-ai/QatlibQuantumCommunication/issues) · [Apache-2.0](LICENSE) · [NOTICE](NOTICE)

本仓按 [分组清册](workflow/scope.json) 核对 818 篇[候选论文](workflow/candidates.csv)。当前准入 0 篇，登记 0 篇，Lean 根尚无领域声明。第 104 批用于总验收。

新增形式化只面向原始研究论文。综述、调查文章、教程、讲义和教科书用于查找原始出处，保留引用和历史记录，不作为新的形式化目标。

| 组号 | 范围 | 候选数 | 批次 |
|---|---|---:|---:|
| B11 | 量子传态与远程态制备 | 103 | 1–13 |
| B16 | 单次量子信息与源编码 | 94 | 14–25 |
| B12 | 量子中继、纠缠交换与网络路由 | 103 | 26–38 |
| B18 | 设备无关密钥分发与可认证随机性 | 104 | 39–51 |
| B14 | 无辅助量子信道编码与容量 | 103 | 52–64 |
| B15 | 纠缠辅助通信与超密集编码 | 104 | 65–77 |
| B17 | 可信设备或测量设备无关的量子密钥分发 | 103 | 78–90 |
| B20 | 量子秘密共享与访问结构 | 104 | 91–103 |

## 论文核读

在仓库根目录用 Python 3.11 或更高版本检查清册。批号保留组内原序，单批最多八篇。下载只接受已经核定版次和摘要的原件。当前[准入清单](workflow/admitted.json)为空，下载命令不会访问网络或保存文件。

```sh
python3 -B scripts/fetch_papers.py --check
python3 -B scripts/fetch_papers.py --list --batch 1
python3 -m venv .paper-tools
. .paper-tools/bin/activate
python -m pip install 'qatlas-cli==0.34.0'
python -B scripts/fetch_papers.py --download .papers --batch 1
```

## 独立构建

使用 Lean 4.35.0。唯一直接依赖是 [Qatlib v2026.12.10](https://github.com/quantum-atlas-ai/qatlib/releases/tag/v2026.12.10)。上游 Metadata v2026.12.10 及模板版本见[基线](workflow/baseline.json)。其他领域仓无需安装。

```sh
python3 -B scripts/check.py lint
python3 -B scripts/check_work_identities.py
python3 -B scripts/export_metadata.py
```

自动检查核对清册、依赖锁和源码绑定。空根没有导入 Qatlib 模块，无需下载其编译缓存。可在[工作流](.github/workflows/verify.yml)手动选择 Lean 检查，验证空根与导入。首次收录前必须启用固定版原件取件、全库构建、lint、普通消费者、公理闭包及真实编译声明导出和逐篇复审。
