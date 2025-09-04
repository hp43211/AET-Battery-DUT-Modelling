%Companion script for the battery_immersion_cooling simulink model
% WAE Roadrunner parameter set
%v0.1

%Define parameter values

    T_ambient = 273.15+20; %Tests conducted at 45C ambient

    %Battery thermal
    cell_air_htc = 5; % W/m^2K
    cell_dielectric_htc = 100; % W/m^2K
    cell_air_area = 0.634; % m^2
    cell_fluid_area = 1.566; % m^2
    lumped_thermal_mass = 30000 %J/K

    %Battery electrical
    c_rate_charge = 2; % C_rate
    c_rate_discharge = 3; % C_rate
    battery_capacity = 172.5; %Ah
    internal_resistance = 16*10^(-3)*14/24; %ohm
    initial_soc = 0.1;
    end_soc = 0.1;
    cell_nominal_voltage = 3.6; % V
    cell_max_voltage = 4.2; % V
    battery_nominal_voltage = 14*cell_nominal_voltage; % V
    battery_max_voltage = 14*cell_max_voltage; % V

    %Constant current, not currently modelling taper seen in reality
    charge_current = c_rate_charge * battery_capacity;
    discharge_current = c_rate_discharge * battery_capacity;
    t_charged = (1-initial_soc)*3600/c_rate_charge;
    t_discharged = t_charged + 3600/c_rate_discharge*(1-end_soc);

    %HX
    % These values represent an ideal heat exchanger
    % In reality there is a limit on HX heat transfer
    % Meaning chiller power would have to be greater
    % But scope of Roadrunner tests does not include measurement of secondary fluid circuit
    
    HX_area = 9999;
    HX_wall_resistance = 0;
    di_boundary_htc = 100;
    wg_boundary_htc = 100;


    %Flow rates
    dielectric_flowrate = 60/(60*1000); %m^3/s
    wg_flowrate = 0.5; %kg/s

    %Heat IO
    chiller_heat = 0.5*10^8; %W
    chiller_KP = 5*10^5;
    chiller_KI = 0.3*10^2;
    inlet_reference_temp = 273.15+15; %K
    integral_cutoff = 10^6;




%Run simulink model

%sim("battery_immersion_cooling.slx")

%Plot scoped values

%plot(battery_io_temps)