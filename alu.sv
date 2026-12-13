module alu(
    input logic clk,
    input logic nrst,
    input logic [7:0] in1,
    input logic [7:0] in2,
    input logic [2:0] sel,
    output logic [7:0] out,

    output logic zero_flag,
    output logic carry_flag
);

logic [8:0] num_out;

always_comb begin
    
    num_out = 0;

    case(sel)
        3'b0: begin
            num_out = in1+in2;
        end
        3'b1: begin
            num_out = in1-in2;
        end
        3'd2: num_out = in1 & in2;
        3'd3: num_out = in1 | in2;
        3'd4: num_out = in1 ^ in2;
        3'd5: num_out = (in1<in2) ? 8'b1 : 8'b0; 
    endcase
end

always_ff @(posedge clk, negedge nrst) begin
    if(!nrst) begin
        out <= 0;
        zero_flag <= 0;
        carry_flag <= 0;
    end

    else begin
        out <= num_out[7:0];
        zero_flag <= !num_out[7:0];
        carry_flag <= num_out[8];
    end
end


endmodule
