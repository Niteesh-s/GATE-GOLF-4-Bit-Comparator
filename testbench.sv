timescale 1ns/1ps

module comparator_tb;

    reg [3:0] A;
    reg [3:0] B;

    wire GT;
    wire EQ;
    wire LT;

    integer i, j;
    integer errors;

    comparator dut (
        .A(A),
        .B(B),
        .GT(GT),
        .EQ(EQ),
        .LT(LT)
    );

    initial begin
        errors = 0;

        $dumpfile("comparator.vcd");
        $dumpvars(0, comparator_tb);

        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin

                A = i;
                B = j;
                #1;

                if (GT !== (A > B) ||
                    EQ !== (A == B) ||
                    LT !== (A < B)) begin

                    errors = errors + 1;

                    $display(
                        "FAIL: A=%d B=%d GT=%b EQ=%b LT=%b",
                        A, B, GT, EQ, LT
                    );
                end
            end
        end

        if (errors == 0)
            $display("SUCCESS: All 256 tests passed!");
        else
            $display("FAILED: %d errors found", errors);

        $finish;
    end

endmodule
