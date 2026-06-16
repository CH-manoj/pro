/*
fifo design 16x8
+-----------------------------------+
-									-
	width(<-> = 16 bits	[0:15]					
-									-
		Depth = 8 bits [0:7]							
-									-
	[15:0] mem	[0:7]						
-									-
+-----------------------------------+
*/

module sync_fifo#(parameter DEPTH = 8, DWIDTH = 16)
(	input	rstn,clk,wr_en,rd_en,
	input	[DWIDTH-1:0] din,
	output reg	[DWIDTH-1:0] dout,
	output	full,empty);//indicate the fifo condition 

	reg[$clog2(DEPTH)-1:0]	wptr;//write pointer to go location when we write
	reg[$clog2(DEPTH)-1:0]	rptr;//read pointer to go location when we read

	reg[DWIDTH-1:0]	fifo[DEPTH-1:0];	//fifo memory depth = 8 and width = 16

	always@(posedge clk)
	begin
		if(!rstn)
		begin
			wptr <= 0;//reset time wptr initialization
		end
		else
		begin
			if(wr_en & !full)
			begin
				fifo[wptr]<=din;// writing data into fifo locations
				wptr<=wptr+1;//write pointer incr
			end
		end
	end

	always@(posedge clk)
	begin
		if(!rstn)
		begin
			rptr<=0;//read time rptr initialization
		end
		else
		begin
			if(rd_en & !empty)
			begin
				dout<=fifo[rptr];//Reading data from fifo locations
				rptr<=rptr+1;// read pointer increment
			end
		end
	end

	assign full=(wptr+1)==rptr;//full condition we are leaving last location
	assign empty=wptr==rptr;// empty condition 

endmodule

