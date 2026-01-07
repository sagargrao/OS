//----------------------------
// 1-bit Full Adder
//----------------------------
module fa (
    input  a,
    input  b,
    input  cin,
    output sum,
    output cout
);

    assign sum  = (!a & !b &  cin) |
                  (!a &  b & !cin) |
                  ( a & !b & !cin) |
                  ( a &  b &  cin);

    assign cout = (!a &  b &  cin) |
                  ( a & !b &  cin) |
                  ( a &  b & !cin) |
                  ( a &  b &  cin);

endmodule



module fourbitadder (
    input  [3:0] a,
    input  [3:0] b,
    output [3:0] sum,
    output       c
);

    wire c1, c2, c3;

    fa g0 (a[0], b[0], 1'b0, sum[0], c1);
    fa g1 (a[1], b[1], c1,   sum[1], c2);
    fa g2 (a[2], b[2], c2,   sum[2], c3);
    fa g3 (a[3], b[3], c3,   sum[3], c );

endmodule

//=================================
// 1-bit Full Subtractor
//=================================
module fs (
    input  a,
    input  b,
    input  c,        // borrow-in
    output d,        // difference
    output bout      // borrow-out
);

    assign d = (!a & !b &  c) |
               (!a &  b & !c) |
               ( a & !b & !c) |
               ( a &  b &  c);

    assign bout = (!a & !b &  c) |
                  (!a &  b & !c) |
                  (!a &  b &  c) |
                  ( a &  b &  c);

endmodule

module fourbitsub (
    input  [3:0] a,
    input  [3:0] bin,     // subtrahend
    output [3:0] diff,
    output       bout
);

    wire b1, b2, b3;

    fs g0 (a[0], bin[0], 1'b0, diff[0], b1);
    fs g1 (a[1], bin[1], b1,   diff[1], b2);
    fs g2 (a[2], bin[2], b2,   diff[2], b3);
    fs g3 (a[3], bin[3], b3,   diff[3], bout);

endmodule

//=================================
// Half Adder
//=================================
module ha (
    input  a,
    input  b,
    output s,
    output c
);
    assign s = a ^ b;
    assign c = a & b;
endmodule


//=================================
// Full Adder
//=================================
module fa (
    input  a,
    input  b,
    input  cin,
    output s,
    output cout
);
    assign s    = a ^ b ^ cin;
    assign cout = (cin & (a ^ b)) | (a & b);
endmodule


//=================================
// Half Subtractor
//=================================
module hs (
    input  a,
    input  b,
    output d,
    output bout
);
    assign d    = a ^ b;
    assign bout = (!a) & b;
endmodule


//=================================
// Full Subtractor
//=================================
module fs (
    input  a,
    input  b,
    input  bin,
    output d,
    output bout
);
    assign d    = a ^ b ^ bin;
    assign bout = (!a & (b ^ bin)) | (b & bin);
endmodule



//=================================
// BCD Adder Decimal
//=================================
module bcd (
    input  [3:0] a,
    input  [3:0] b,
    input        carry_in,
    output reg [3:0] sum,
    output reg       carry
);

    // Internal variable
    reg [4:0] sum_temp;

    // Always block for addition
    always @(a,b,carry_in) begin
        sum_temp = a + b + carry_in;   // Binary addition

        if (sum_temp > 5'd9) begin
            sum_temp = sum_temp + 5'd6; // BCD correction
            carry    = 1'b1;
            sum      = sum_temp[3:0];
        end
        else begin
            carry = 1'b0;
            sum   = sum_temp[3:0];
        end
    end

endmodule

//2;;1
module mux2_1 (I, sel, y);
    input  [1:0] I;
    input        sel;
    output       y;
    reg          y;

    always @ (sel, I) begin
        case (sel)
            1'b0: y = I[0];
            1'b1: y = I[1];
        endcase
    end
endmodule
//4;;1
module mux_4_1 (I, sel, y);
    input  [3:0] I;
    input  [1:0] sel;
    output       y;
    reg          y;

    always @ (sel, I) begin
        case (sel)
            2'b00: y = I[0];
            2'b01: y = I[1];
            2'b10: y = I[2];
            default: y = I[3];
        endcase
    end
endmodule
//8;;1
module mux_8_1 (I, sel, y);
    input  [7:0] I;
    input  [2:0] sel;
    output       y;
    reg          y;

    always @ (sel, I) begin
        case (sel)
            3'b000: y = I[0];
            3'b001: y = I[1];
            3'b010: y = I[2];
            3'b011: y = I[3];
            3'b100: y = I[4];
            3'b101: y = I[5];
            3'b110: y = I[6];
            default: y = I[7];
        endcase
    end
endmodule
//1;2
module de_mux_1_2 (I, sel, y);
    input        I;
    input        sel;
    output reg [1:0] y;

    always @ (sel, I) begin
        case (sel)
            1'b0: begin
                y[0] = I;
                y[1] = 1'b0;
            end
            1'b1: begin
                y[0] = 1'b0;
                y[1] = I;
            end
        endcase
    end
endmodule
//1;4
module de_mux_1_4 (I, sel, y);
    input        I;
    input  [1:0] sel;
    output reg [3:0] y;

    always @ (sel, I) begin
        case (sel)
            2'b00: begin y[0] = I; y[1] = 0; y[2] = 0; y[3] = 0; end
            2'b01: begin y[0] = 0; y[1] = I; y[2] = 0; y[3] = 0; end
            2'b10: begin y[0] = 0; y[1] = 0; y[2] = I; y[3] = 0; end
            2'b11: begin y[0] = 0; y[1] = 0; y[2] = 0; y[3] = I; end
        endcase
    end
endmodule
//1;8
module de_mux_1_8 (I, sel, y);
    input        I;
    input  [2:0] sel;
    output reg [7:0] y;

    always @ (sel, I) begin
        case (sel)
            3'b000: begin y[0]=I; y[1]=0; y[2]=0; y[3]=0; y[4]=0; y[5]=0; y[6]=0; y[7]=0; end
            3'b001: begin y[0]=0; y[1]=I; y[2]=0; y[3]=0; y[4]=0; y[5]=0; y[6]=0; y[7]=0; end
            3'b010: begin y[0]=0; y[1]=0; y[2]=I; y[3]=0; y[4]=0; y[5]=0; y[6]=0; y[7]=0; end
            3'b011: begin y[0]=0; y[1]=0; y[2]=0; y[3]=I; y[4]=0; y[5]=0; y[6]=0; y[7]=0; end
            3'b100: begin y[0]=0; y[1]=0; y[2]=0; y[3]=0; y[4]=I; y[5]=0; y[6]=0; y[7]=0; end
            3'b101: begin y[0]=0; y[1]=0; y[2]=0; y[3]=0; y[4]=0; y[5]=I; y[6]=0; y[7]=0; end
            3'b110: begin y[0]=0; y[1]=0; y[2]=0; y[3]=0; y[4]=0; y[5]=0; y[6]=I; y[7]=0; end
            3'b111: begin y[0]=0; y[1]=0; y[2]=0; y[3]=0; y[4]=0; y[5]=0; y[6]=0; y[7]=I; end
            default: y = 8'bxxxx_xxxx;
        endcase
    end
endmodule
//=================================
// SR Flip-Flop (Synchronous Reset)
//=================================
module sr (
    input        clk,
    input        rst_n,
    input        s,
    input        r,
    output reg   q,
    output       q_bar
);

    // always @(posedge clk or negedge rst_n) // for asynchronous reset
    always @(posedge clk) begin              // for synchronous reset
        if (!rst_n)
            q <= 1'b0;
        else begin
            case ({s, r})
                2'b00: q <= q;      // No change
                2'b01: q <= 1'b0;   // Reset
                2'b10: q <= 1'b1;   // Set
                2'b11: q <= 1'bx;   // Invalid
            endcase
        end
    end

    assign q_bar = ~q;

endmodule


//=================================
// JK Flip-Flop
//=================================
module jk (
    input        j,
    input        k,
    input        clk,
    output reg   q
);

    always @(posedge clk) begin
        case ({j, k})
            2'b00: q <= q;
            2'b01: q <= 1'b0;
            2'b10: q <= 1'b1;
            2'b11: q <= ~q;
        endcase
    end

endmodule


//=================================
// D Flip-Flop (Async Reset)
//=================================
module dd (
    input        clk,
    input        rst_n,
    input        d,
    output reg   q
);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            q <= 1'b0;
        else
            q <= d;
    end

endmodule


