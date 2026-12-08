# System Profile — Aditya Chauhan

> **Environment Note:** Host OS is **Windows 11**, with Linux commands executed genuinely inside **Ubuntu 26.04.1 LTS (WSL2)** on the same machine.

## Hardware & OS Specifications

| Component | Specification |
| :--- | :--- |
| **Student / Owner** | Aditya Chauhan (Roll No: `2601060109`) |
| **Host Operating System** | Windows 11 (`DESKTOP-ID841KE`) |
| **Linux Environment** | Ubuntu 26.04.1 LTS (Resolute Raccoon) via WSL2 |
| **Kernel Version** | `6.18.58.1-microsoft-standard-WSL2` (`x86_64`) |
| **CPU Model & Cores** | 11th Gen Intel(R) Core(TM) i5-11320H @ 3.20GHz — 8 logical cores |
| **Total & Available RAM (WSL2)** | Total: `7.6Gi` \| Available: `7.1Gi` (Swap: `2.0Gi`) |
| **Primary Storage (`C:\` / `/mnt/c`)** | `459G` total (`156G` used, `303G` available — 34% used) |
| **WSL Virtual Root (`/dev/sdd`)** | `1007G` (`1.3G` used, `955G` available — 1% used) |

---

## Binary Number Representation

### Decimal `75` to Binary (Repeated Division by 2)

- `75 ÷ 2 = 37` remainder `1`
- `37 ÷ 2 = 18` remainder `1`
- `18 ÷ 2 = 9` remainder `0`
- `9 ÷ 2 = 4` remainder `1`
- `4 ÷ 2 = 2` remainder `0`
- `2 ÷ 2 = 1` remainder `0`
- `1 ÷ 2 = 0` remainder `1`

Reading remainders bottom-to-top gives **`1001011`**.

### Binary `110101` to Decimal (Positional Weight Method)

- `1 × 2^5 = 1 × 32 = 32`
- `1 × 2^4 = 1 × 16 = 16`
- `0 × 2^3 = 0 × 8 = 0`
- `1 × 2^2 = 1 × 4 = 4`
- `0 × 2^1 = 0 × 2 = 0`
- `1 × 2^0 = 1 × 1 = 1`

Sum: `32 + 16 + 0 + 4 + 0 + 1 = 53`.

### Why Computers Use Binary Internally

Computers use binary (`0` and `1`) because electronic circuits and transistors reliably distinguish between two distinct voltage states—**OFF (`0`)** and **ON (`1`)**—making digital logic faster, simpler, and much less error-prone than multi-level voltage systems.
