
`timescale 1ns / 1ps

module pwm_generator #(
    parameter RESOLUTION = 1000 //trepte
)(
    input wire clk,
    input wire rst_n,
    input wire [15:0] duty_cycle,
    output reg pwm_out
);

reg [15:0] counter = 0;

always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        counter <= 0;
        pwm_out <= 0;
    end else begin
        // Counterul creste pana la RESOLUTION, apoi se reseteaza
        if (counter >= RESOLUTION - 1) begin
            counter <= 0;
        end else begin
            counter <= counter + 1;
        end

        if (counter < duty_cycle) begin
            pwm_out <= 1'b1;
        end else begin
            pwm_out <= 1'b0;
        end
    end
end

endmodule