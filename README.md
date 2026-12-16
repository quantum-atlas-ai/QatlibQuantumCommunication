# Quantum communication and networks

[简体中文](README.zh.md) · [Planning and receipts](https://github.com/quantum-atlas-ai/QatlibQuantumCommunication/issues) · [Apache-2.0](LICENSE) · [NOTICE](NOTICE)

Teleportation, coding, quantum networks, key distribution and secret sharing. The [scope](workflow/scope.json) assigns 818 [candidate papers](workflow/candidates.csv) to this repository. None have been admitted or registered. The Lean root has no domain declarations. Batch 104 is the final audit.

We formalize original research papers. Reviews, surveys, tutorials, lecture notes and textbooks help locate primary sources. They remain available for citation and do not count as new formalization targets.

| Group | Topic | Candidates | Batches |
|---|---|---:|---:|
| B11 | Teleportation and remote state preparation | 103 | 1–13 |
| B16 | One-shot information and source coding | 94 | 14–25 |
| B12 | Repeaters, entanglement swapping and routing | 103 | 26–38 |
| B18 | Device-independent key distribution and certified randomness | 104 | 39–51 |
| B14 | Unassisted channel coding | 103 | 52–64 |
| B15 | Entanglement-assisted communication and dense coding | 104 | 65–77 |
| B17 | Trusted-device and measurement-device-independent key distribution | 103 | 78–90 |
| B20 | Secret sharing and access structures | 104 | 91–103 |

## Paper review

From the repository root, use Python 3.11 or later. Batches preserve the source order within each group and contain at most eight works. Only pinned editions with verified digests can be downloaded. The [admission list](workflow/admitted.json) is empty, so the download command makes no requests and writes no files.

```sh
python3 -B scripts/fetch_papers.py --check
python3 -B scripts/fetch_papers.py --list --batch 1
python3 -m venv .paper-tools
. .paper-tools/bin/activate
python -m pip install 'qatlas-cli==0.34.0'
python -B scripts/fetch_papers.py --download .papers --batch 1
```

## Independent build

Use Lean 4.35.0. The only direct dependency is [Qatlib v2026.12.10](https://github.com/quantum-atlas-ai/qatlib/releases/tag/v2026.12.10). The [baseline](workflow/baseline.json) records Metadata v2026.12.10 and the template revision. Other domain repositories are not required.

```sh
python3 -B scripts/check.py lint
python3 -B scripts/check_work_identities.py
python3 -B scripts/export_metadata.py
```

Automatic checks cover the roster, package lock and source binding. The empty root imports no Qatlib modules and needs no Qatlib artifacts. Run the optional Lean check in the [workflow](.github/workflows/verify.yml) to verify the root and its import. Before admitting papers, enable source retrieval for fixed editions, a full build, lint, consumer tests, axiom checks, compiled declaration export and paper review.
