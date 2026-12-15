//`include "../rtl/defines.vh"

`timescale 1ns / 1ps

//
// test109: asynchronous write error of a buffered store.
// Run with STB_BUFFER=1 (simulate.sh passes -GSTB_BUFFER=1). The program
// stops at "done" (0x1c000078) with r5 = 0x5a if the write error came as
// the STB error interrupt and was handled correctly; see testcode/start.S.
//
module top_tb(
   );

   reg clk;
   reg resetn;
   wire dumb_output;

   initial
      begin
	 $display("Start ...");
	 clk = 1'b1;
	 resetn = 1'b0;

	 #32;
	 resetn = 1'b1;
      end

   always #5 clk=~clk;

   top u_top (
      .clk                             (clk),
      .resetn                          (resetn),
      .dumb_output                     (dumb_output)
      );

   task pass_banner;
      begin
	 $display("\nPASS!\n");
	 $display("\033[0;32m");
	 $display("**************************************************");
	 $display("*                                                *");
	 $display("*      * * *       *        * * *     * * *      *");
	 $display("*      *    *     * *      *         *           *");
	 $display("*      * * *     *   *      * * *     * * *      *");
	 $display("*      *        * * * *          *         *     *");
	 $display("*      *       *       *    * * *     * * *      *");
	 $display("*                                                *");
	 $display("**************************************************");
	 $display("\n");
	 $display("\033[0m");
      end
   endtask

   task fail_banner;
      begin
	 $display("\nFAIL!\n");
	 $display("\033[0;31m");
	 $display("**************************************************");
	 $display("*                                                *");
	 $display("*      * * *       *         ***      *          *");
	 $display("*      *          * *         *       *          *");
	 $display("*      * * *     *   *        *       *          *");
	 $display("*      *        * * * *       *       *          *");
	 $display("*      *       *       *     ***      * * *      *");
	 $display("*                                                *");
	 $display("**************************************************");
	 $display("\n");
	 $display("\033[0m");
      end
   endtask

   integer cycles;
   initial cycles = 0;

   always @(negedge clk)
      begin
	 cycles = cycles + 1;
	 // no program (sram.mif missing or empty) never reaches done
	 if (cycles > 5000)
	 begin
		 $display("timeout: did not reach done, pc_w 0x%x", u_top.u_c7b.u_core.u_exu.pc_w);
		 fail_banner;
		 $finish;
	 end

	 if (32'h1c00005c === u_top.u_c7b.u_core.u_exu.pc_w)
	 begin
		 $display("regs[5] 0x%x (0x5a expected), regs[9] handler count %0d (1 expected), regs[11] load 0x%x (0xDEADBEEF expected)\n",
		          u_top.u_c7b.u_core.u_exu.u_rf.regs[5],
		          u_top.u_c7b.u_core.u_exu.u_rf.regs[9],
		          u_top.u_c7b.u_core.u_exu.u_rf.regs[11]);

		 if (32'h5a === u_top.u_c7b.u_core.u_exu.u_rf.regs[5] &&
		     32'h1 === u_top.u_c7b.u_core.u_exu.u_rf.regs[9] &&
		     32'hDEADBEEF === u_top.u_c7b.u_core.u_exu.u_rf.regs[11])
		    pass_banner;
		 else
		    fail_banner;
		 $finish;
	 end
      end

endmodule // top_tb
