classdef PulsedDIAL < DIAL & handle
    properties
        
    end

    methods
        function self = PulsedDIAL(laser, detector, telescope)
            self = self@DIAL(LaserType.Pulsed, laser, detector, telescope);
        end

        function sigma = CalculatePerformance(self, integrationTime, range)
            M = integrationTime .* self.Laser.PulseFrequency_Hz;

            N_det = 0.5 * self.Laser.PulseLength_s .* self.Detector.EnergyToPhotoElectrons(self.Detector.NoiseEquivalentPower_W_sqrtHz)^2;

            N_amb = self.Detector.EnergyToPhotoElectrons(self.Telescope.OpticalEfficiency .* self.Telescope.FilterFWHM_nm .* self.Laser.PulseLength_s .* DIAL.BackgroundRadiance .* pi .* (self.Telescope.Aperture_m2 ./ range^2) .* (self.Telescope.FOV_rad .* range / 2)^2);

            N_on = self.Detector.EnergyToPhotoElectrons(self.Laser.PulseEnergy_J .* self.Telescope.OpticalEfficiency .* DIAL.Albedo .* DIAL.OnlineTransmissivity .* (self.Telescope.Aperture_m2 ./ range^2));
            N_off = self.Detector.EnergyToPhotoElectrons(self.Laser.PulseEnergy_J .* self.Telescope.OpticalEfficiency .* DIAL.Albedo .* DIAL.OfflineTransmissivity .* (self.Telescope.Aperture_m2 ./ range^2));

            SNR_on = N_on ./ sqrt(N_on + N_amb + N_det);
            SNR_off = N_off ./ sqrt(N_off + N_amb + N_det);

            disp(SNR_on);
            disp(SNR_off);

            sigma = (DIAL.XN2O ./ (2*DIAL.DAOD)) .* sqrt((SNR_on.^(-2) + SNR_off.^(-2)) ./ M);
        end
    end
end