`timescale 1ns/1ps

module agri_sensor_hub_tb;

    reg clk;
    reg rst_n;

    reg [11:0] soil_moisture;
    reg [11:0] temperature;
    reg [11:0] humidity;
    reg [11:0] water_level;

    wire pump_en;
    wire alarm;

    agri_sensor_hub DUT (
        .clk(clk),
        .rst_n(rst_n),
        .soil_moisture(soil_moisture),
        .temperature(temperature),
        .humidity(humidity),
        .water_level(water_level),
        .pump_en(pump_en),
        .alarm(alarm)
    );

    // 10 ns clock period
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin
        // Apply reset
        rst_n = 1'b0;
        soil_moisture = 12'd3000;
        temperature   = 12'd2500;
        humidity      = 12'd700;
        water_level   = 12'd3000;

        #20;
        rst_n = 1'b1;

        // TEST 1: Normal condition -> Pump OFF, Alarm OFF
        soil_moisture = 12'd3000;
        temperature   = 12'd2500;
        humidity      = 12'd700;
        water_level   = 12'd3000;
        #20;
        $display("TEST 1 - Normal Condition: Pump=%b, Alarm=%b",
                 pump_en, alarm);

        // TEST 2: Dry soil + high temperature -> Pump ON, Alarm OFF
        soil_moisture = 12'd1000;
        temperature   = 12'd3500;
        humidity      = 12'd500;
        water_level   = 12'd3000;
        #20;
        $display("TEST 2 - Dry Soil + High Temperature: Pump=%b, Alarm=%b",
                 pump_en, alarm);

        // TEST 3: Dry soil + low humidity -> Pump ON, Alarm OFF
        soil_moisture = 12'd1000;
        temperature   = 12'd2500;
        humidity      = 12'd300;
        water_level   = 12'd3000;
        #20;
        $display("TEST 3 - Dry Soil + Low Humidity: Pump=%b, Alarm=%b",
                 pump_en, alarm);

        // TEST 4: Low water level -> Pump OFF, Alarm ON
        soil_moisture = 12'd1000;
        temperature   = 12'd3500;
        humidity      = 12'd300;
        water_level   = 12'd200;
        #20;
        $display("TEST 4 - Low Water Level: Pump=%b, Alarm=%b",
                 pump_en, alarm);

        // TEST 5: Wet soil -> Pump OFF, Alarm OFF
        soil_moisture = 12'd3000;
        temperature   = 12'd3500;
        humidity      = 12'd300;
        water_level   = 12'd3000;
        #20;
        $display("TEST 5 - Wet Soil: Pump=%b, Alarm=%b",
                 pump_en, alarm);

        #20;
        $finish;
    end

    // Waveform dump for GTKWave or compatible viewers
    initial begin
        $dumpfile("agri_sensor_hub.vcd");
        $dumpvars(0, agri_sensor_hub_tb);
    end

endmodule
