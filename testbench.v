
module tb_traffic_light_controller;

    reg clk;
    reg reset;

    wire [2:0] road_a;
    wire [2:0] road_b;

    traffic_light_controller #(
        .GREEN_TIME(4),
        .YELLOW_TIME(2)
    ) uut (
        .clk(clk),
        .reset(reset),
        .road_a(road_a),
        .road_b(road_b)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset = 1;

        #10;
        reset = 0;

        $monitor("Time=%0t | Road A=%b | Road B=%b",
                  $time, road_a, road_b);

        #150;
        $finish;
    end

endmodule