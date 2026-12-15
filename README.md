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

## Limitations & Known Issues

* **No Normalization:** Overflow into bit 4 of `c` or leading-zero adjustments do not update `e` or re-normalize `c`.
* **No Rounding:** Bits shifted out during `shift >> diff` are discarded without guard, round, or sticky bits.
* **No Sign Bits:** The `sign` wire only controls exponent comparison; signed floating-point values are not supported.
* **Width Mismatch & Unused Signal:** `eval` is 4 bits wide assigned to a 2-bit output `e` (truncating upper bits), and `cval` (`wire [1:0]`) is declared but unused.
