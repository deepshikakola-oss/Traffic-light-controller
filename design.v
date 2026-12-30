
module traffic_light_controller #(
    parameter GREEN_TIME  = 10,
    parameter YELLOW_TIME = 3
)(
    input  wire clk,
    input  wire reset,

    output reg  [2:0] road_a,
    output reg  [2:0] road_b
);

    // Traffic light encoding
    localparam RED    = 3'b100;
    localparam YELLOW = 3'b010;
    localparam GREEN  = 3'b001;

    // FSM states
    localparam A_GREEN  = 2'b00;
    localparam A_YELLOW = 2'b01;
    localparam B_GREEN  = 2'b10;
    localparam B_YELLOW = 2'b11;

    reg [1:0] state;
    reg [1:0] next_state;

    reg [31:0] timer;

    // State register and timer
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= A_GREEN;
            timer <= 0;
        end
        else begin
            if ((state == A_GREEN && timer == GREEN_TIME-1) ||
                (state == A_YELLOW && timer == YELLOW_TIME-1) ||
                (state == B_GREEN && timer == GREEN_TIME-1) ||
                (state == B_YELLOW && timer == YELLOW_TIME-1)) begin

                state <= next_state;
                timer <= 0;
            end
            else begin
                timer <= timer + 1;
            end
        end
    end

    // Next-state logic
    always @(*) begin
        case (state)
            A_GREEN:  next_state = A_YELLOW;
            A_YELLOW: next_state = B_GREEN;
            B_GREEN:  next_state = B_YELLOW;
            B_YELLOW: next_state = A_GREEN;
            default:  next_state = A_GREEN;
        endcase
    end

    // Output logic
    always @(*) begin
        road_a = RED;
        road_b = RED;

        case (state)
            A_GREEN: begin
                road_a = GREEN;
                road_b = RED;
            end

            A_YELLOW: begin
                road_a = YELLOW;
                road_b = RED;
            end

            B_GREEN: begin
                road_a = RED;
                road_b = GREEN;
            end

            B_YELLOW: begin
                road_a = RED;
                road_b = YELLOW;
            end
        endcase
    end

endmodule
