
`timescale 1ns / 1ps

module pid_controller(
    input wire clk,
    input wire rst_n,
    input wire signed [15:0] setpoint, 
    input wire signed [15:0] feedback, 
    input wire signed [15:0] Kp,       
    input wire signed [15:0] Ki,       
    input wire signed [15:0] Kd,       

    input wire [15:0] clk_prescaler,    
    
    output reg signed [15:0] control_signal // pt  modulul PWM
);


reg signed [15:0] prev_error;
reg signed [31:0] integral; // 32 de biti pentru a preveni overflow-ul
reg signed [15:0] derivative;
reg signed [15:0] error;


reg [15:0] clk_divider;
reg sampling_flag;

always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        clk_divider   <= 16'd0;
        sampling_flag <= 1'b0;
    end else if (clk_divider >= clk_prescaler) begin
        clk_divider   <= 16'd0;
        sampling_flag <= 1'b1; 
    end else begin
        clk_divider   <= clk_divider + 1;
        sampling_flag <= 1'b0;
    end
end


always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        integral       <= 32'd0;
        prev_error     <= 16'd0;
        control_signal <= 16'd0;
    end else if (sampling_flag) begin
        error = setpoint - feedback;
        integral <= integral + (Ki * error);
        derivative <= Kd * (error - prev_error);
        control_signal <= (Kp * error) + integral[15:0] + derivative;

     //save error pt urm iteratie
        prev_error <= error;
    end
end

endmodule