# System Profile

> Fill every `<<FILL: ...>>` from your own terminal output, then delete this line.

| Component | Specification |
|---|---|
| CPU Model Name | <<FILL: "Model name" from lscpu>> |
| CPU Cores | <<FILL: "CPU(s)" from lscpu>> |
| Total RAM | <<FILL: "total" from free -h>> |
| Available RAM | <<FILL: "available" from free -h>> |
| Primary Storage | <<FILL: size from lsblk, plus SSD or HDD (check Task Manager > Performance > Disk if on WSL)>> |
| Operating System | <<FILL: e.g. Ubuntu 22.04 LTS (WSL2)>> |
| Kernel Version | <<FILL: from uname -a>> |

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
