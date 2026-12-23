
`timescale 1ns/1ps

module controller_tb;

    reg reset, enable, input_a, input_b;
    wire result;
    reg expected;

    integer i;
    integer passed = 0;
    integer failed = 0;

    controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .result(result)
    );

    initial begin

        $dumpfile("simulation.vcd");
        $dumpvars(0, controller_tb);

        $display("TASK 3 - SIMULATE TESTBENCH");
        $display("DIGITAL CONTROLLER VALIDATION");
        $display("Case Reset Enable A B Expected Observed Status");

        // 16 normal cases from practice-data.csv
        for (i = 0; i < 16; i = i + 1) begin

            {reset, enable, input_a, input_b} = i[3:0];
            expected = (i == 7) ? 1'b1 : 1'b0;

            #10;

            if (result === expected) begin
                passed = passed + 1;
                $display("T%02d %b %b %b %b %b %b PASS",
                    i+1, reset, enable, input_a,
                    input_b, expected, result);
            end
            else begin
                failed = failed + 1;
                $display("T%02d %b %b %b %b %b %b FAIL",
                    i+1, reset, enable, input_a,
                    input_b, expected, result);
            end
        end

        // T17: Synthetic missing-input test
        reset = 0;
        enable = 1;
        input_a = 1'bx;
        input_b = 1;
        expected = 1'bx;

        #10;

        $display("T17 - MISSING INPUT TEST");
        $display("Expected: %b, Observed: %b",
                 expected, result);

        if (result === expected) begin
            passed = passed + 1;
            $display("PASS");
        end
        else begin
            failed = failed + 1;
            $display("FAIL");
        end

        // T18: Synthetic constraint violation
        // Valid binary inputs must be 0 or 1
        reset = 0;
        enable = 1;
        input_a = 1;
        input_b = 1'bz;
        expected = 1'bx;

        #10;

        $display("T18 - CONSTRAINT VIOLATION TEST");
        $display("Expected: %b, Observed: %b",
                 expected, result);

        if (result === expected) begin
            passed = passed + 1;
            $display("PASS");
        end
        else begin
            failed = failed + 1;
            $display("FAIL");
        end

        $display("----------------------------");
        $display("SIMULATION SUMMARY");
        $display("Total Tests: %0d", passed + failed);
        $display("Passed: %0d", passed);
        $display("Failed: %0d", failed);
        $display("----------------------------");

        $finish;

    end

endmodule
