module test_bench();

	real reference;
	reg [3:0] digital_in;
	real analog_output;

	initial begin
		#1500 $finish;
	end

	dac my_dac(
		.reference_voltage(reference),
		.in(digital_in),
		.analog_out(analog_output)
	);
		   
	initial begin
		reference = 1.2;
		forever begin
			#5;
			digital_in = 4'b0000;
			#5;
			digital_in = 4'b0100;
			#5;
			digital_in = 4'b1010;
			#5;
			digital_in = 4'b0110;
			#5;
			digital_in = 4'b1000;
			#5;
			digital_in = 4'b0011;
			#5;
			digital_in = $random;
		end
	end

endmodule
