# Digital to Analog Converter (DAC)

This repository includes a working macromodel of a DAC, programmed in verilog.

For the purposes of this assignment, I created a binary weighted DAC. The design is incredibly simple, given the following mathematical formula:

$$ Analog Output = -R_f \times V_{ref} \times \left[ \frac{B_2}{R} + \frac{B_1}{2R} + \frac{B_0}{4R} \right] $$

<img width="798" height="372" alt="image" src="https://github.com/user-attachments/assets/9dac179b-6806-44e7-815d-f0f344db6207" />

The formula is based on the provided picture. This formula relies on having resistor values, but we can also apply it without any values. 
Since each resistor's is just R multiplied by a constant. This allows us to modify the formula, so it looks like this:

$$ 	Analog Output = V_{ref} * \left( in[3] + \frac{in[2]}{2.0} + \frac{in[1]}{4.0} + \frac{in[0]}{8.0} \right) $$

The negative feedback loop $$ -R_f $$ doesn't concern our design, so we can exclude it. Additionally, the resistor values as a whole are not relevant for this design, 
so we remove them entirely, and just use the multiples of 2, like in the above formula.
