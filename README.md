# Assignment.1

A. Project Overview

This project is called Numeric Data Inspector. It is a small x86-64 program written in NASM. Its purpose is to show how data of different sizes is stored in memory and how the processor does arithmetic. The program loads values into registers, stores them back to memory, and performs addition, subtraction, multiplication, division and one signed addition.

B. Environment and Program Structure

I used SASM with the NASM assembler in x64 mode. The program has three sections. .data holds variables with initial values, .bss reserves memory for copies and results, and .text holds the instructions. Execution starts at the main label, which is declared with global main. Registers are used for calculations because they are fast, while memory stores the variables and results.

C. Data Representation

The program uses four data sizes: db is 1 byte, dw is 2 bytes, dd is 4 bytes and dq is 8 bytes. A variable takes space in memory and can change. The constant MULTIPLIER equ 3 takes no memory and cannot change.

byte_value is 0x2A, or 00101010 in binary. word_value is 0x1234, or 00010010 00110100. The number 125 is 0x7D, or 01111101.

Negative numbers are stored in two's complement: all bits of the positive number are flipped and 1 is added. So -37 is stored as 0xFFFFFFFFFFFFFFDB.

x86-64 is little-endian, so the lowest byte comes first. qword_value = 0x1122334455667788 is stored in memory as 88 77 66 55 44 33 22 11.

D. Implementation and Results

The program uses movzx to load byte_value and word_value into 64-bit registers and fill the upper bits with zeros. It uses mov to load the doubleword and quadword values. Loading the doubleword into ECX also clears the upper half of RCX. The loaded values are then copied from registers into variables in the .bss section.

For arithmetic, the program uses add, sub, imul and div. Before division, RDX is set to zero because div uses RDX:RAX as the dividend. After division, the quotient is in RAX and the remainder is in RDX. All results are stored in memory.

The actual results match the expected ones. Adding 125 and 8 gives 133, subtraction gives 117, and multiplication gives 1000. Dividing 125 by 8 gives a quotient of 15 and a remainder of 5. The signed operation, -37 + 8, gives -29. The copied values in memory also match the original values.

E. Instructions to Assemble and Run

Open src/numeric_inspector.asm in SASM. In Settings, select NASM and x64 mode. Press Ctrl+F9 to build and F9 to run. The program prints nothing. To check the values, set a breakpoint, press F5, and open the register and memory views.

F. Reflection

I learned that in assembly every step is a separate instruction. Values are loaded from memory into registers, processed, and stored back. The size of the data matters because it affects which instruction and register to use.

The difficult parts were preparing RDX before division and working with different operand sizes. In high-level languages the compiler does this automatically, but in assembly the programmer has to control it.




1. What is the difference between binary, decimal, and hexadecimal?
They differ in their base. Binary uses 2 digits (0, 1), decimal uses 10 (0–9),and hexadecimal uses 16 (0–9, A–F). One hex digit equals exactly 4 bits, so hex is a convenient way to write memory and register contents.

2. Convert 42 to binary and hexadecimal.
42 = 32 + 8 + 2 = 101010₂ (as a byte: 00101010) = 0x2A.

3. How many bits are in a byte, word, doubleword, and quadword?
8, 16, 32, and 64 bits (1, 2, 4, and 8 bytes).

4. What is the difference between signed and unsigned integers?
Unsigned integers hold only non-negative values: 0 to 255 for a byte. Signed integers can also be negative: −128 to 127 for a byte, with the top bit indicating the sign. The same bits can be read either way: 0xFF is 255 or −1.

5. How is a negative integer represented in two's complement?
Write the absolute value in binary, invert all the bits, and add 1. For −37 in 8 bits: 00100101 → 11011010 → 11011011 = 0xDB. In 64 bits it is 0xFFFFFFFFFFFFFFDB.

6. What is little-endian?
The smallest byte is stored first. x86-64 uses it mainly to stay compatible with older Intel processors. 0x1122334455667788 is stored as 88 77 66 55 44 33 22 11.

7. What is the difference between a register and a memory location?
A register is inside the CPU. There are few of them, they are very fast, and they are accessed by name (rax). Memory is outside the CPU core. It is much larger and slower, and is accessed by address ([first_number]).

8. What happens when a value is loaded into a 64-bit register using MOVZX?
The smaller value goes into the low bits, and all the higher bits are filled with zeros. Loading byte_value = 0x2A gives rax = 0x000000000000002A.

9. What is the difference between MOV and MOVZX?
MOV copies data between operands of the same size. MOVZX takes a smaller source (8 or 16 bits) and zero-extends it. It isn't needed for 32 → 64 bits, because mov ecx, [dword_value] already clears the upper half of rcx.

10. What is the role of the instruction pointer and general-purpose registers?
RIP holds the address of the next instruction. The CPU fetches, decodes, and executes it,while RIP moves to the next one or to another address on a jump or call. General-purpose registers (rax, rbx, rcx, rdx, r8, r9, etc.) hold operands, addresses, and results.
























# Assignment 1: Numeric Data Inspector

## A. Project Overview

This assignment covers the basics of x86-64 assembly in NASM syntax.

The Numeric Data Inspector shows how values of different sizes are stored in memory and how the processor does arithmetic with registers.

The program:
- declares data of 1, 2, 4 and 8 bytes and one constant;
- loads values from memory into registers and stores copies back to memory;
- does addition, subtraction, multiplication and unsigned division;
- does one signed addition;
- saves every result in memory.

## B. Environment and Program Structure

**Environment:** SASM IDE, NASM assembler, x86-64 mode, Intel syntax.

**Program sections:**
- `section .data` holds variables with initial values.
- `section .bss` reserves memory for copies and results.
- `section .text` holds the instructions.

**Entry point:** `global main` makes the label visible to the linker. Execution starts at `main:`.

**Registers and memory:** registers are small, fast storage inside the CPU. Memory is larger and slower. The program loads values from memory into registers, calculates, and stores the results back.

## C. Data Representation

| Variable | Directive | Size (bytes) | Decimal | Hexadecimal |
|---|---|---|---|---|
| `byte_value` | `db` | 1 | 42 | `0x2A` |
| `word_value` | `dw` | 2 | 4660 | `0x1234` |
| `dword_value` | `dd` | 4 | 305419896 | `0x12345678` |
| `qword_value` | `dq` | 8 | 1234605616436508552 | `0x1122334455667788` |
| `first_number` | `dq` | 8 | 125 | `0x7D` |
| `second_number` | `dq` | 8 | 8 | `0x08` |
| `signed_number` | `dq` | 8 | -37 | `0xFFFFFFFFFFFFFFDB` |

`db`, `dw`, `dd` and `dq` define data of 1, 2, 4 and 8 bytes.

**Variable and constant:** a variable takes space in memory and can change while the program runs. A constant (`MULTIPLIER equ 3`) is replaced by its value during assembly, takes no memory and cannot change. It is declared as required but is not used in the calculations.

**Binary values:**

| Value | Binary |
|---|---|
| `0x2A` | `00101010` |
| `0x1234` | `00010010 00110100` |
| `0x12345678` | `00010010 00110100 01010110 01111000` |
| 125 | `01111101` |
| 8 | `00001000` |

**Signed integers** use two's complement: flip all bits of the positive number and add 1. The lowest byte of 37 is `00100101`. Flipped it is `11011010`, and after adding 1 it is `11011011` (`0xDB`). The upper bytes of -37 are all `0xFF`.

**Little-endian:** the least significant byte is stored first. `qword_value = 0x1122334455667788` is stored as:

| Offset | +0 | +1 | +2 | +3 | +4 | +5 | +6 | +7 |
|---|---|---|---|---|---|---|---|---|
| Byte | `88` | `77` | `66` | `55` | `44` | `33` | `22` | `11` |

## D. Implementation and Results

**Data transfer:**
- `movzx` loads the byte and the word and fills the upper bits with zeros.
- `mov ecx, [dword_value]` loads 4 bytes. Writing to a 32-bit register also clears the upper 32 bits.
- `mov` loads the 8-byte values and stores registers into memory.

`mov rax, r8` uses register operands. `mov [first_copy], r8` has a memory operand, written in square brackets.

**Arithmetic:**
- `add` adds and `sub` subtracts.
- `imul` multiplies.
- `div` divides `RDX:RAX` by the operand, so `RDX` is cleared first. The quotient goes to `RAX` and the remainder to `RDX`.
- For the signed operation, `add` adds `second_number` to `signed_number`.

**Results:**

| Operation | Variable | Expected | Actual |
|---|---|---|---|
| 125 + 8 | `sum_result` | 133 | 133 |
| 125 - 8 | `diff_result` | 117 | 117 |
| 125 * 8 | `product_result` | 1000 | 1000 |
| 125 / 8, quotient | `quotient` | 15 | 15 |
| 125 / 8, remainder | `remainder` | 5 | 5 |
| -37 + 8 | `signed_result` | -29 | -29 |

The copies in `.bss` match the original values.

**Screenshots:**

![Registers after loading](docs/screenshots/registers.png)

![Memory and results](docs/screenshots/memory.png)

## E. Instructions to Assemble and Run

1. Open SASM.
2. In **Settings → Build**, choose **NASM** and **x64** mode.
3. Open `src/numeric_inspector.asm`.
4. Press **Ctrl+F9** to build and **F9** to run. The program prints nothing.
5. To check values, set a breakpoint, press **F5**, and turn on **Show registers** and **Show memory** in the **Debug** menu.

## F. Reflection

I learned that assembly works directly with registers and memory, and that every step has to be written as a separate instruction. Data is loaded from memory into registers, processed there, and stored back. The size of the data matters, because it decides which instruction and register to use.

The tricky parts were preparing `RDX` before division and understanding why loading a 32-bit value clears the upper half of the register. In high-level languages the compiler handles these details, while in assembly the programmer controls them.
