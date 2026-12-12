// Code your testbench here
// or browse Examples
`timescale 1ns/1ps

module tb_nor_gate;

    reg A;
    reg B;
    wire Y;

    integer pass_count;
    integer fail_count;

    nor_gate uut (
        .A(A),
        .B(B),
        .Y(Y)
    );

    initial begin
        $dumpfile("nor_gate.vcd");
        $dumpvars(0, tb_nor_gate);

        pass_count = 0;
        fail_count = 0;

        A = 0; B = 0;
        #10;
        check_result(1);

        A = 0; B = 1;
        #10;
        check_result(0);

        A = 1; B = 0;
        #10;
        check_result(0);

        A = 1; B = 1;
        #10;
        check_result(0);

        $display("------------------------------");
        $display("SIMULATION SUMMARY");
        $display("PASS COUNT = %0d", pass_count);
        $display("FAIL COUNT = %0d", fail_count);
        $display("------------------------------");

        $finish;
    end

    task check_result;
        input expected;
        begin
            if (Y === expected) begin
                $display("PASS: A=%b B=%b Y=%b", A, B, Y);
                pass_count = pass_count + 1;
            end
            else begin
                $display("FAIL: A=%b B=%b Y=%b", A, B, Y);
                fail_count = fail_count + 1;
            end
        end
    endtask

endmodule