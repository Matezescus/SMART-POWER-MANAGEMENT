
`timescale 1ns / 1ps

module smart_power_top(
    
    input wire clk_12mhz,  
    input wire cpu_resetn, 


    output wire pwm_to_driver, // Iesirea PWM catre driver-ul de poarta MOS

   
    input wire vaux_p, // Pinul analogic pozitiv (ex: AIN_P[0])
    input wire vaux_n  // Pinul analogic negativ (ex: AIN_N[0])
);

localparam PWM_RESOLUTION = 1000;

localparam signed [15:0] SETPOINT_VALUE = 16'd2047; 


localparam signed [15:0] KP = 16'd2;
localparam signed [15:0] KI = 16'd1;
localparam signed [15:0] KD = 16'd0;

localparam [15:0] PID_PRESCALER = 16'd12000;



wire [11:0] adc_raw_output;      // iesire bruta 12-bit de la XADC
wire signed [15:0] feedback_signal; // Semnalul de feedback, extins la 16 biti
wire signed [15:0] pid_control_signal; // iesire PID
wire [15:0] pwm_duty_cycle;      // Semnalul de control pentru PWM 





assign feedback_signal = {4'd0, adc_raw_output};

// Asiguram ca duty_cycle-ul nu este niciodata negativ si nu depaseste rezolutia.
assign pwm_duty_cycle = (pid_control_signal < 0) ? 0 :
                        (pid_control_signal > PWM_RESOLUTION) ? PWM_RESOLUTION :
                        pid_control_signal[15:0];




xadc_wiz_1 my_adc (
    .dclk_in(clk_12mhz),
    .reset_in(~cpu_resetn),
    .vauxp0(vaux_p),
    .vauxn0(vaux_n),
    .vp_in(1'b0), // Legăm pinul dedicat la 0 (GND digital) ca sa nu mai dea eroarea
    .vn_in(1'b0), // Legăm pinul dedicat la 0
    .daddr_in(7'h10),
    .den_in(1'b1),
    .di_in(16'b0),
    .dwe_in(1'b0),
    .do_out(adc_raw_output),
    .drdy_out()
);
pid_controller pid_inst (
    .clk(clk_12mhz),
    .rst_n(cpu_resetn),
    .setpoint(SETPOINT_VALUE),
    .feedback(feedback_signal),
    .Kp(KP),
    .Ki(KI),
    .Kd(KD),
    .clk_prescaler(PID_PRESCALER),
    .control_signal(pid_control_signal)
);


pwm_generator #(
    .RESOLUTION(PWM_RESOLUTION)
) pwm_inst (
    .clk(clk_12mhz),
    .rst_n(cpu_resetn),
    .duty_cycle(pwm_duty_cycle),
    .pwm_out(pwm_to_driver)
);

endmodule