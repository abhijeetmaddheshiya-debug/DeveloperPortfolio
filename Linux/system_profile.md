# System Profile & Binary Number Representation

**Student:** Abhijeet Maddheshiya  
**Roll Number:** 2601201038  
**Program:** BCA (AI & DS), K.R. Mangalam University (2026–2030)

---

## Workstation Hardware & OS Specifications

> **Note:** Populate the `Specification` column with the exact values observed from `lscpu`, `free -h`, `lsblk`, and `uname -a` in your Linux terminal.

| Component | Specification |
| :--- | :--- |
| CPU Model Name & Cores | `<Run lscpu in Linux terminal — e.g., Model name, CPU(s)>` |
| Total RAM & Available RAM | `<Run free -h in Linux terminal — Total / Available>` |
| Primary Storage Size & Type | `<Run lsblk -d -o NAME,SIZE,ROTA in Linux terminal — Size (SSD/HDD)>` |
| Operating System & Kernel Version | `<Run uname -a and cat /etc/os-release in Linux terminal>` |

---

## Binary Number Representation

### 1. Decimal `75` to Binary (Repeated Division by 2)

Divide `75` repeatedly by `2` and record the quotient and remainder at each step until the quotient reaches `0`:

- `75 ÷ 2 = 37` remainder **1** (Least Significant Bit)
- `37 ÷ 2 = 18` remainder **1**
- `18 ÷ 2 = 9` remainder **0**
- `9 ÷ 2 = 4` remainder **1**
- `4 ÷ 2 = 2` remainder **0**
- `2 ÷ 2 = 1` remainder **0**
- `1 ÷ 2 = 0` remainder **1** (Most Significant Bit)

Reading the remainders from bottom to top (MSB to LSB):

**`75₁₀ = 1001011₂`**

Verification: `64 + 0 + 0 + 8 + 0 + 2 + 1 = 75`

---

### 2. Binary `110101` to Decimal (Positional Weight Method)

Each bit in `110101₂` is multiplied by `2ⁿ`, where `n` is its zero-indexed position from right to left:

| Bit Position (`n`) | 5 | 4 | 3 | 2 | 1 | 0 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Binary Digit** | `1` | `1` | `0` | `1` | `0` | `1` |
| **Positional Weight (`2ⁿ`)** | `2⁵ = 32` | `2⁴ = 16` | `2³ = 8` | `2² = 4` | `2¹ = 2` | `2⁰ = 1` |
| **Bit × Weight** | `32` | `16` | `0` | `4` | `0` | `1` |

Sum of weighted values:

`(1 × 2⁵) + (1 × 2⁴) + (0 × 2³) + (1 × 2²) + (0 × 2¹) + (1 × 2⁰) = 32 + 16 + 0 + 4 + 0 + 1 = 53`

**`110101₂ = 53₁₀`**

---

### 3. Why Computers Use Binary Internally

Computers use binary internally because digital electronic transistors can reliably switch between and distinguish two stable voltage states (ON/OFF, representing `1` and `0`), which maximizes hardware simplicity and resistance to electrical noise.
