module dac(
	input real reference_voltage,
	input [3:0] in,
	output real analog_out
);

	always@(*) begin
		analog_out = reference_voltage * (in[3] + in[2]/2.0 + in[1]/4.0 + in[0]/8.0);
	end

endmodule
