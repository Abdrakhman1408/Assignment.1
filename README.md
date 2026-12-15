# Assignment.1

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
