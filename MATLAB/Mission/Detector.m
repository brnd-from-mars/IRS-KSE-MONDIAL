classdef Detector < SWaP & handle
    properties
        Type (1, 1) DetectorType;
        Wavelength_m (1, 1) {isnumeric} = 0.0;
        QuantumEfficiency (1, 1) {isnumeric} = 0.0;
        NoiseFactor (1, 1) {isnumeric} = 0.0;
        NoiseEquivalentPower_W_sqrtHz (1, 1) {isnumeric} = 0.0;
        DarkCurrent_cnt_s (1, 1) {isnumeric} = 0.0;
    end

    properties (Constant, Access = protected)
        h = 6.62607015e-34;  % [Js]
        c = 299792458;  % [m/s]
    end

    methods
        function self = Detector(type, wavelength_m)
            arguments
                type (1, 1) DetectorType = DetectorType.HgCdTeAPD;
                wavelength_m (1, 1) {isnumeric} = 0.0;
            end

            self = self@SWaP([0 0 0]', 0, 0, 0);

            self.Type = type;
            self.Wavelength_m = wavelength_m;
        end

        function phe_cnt_s = EnergyToPhotoElectrons(self, energy_J)
            phe_cnt_s = energy_J * self.QuantumEfficiency * self.Wavelength_m / (self.h * self.c * self.NoiseFactor);
        end
    end
end