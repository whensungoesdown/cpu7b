`timescale 1ns/1ps

//
// test111_pg_stb_kseq: PG-mode store buffer regression test.
//
// Runs testcode/start.S on the CPU7B top:
//   - DMW0 MAT=CC for code/data, DMW1 MAT=SUC for the device window
//   - device stores with DBARs + device load
//   - CC stores/loads, stack spills, forwarding and partial-store cases
//
// The program stores r5 (0x5a pass, 1..5 failing check) to the marker
// address 0x1c007ff0; the testbench watches the AXI write address.
//
module top_tb;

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

   always #5 clk = ~clk;

   top u_top (
      .clk                             (clk),
      .resetn                          (resetn),
      .dumb_output                     (dumb_output)
   );

   integer cycles;
   integer dev_writes;
   integer dev_reads;

   initial
     begin
        cycles = 0;
        dev_writes = 0;
        dev_reads = 0;
     end

   always @(negedge clk)
     begin
        cycles = cycles + 1;

        if (resetn)
          begin
             if (u_top.cpu_awvalid && u_top.cpu_awready)
               begin
                  if (u_top.cpu_awaddr[31:16] == 16'h0002)
                    begin
                       dev_writes = dev_writes + 1;
                       $display("[%0d] DEV WR addr=0x%08x data=0x%08x strb=0x%02x",
                                cycles, u_top.cpu_awaddr, u_top.cpu_wdata[31:0],
                                u_top.cpu_wstrb);
                    end

                  if (u_top.cpu_awaddr == 32'h1c007ff0)
                    begin
                       $display("[%0d] MARKER data=0x%08x r5=0x%08x", cycles,
                                u_top.cpu_wdata[31:0],
                                u_top.u_c7b.u_core.u_exu.u_rf.regs[5]);
                       if (u_top.u_c7b.u_core.u_exu.u_rf.regs[5] == 32'h5a)
                         pass_banner;
                       else
                         begin
                            $display("r5 = 0x%08x (the failing check number)\n",
                                     u_top.u_c7b.u_core.u_exu.u_rf.regs[5]);
                            fail_banner;
                         end
                       $finish;
                    end
               end

             if (u_top.cpu_arvalid && u_top.cpu_arready &&
                 (u_top.cpu_araddr[31:16] == 16'h0002))
               begin
                  dev_reads = dev_reads + 1;
                  $display("[%0d] DEV RD addr=0x%08x", cycles, u_top.cpu_araddr);
               end

             if ((cycles % 5000) == 0)
               $display("[%0d] pc=0x%08x r5=0x%08x stbv=%b iss=%b wrreq=%b empty=%b",
                        cycles,
                        u_top.u_c7b.u_core.u_exu.pc_w,
                        u_top.u_c7b.u_core.u_exu.u_rf.regs[5],
                        u_top.u_c7b.u_core.u_exu.u_lsu.u_stb.v_q,
                        u_top.u_c7b.u_core.u_exu.u_lsu.u_stb.iss_q,
                        u_top.u_c7b.u_core.u_exu.u_lsu.u_stb.biu_wr_req_q,
                        u_top.u_c7b.u_core.u_exu.u_lsu.u_stb.stb_lsu_empty);

             if (cycles > 50000)
               begin
                  $display("TIMEOUT pc=0x%08x r5=0x%08x stbv=%b iss=%b wrreq=%b empty=%b devw=%0d devr=%0d",
                           u_top.u_c7b.u_core.u_exu.pc_w,
                           u_top.u_c7b.u_core.u_exu.u_rf.regs[5],
                           u_top.u_c7b.u_core.u_exu.u_lsu.u_stb.v_q,
                           u_top.u_c7b.u_core.u_exu.u_lsu.u_stb.iss_q,
                           u_top.u_c7b.u_core.u_exu.u_lsu.u_stb.biu_wr_req_q,
                           u_top.u_c7b.u_core.u_exu.u_lsu.u_stb.stb_lsu_empty,
                           dev_writes, dev_reads);
                  fail_banner;
                  $finish;
               end
          end
     end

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

endmodule
