// 4 bit carry look ahead adder


module cla_adder_4bit(output [3:0]result, output g_out, output p_out, input [3:0]a, input [3:0]b, input c_in);
	
	wire [3:0]p;
	wire [3:0]g;
	wire [4:1]c;
	
	wire temp0;
	wire [1:0]temp1;
	wire [2:0]temp2;
	wire [3:0]temp3;
	
	and (g[0], a[0], b[0]);
	and (g[1], a[1], b[1]);
	and (g[2], a[2], b[2]);
	and (g[3], a[3], b[3]);
  
	xor (p[0], a[0], b[0]);
	xor (p[1], a[1], b[1]);
	xor (p[2], a[2], b[2]);
	xor (p[3], a[3], b[3]);
  
	xor (result[0], p[0], c_in);
	
  
	//c1
	and (temp0, p[0], c_in);
	or (c[1], g[0], temp0);
	
	xor (result[1], p[1], c[1]);

	//c2
	and (temp1[0], p[1], p[0], c_in);
	and (temp1[1], p[1], g[0]);
	or (c[2], g[1], temp1[1], temp1[0]);
	
	
	xor (result[2], p[2], c[2]);

	//c3
	and (temp2[0], p[2], p[1], p[0], c_in);
	and (temp2[1], p[2], p[1], g[0]);
	and (temp2[2], p[2], g[1]);
	or (c[3], g[2], temp2[2], temp2[1], temp2[0]);
	
	
	xor (result[3], p[3], c[3]);

	//p_out / g_out
	and (temp3[0], p[3], p[2], p[1], p[0], c_in);
	and (temp3[1], p[3], p[2], p[1], g[0]);
	and (temp3[2], p[3], p[2], g[1]);
	and (temp3[3], p[3], g[2]);
	
	
	and (p_out, p[3], p[2], p[1], p[0]);
	or (g_out, g[3], temp3[3], temp3[2], temp3[1]);
	
	
endmodule
