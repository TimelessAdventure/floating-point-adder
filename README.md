# Floating point adder

A simple combinational Verilog hardware module implementing a simplified floating-point alignment and addition stage for unsigned significands and exponents.

## Module Interface

| Signal | Direction | Width | Description |
| :--- | :--- | :--- | :--- |
| `c1` | `input` | 4 bits | First mantissa |
| `c2` | `input` | 4 bits | Second mantissa |
| `e1` | `input` | 2 bits | First exponent |
| `e2` | `input` | 2 bits | Second exponent |
| `c` | `output` | 5 bits | Sum mantissa |
| `e` | `output` | 2 bits | Selected larger exponent |

## How It Works

1. **Exponent Comparison (`sign`):** Compares `e1` and `e2`. Sets `sign = 0` when `e1 > e2`, and `sign = 1` when `e1 <= e2`.
2. **Exponent Difference (`diff`):** Computes `|e1 - e2|` in a 4-bit wire (`e2 - e1` if `sign == 1`, else `e1 - e2`).
3. **Significand Alignment (`shift`, `shifter`):** Selects the significand with the smaller exponent (`c1` when `sign == 1`, else `c2`) and logically shifts it right (`>>`) by `diff` bits.
4. **Addition & Exponent Selection (`add1`, `add2`, `eval`):** Adds the aligned significand (`add1`) and the non-shifted significand (`add2`) into 5-bit `c`, and passes the larger exponent to `e`.
