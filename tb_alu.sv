module tb_alu;

logic clk, nrst;
logic [7:0] in1, in2;
logic [2:0] sel;

logic [7:0] out;
logic zero_flag, carry_flag;

int pass_count, fail_count;

alu dut (.*);

initial clk = 0;
always #5 clk = ~clk;

task automatic check(
    input logic [7:0] a,b,
    input logic [2:0] select,
    input logic [7:0] outp,
    input logic z_flag, c_flag
);
    @(negedge clk);
    in1 = a;
    in2 = b;
    sel = select;

    @(posedge clk);
    #1;

    if(out !== outp || zero_flag !== z_flag || carry_flag !== c_flag) begin
        fail_count++;
        $display("FAIL: in1=%0d, in2=%0d, sel=%0d. Expected: out=%0d, z=%b, c=%b. Actual: out=%0d, z=%b, c=%b", a,b,select, outp, z_flag, c_flag, out, zero_flag, carry_flag);
    end
    else pass_count++;
endtask

initial begin
    $dumpfile("alu.vcd");
    $dumpvars(0, tb_alu);

    nrst = 0;
    in1 = 0;
    in2 = 0;
    sel = 0;

    repeat (2) @(posedge clk);

    nrst = 1;

    check(8'd0, 8'd0, 3'd0, 8'd0, 1'b1, 1'b0);
    check(8'd0, 8'd0, 3'd1, 8'd0, 1'b1, 1'b0);
    check(8'd1, 8'd1, 3'd0, 8'd2, 1'b0, 1'b0);
    check(8'd255, 8'd1, 3'd0, 8'd0, 1'b1, 1'b1);
    check(8'd100, 8'd100, 3'd5, 8'd0, 1'b1, 1'b0);

    $display("PASS: %0d, FAIL: %0d", pass_count, fail_count);
    $finish;
end

endmodule
