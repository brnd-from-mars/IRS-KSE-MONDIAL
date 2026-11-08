classdef DIAL < handle
    properties
        Laser (1, 1) Laser
        Detector (1, 1) Detector
        Telescope (1, 1) Telescope
    end

    methods
        function self = DIAL(laser, detector, telescope)
            self.Laser = laser;
            self.Detector = detector;
            self.Telescope = telescope;
        end

        function test(self, energy)
            disp(self.Detector.EnergyToPhotoElectrons(energy));
        end
    end
end