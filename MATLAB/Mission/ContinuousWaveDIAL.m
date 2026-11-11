classdef ContinuousWaveDIAL < DIAL & handle
    properties
    end

    methods
        function self = ContinuousWaveDIAL(telescope, laser, detector, upconversionUnit)
            arguments
                telescope Telescope;
                laser ContinuousWaveLaser;
                detector SiSPAD;
                upconversionUnit UpconversionUnit;
            end

            self = self@DIAL(telescope, laser, detector, Cryocooler.empty, upconversionUnit);
        end

        function sigma = CalculatePerformance(self, integrationTime, range)
            mN_det = 0.5 * integrationTime .* self.Detector.DarkCurrent_cnt_s;

            mN_amb = self.EnergyToPhotoElectrons(0.5 * integrationTime .* self.Telescope.OpticalEfficiency .* self.Telescope.FilterFWHM_nm .* DIAL.BackgroundRadiance .* pi .* (self.Telescope.Aperture_m2 ./ range.^2) .* (self.Telescope.FOV_rad .* range / 2).^2);

            N_on = self.EnergyToPhotoElectrons(self.Laser.Power_W .* integrationTime .* self.Telescope.OpticalEfficiency .* DIAL.Albedo .* DIAL.OnlineTransmissivity .* self.Telescope.Aperture_m2 ./ range.^2);
            N_off = self.EnergyToPhotoElectrons(self.Laser.Power_W .* integrationTime .* self.Telescope.OpticalEfficiency .* DIAL.Albedo .* DIAL.OfflineTransmissivity .* self.Telescope.Aperture_m2 ./ range.^2);

            SNR_on = N_on ./ (sqrt(2)*sqrt(N_on + N_off + mN_amb + mN_det));
            SNR_off = N_off ./ (sqrt(2)*sqrt(N_on + N_off + mN_amb + mN_det));

            sigma = (DIAL.XN2O ./ (2*DIAL.DAOD)) .* sqrt(SNR_on.^(-2) + SNR_off.^(-2));
        end
    end
end