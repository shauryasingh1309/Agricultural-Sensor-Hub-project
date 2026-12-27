module agri_sensor_hub (
    input         clk,
    input         rst_n,
    input [11:0]  soil_moisture,
    input [11:0]  temperature,
    input [11:0]  humidity,
    input [11:0]  water_level,
    output        pump_en,
    output        alarm
);

    // Default threshold values
    wire [11:0] soil_threshold = 12'd1500;
    wire [11:0] temp_threshold = 12'd3000;
    wire [11:0] humidity_threshold = 12'd400;
    wire [11:0] water_min = 12'd500;

    decision_controller u_decision_controller (
        .clk(clk),
        .rst_n(rst_n),
        .soil_moisture(soil_moisture),
        .temperature(temperature),
        .humidity(humidity),
        .water_level(water_level),
        .soil_threshold(soil_threshold),
        .temp_threshold(temp_threshold),
        .humidity_threshold(humidity_threshold),
        .water_min(water_min),
        .pump_en(pump_en),
        .alarm(alarm)
    );

endmodule
