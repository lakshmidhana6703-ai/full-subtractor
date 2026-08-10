`timescale 1ns/1ps

module full_subtractor_tb;

reg A;
reg B;
reg Bin;

wire Difference;
wire Borrow;

full_subtractor uut(
    .A(A),
    .B(B),
    .Bin(Bin),
    .Difference(Difference),
    .Borrow(Borrow)
);

initial
begin
    $display("A B Bin | Difference Borrow");
    $display("---------------------------");

    A=0; B=0; Bin=0; #10;
    $display("%b %b  %b  |     %b        %b",A,B,Bin,Difference,Borrow);

    A=0; B=0; Bin=1; #10;
    $display("%b %b  %b  |     %b        %b",A,B,Bin,Difference,Borrow);

    A=0; B=1; Bin=0; #10;
    $display("%b %b  %b  |     %b        %b",A,B,Bin,Difference,Borrow);

    A=0; B=1; Bin=1; #10;
    $display("%b %b  %b  |     %b        %b",A,B,Bin,Difference,Borrow);

    A=1; B=0; Bin=0; #10;
    $display("%b %b  %b  |     %b        %b",A,B,Bin,Difference,Borrow);

    A=1; B=0; Bin=1; #10;
    $display("%b %b  %b  |     %b        %b",A,B,Bin,Difference,Borrow);

    A=1; B=1; Bin=0; #10;
    $display("%b %b  %b  |     %b        %b",A,B,Bin,Difference,Borrow);

    A=1; B=1; Bin=1; #10;
    $display("%b %b  %b  |     %b        %b",A,B,Bin,Difference,Borrow);

    $finish;
end

endmodule