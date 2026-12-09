# System Profile


| Component | Specification |
|---|---|
| CPU Model Name | AMD Ryzen AI 7 350 w/ Radeon 860M |
| CPU Cores | 16 |
| Total RAM | 11Gi |
| Available RAM | 10Gi |
| Primary Storage | 512 GB SSD |
| Operating System | Ubuntu 26.04.1 LTS (WSL2) |
| Kernel Version | 6.18.33.2-microsoft-standard-WSL2 |

## Binary Number Representation

### Decimal 75 to binary (repeated division by 2)

| Step | Division | Quotient | Remainder |
|---|---|---|---|
| 1 | 75 ÷ 2 | 37 | 1 |
| 2 | 37 ÷ 2 | 18 | 1 |
| 3 | 18 ÷ 2 | 9 | 0 |
| 4 | 9 ÷ 2 | 4 | 1 |
| 5 | 4 ÷ 2 | 2 | 0 |
| 6 | 2 ÷ 2 | 1 | 0 |
| 7 | 1 ÷ 2 | 0 | 1 |

Reading the remainders from bottom to top gives **75 = 1001011₂**.

Check: 64 + 8 + 2 + 1 = 75 ✓

### Binary 110101 to decimal (positional weights)

| Bit | 1 | 1 | 0 | 1 | 0 | 1 |
|---|---|---|---|---|---|---|
| Weight | 2⁵ = 32 | 2⁴ = 16 | 2³ = 8 | 2² = 4 | 2¹ = 2 | 2⁰ = 1 |
| Bit × Weight | 32 | 16 | 0 | 4 | 0 | 1 |

32 + 16 + 0 + 4 + 0 + 1 = **53**

So 110101₂ = 53₁₀.

### Why do computers use binary?
Computers use binary because their electronic circuits have two reliable states (on/off, high/low voltage), which makes the hardware simple, fast and dependable.
