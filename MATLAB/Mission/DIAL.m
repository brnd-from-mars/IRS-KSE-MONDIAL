classdef DIAL < handle
    properties
        Type (1, 1) LaserType;
        Laser (1, 1) Laser;
        Detector (1, 1) Detector;
        Telescope (1, 1) Telescope;
    end

    properties (Constant, Access = protected)
        BackgroundRadiance = 0.001;  % [W/m^2/nm/sr]
        Albedo = 0.03;  % [1/sr]
        XN2O = 0.4e-6;  % [-]
        OnlineOpticalDensity = 1.13;  % [-]
        OfflineOpticalDensity = 0.38;  % [-]
        OnlineTransmissivity = exp(-DIAL.OnlineOpticalDensity);  % [-]
        OfflineTransmissivity = exp(-DIAL.OfflineOpticalDensity);  % [-]
        DAOD = DIAL.OnlineOpticalDensity - DIAL.OfflineOpticalDensity;  % [-]
    end

    methods
        function self = DIAL(type, laser, detector, telescope)
            self.Type = type;
            self.Laser = laser;
            self.Detector = detector;
            self.Telescope = telescope;
        end

        function sigma = CalculatePerformance(~, ~, ~)
            sigma = 0;
        end
    end
end