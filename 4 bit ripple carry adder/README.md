# 4-Bit Ripple Carry Adder using Verilog

![Verilog](https://img.shields.io/badge/HDL-Verilog-blue)
![Simulation](https://img.shields.io/badge/Simulation-Icarus%20Verilog-green)
![Waveform](https://img.shields.io/badge/Waveform-GTKWave-orange)

## 📌 Project Overview

This project implements a **4-bit Ripple Carry Adder using Verilog HDL**.

A Ripple Carry Adder (RCA) is a digital circuit used to add two binary numbers. It is constructed by connecting multiple full adders together.

In this project, four 1-bit full adders are connected to create a 4-bit binary adder.

The carry output from one full adder becomes the carry input of the next full adder.

---

## 🎯 Objectives

* Understand the working principle of a full adder.
* Design a 4-bit Ripple Carry Adder.
* Connect four full adders together.
* Understand carry propagation.
* Implement the design using Verilog HDL.
* Create a Verilog testbench.
* Verify the design through simulation.
* Analyze the waveform using GTKWave.

---

## 🔧 Design Specifications

| Parameter       | Description              |
| --------------- | ------------------------ |
| Circuit         | 4-Bit Ripple Carry Adder |
| Input A         | 4 bits                   |
| Input B         | 4 bits                   |
| Carry Input     | 1 bit                    |
| Sum Output      | 4 bits                   |
| Carry Output    | 1 bit                    |
| Full Adders     | 4                        |
| Design Type     | Combinational            |
| HDL             | Verilog                  |
| Simulator       | Icarus Verilog           |
| Waveform Viewer | GTKWave                  |

---

## 🧠 What is a Ripple Carry Adder?

A Ripple Carry Adder is a binary addition circuit made by connecting multiple full adders in series.

Each full adder adds:

```text
A + B + Carry-in
```

and generates:

```text
Sum
Carry-out
```

The carry output from one stage is connected to the carry input of the next stage.

This causes the carry to "ripple" from the least significant bit to the most significant bit.

---

## 📐 Block Diagram

```text
                4-BIT RIPPLE CARRY ADDER

        A0 ───────┐
        B0 ───────┤
        Cin ──────┤
                  ▼
              ┌─────────┐
              │   FA0   │
              └────┬────┘
                   │ C1
                   ▼
        A1 ───────┐
        B1 ───────┤
                  │
              ┌───▼─────┐
              │   FA1   │
              └────┬────┘
                   │ C2
                   ▼
        A2 ───────┐
        B2 ───────┤
                  │
              ┌───▼─────┐
              │   FA2   │
              └────┬────┘
                   │ C3
                   ▼
        A3 ───────┐
        B3 ───────┤
                  │
              ┌───▼─────┐
              │   FA3   │
              └────┬────┘
                   │
                  Cout
```

---

## ➕ Full Adder

A full adder has three inputs:

```text
A
B
Cin
```

and two outputs:

```text
Sum
Cout
```

The Boolean equations are:

```text
Sum  = A XOR B XOR Cin

Cout = AB + BCin + ACin
```

In Verilog:

```verilog
assign Sum  = A ^ B ^ Cin;
assign Cout = (A & B) | (B & Cin) | (A & Cin);
```

---

## ⚙️ Working Principle

The four full adders operate from the least significant bit to the most significant bit.

```text
FA0 → FA1 → FA2 → FA3
```

The carry propagates through each stage.

For example:

```text
A = 0101
B = 0011
```

Addition:

```text
      0101
    + 0011
    ------
      1000
```

Therefore:

```text
Sum  = 1000
Cout = 0
```

which represents decimal 8.

---

## 🧮 Example with Carry

Consider:

```text
A = 1111
B = 0001
```

Binary addition:

```text
      1111
    + 0001
    ------
    1 0000
```

Therefore:

```text
Cout = 1
Sum  = 0000
```

The complete 5-bit result is:

```text
10000
```

which represents decimal 16.

---

## 📊 Full Adder Truth Table

|  A  |  B  | Cin | Sum | Cout |
| :-: | :-: | :-: | :-: | :--: |
|  0  |  0  |  0  |  0  |   0  |
|  0  |  0  |  1  |  1  |   0  |
|  0  |  1  |  0  |  1  |   0  |
|  0  |  1  |  1  |  0  |   1  |
|  1  |  0  |  0  |  1  |   0  |
|  1  |  0  |  1  |  0  |   1  |
|  1  |  1  |  0  |  0  |   1  |
|  1  |  1  |  1  |  1  |   1  |

---

## 💻 Verilog Design

The project contains two Verilog modules.

### 1. Full Adder

The `full_adder.v` module implements a 1-bit full adder.

```verilog
module full_adder (
    input wire A,
    input wire B,
    input wire Cin,
    output wire Sum,
    output wire Cout
);

assign Sum  = A ^ B ^ Cin;
assign Cout = (A & B) | (B & Cin) | (A & Cin);

endmodule
```

### 2. 4-Bit Ripple Carry Adder

Four full adders are connected together.

```text
FA0 → FA1 → FA2 → FA3
```

The carry signals are:

```text
Cin → C1 → C2 → C3 → Cout
```

---

## 🧪 Testbench

The testbench verifies several addition cases, including:

* Normal addition
* Addition with final carry
* Maximum values
* Addition with carry input
* Zero addition

Example test:

```text
A = 0101
B = 0011
Cin = 0

Sum = 1000
Cout = 0
```

Another important test:

```text
A = 1111
B = 1111
Cin = 0

Sum = 1110
Cout = 1
```

The complete result is:

```text
11110
```

which represents decimal 30.

---

## ▶️ Simulation

### Step 1: Compile

From the project root:

```bash
iverilog -o rca_sim src/full_adder.v src/ripple_carry_adder_4bit.v testbench/ripple_carry_adder_4bit_tb.v
```

### Step 2: Run

```bash
vvp rca_sim
```

The simulation generates:

```text
waveform.vcd
```

### Step 3: Open GTKWave

```bash
gtkwave waveform.vcd
```

Add the following signals:

```text
A
B
Cin
Sum
Cout
```

For a more detailed demonstration, also add:

```text
C1
C2
C3
```

---

## 📈 Expected Simulation Results

|    A   |    B   | Cin | Decimal Operation |   Sum  | Cout |
| :----: | :----: | :-: | ----------------- | :----: | :--: |
| `0101` | `0011` |  0  | 5 + 3 = 8         | `1000` |   0  |
| `0111` | `0010` |  0  | 7 + 2 = 9         | `1001` |   0  |
| `1001` | `0110` |  0  | 9 + 6 = 15        | `1111` |   0  |
| `1111` | `0001` |  0  | 15 + 1 = 16       | `0000` |   1  |
| `1111` | `1111` |  0  | 15 + 15 = 30      | `1110` |   1  |
| `0101` | `0011` |  1  | 5 + 3 + 1 = 9     | `1001` |   0  |
| `0000` | `0000` |  0  | 0 + 0 = 0         | `0000` |   0  |
| `1010` | `0101` |  0  | 10 + 5 = 15       | `1111` |   0  |
| `1000` | `1000` |  0  | 8 + 8 = 16        | `0000` |   1  |

---

## 📸 Simulation Waveform

After running the simulation in GTKWave, take a screenshot and save it as:

```text
simulation/ripple_carry_adder_waveform.png
```

Add it to the README:

```markdown
![4-Bit Ripple Carry Adder Simulation](simulation/ripple_carry_adder_waveform.png)
```

The waveform should contain:

```text
A
B
Cin
Sum
Cout
```

For a stronger demonstration of ripple carry, also display:

```text
C1
C2
C3
```

---

## 📁 Project Structure

```text
4-bit-ripple-carry-adder/
│
├── README.md
│
├── src/
│   ├── full_adder.v
│   └── ripple_carry_adder_4bit.v
│
├── testbench/
│   └── ripple_carry_adder_4bit_tb.v
│
└── simulation/
    ├── waveform.vcd
    └── ripple_carry_adder_waveform.png
```

---

## 🛠️ Tools Used

* **Verilog HDL** – Hardware description
* **Icarus Verilog** – Simulation
* **GTKWave** – Waveform visualization
* **Git** – Version control
* **GitHub** – Project hosting

---

## 🌐 Applications

Ripple Carry Adders are used in:

* Arithmetic Logic Units (ALUs)
* Microprocessors
* Microcontrollers
* Digital calculators
* Digital signal processing
* FPGA designs
* Arithmetic circuits
* Computer processors

---

## ✅ Advantages

* Simple design.
* Easy to understand and implement.
* Modular design using full adders.
* Can be expanded to larger bit widths.
* Useful for learning binary arithmetic.

---

## ⚠️ Disadvantages

The main disadvantage of a Ripple Carry Adder is **propagation delay**.

The carry must travel through each full adder before the final result is available.

For a 4-bit adder:

```text
FA0 → FA1 → FA2 → FA3
```

As the number of bits increases, the carry propagation delay also increases.

---

## 🚀 Future Improvements

This project can be extended to:

* 8-bit Ripple Carry Adder
* 16-bit Ripple Carry Adder
* Carry Look-Ahead Adder
* Carry Select Adder
* Carry Save Adder
* FPGA implementation
* Addition/subtraction unit
* ALU implementation

---

## 🏁 Conclusion

A **4-bit Ripple Carry Adder** was successfully designed using Verilog HDL.

The design consists of four 1-bit full adders connected in series. The carry output of each full adder is connected to the carry input of the next stage.

The Verilog testbench verifies different addition conditions, including operations that generate a final carry.

The GTKWave simulation confirms the correct operation of the adder and demonstrates the propagation of carry through the different full-adder stages.

This project provides a foundation for understanding binary arithmetic and more advanced adder architectures.

```
```
