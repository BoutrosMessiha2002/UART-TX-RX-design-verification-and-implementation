module mux2to1 (
input A,B,sel,
output out
);

assign out=sel?B:A;

endmodule
