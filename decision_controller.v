module decision_controller (
    input         clk,
    input         rst_n,
    input [11:0]  soil_moisture,
    input [11:0]  temperature,
    input [11:0]  humidity,
    input [11:0]  water_level,
    input [11:0]  soil_threshold,
    input [11:0]  temp_threshold,
    input [11:0]  humidity_threshold,
    input [11:0]  water_min,
    output reg    pump_en,
    output reg    alarm
);

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        pump_en <= 1'b0;
        alarm   <= 1'b0;
    end
    else if (water_level < water_min) begin
        // Low water level: pump OFF, alarm ON
        pump_en <= 1'b0;
        alarm   <= 1'b1;
    end
    else if ((soil_moisture < soil_threshold) &&
             ((temperature > temp_threshold) ||
              (humidity < humidity_threshold))) begin
        // Dry soil with high temperature or low humidity
        pump_en <= 1'b1;
        alarm   <= 1'b0;
    end
    else begin
        pump_en <= 1'b0;
        alarm   <= 1'b0;
    end
end

endmodule
