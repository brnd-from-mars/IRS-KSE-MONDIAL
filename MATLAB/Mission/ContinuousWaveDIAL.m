classdef ContinuousWaveDIAL < DIAL & handle
    properties

    end

    properties (Constant, Access = protected)
        UpcQuantumEfficiency = 0.1;  % [-]
    end

    methods
        function self = ContinuousWaveDIAL(laser, detector, telescope)
            self = self@DIAL(LaserType.ContinousWave, laser, detector, telescope);
        end

        function sigma = CalculatePerformance(self, integrationTime, range)
            mN_det = 0.5 * integrationTime .* self.Detector.DarkCurrent_cnt_s;

            mN_amb = self.Detector.EnergyToPhotoElectrons(0.5 * integrationTime .* self.Telescope.OpticalEfficiency .* self.Telescope.FilterFWHM_nm .* self.UpcQuantumEfficiency .* DIAL.BackgroundRadiance .* pi .* (self.Telescope.Aperture_m2 ./ range^2) .* (self.Telescope.FOV_rad .* range / 2)^2);

            N_on = self.Detector.EnergyToPhotoElectrons(self.Laser.Power_W .* integrationTime .* self.Telescope.OpticalEfficiency .* self.UpcQuantumEfficiency .* DIAL.Albedo .* DIAL.OnlineTransmissivity .* self.Telescope.Aperture_m2 ./ range^2);
            N_off = self.Detector.EnergyToPhotoElectrons(self.Laser.Power_W .* integrationTime .* self.Telescope.OpticalEfficiency .* self.UpcQuantumEfficiency .* DIAL.Albedo .* DIAL.OfflineTransmissivity .* self.Telescope.Aperture_m2 ./ range^2);

            SNR_on = N_on ./ (sqrt(2)*sqrt(N_on + N_off + mN_amb + mN_det));
            SNR_off = N_off ./ (sqrt(2)*sqrt(N_on + N_off + mN_amb + mN_det));

            sigma = (DIAL.XN2O ./ (2*DIAL.DAOD)) .* sqrt(SNR_on.^(-2) + SNR_off.^(-2));
        end
    end
end