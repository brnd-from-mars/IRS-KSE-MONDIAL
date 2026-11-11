classdef Detector < SWaP & handle
    properties
        Type DetectorType;
        Wavelength_m {isnumeric} = 0.0;
        QuantumEfficiency {isnumeric} = 0.0;
        NoiseFactor {isnumeric} = 0.0;
        NoiseEquivalentPower_W_sqrtHz {isnumeric} = 0.0;
        DarkCurrent_cnt_s {isnumeric} = 0.0;
    end

    properties (Constant, Access = protected)
        h = 6.62607015e-34;  % [Js]
        c = 299792458;  % [m/s]
    end

    methods
        function self = Detector(type, wavelength_m, quantumEfficiency, noiseFactor, noiseEquivalentPower_W_sqrtHz, darkCurrent_cnt_s)
            arguments
                type DetectorType = DetectorType.HgCdTeAPD;
                wavelength_m {isnumeric} = 0.0;
                quantumEfficiency {isnumeric} = 0.0;
                noiseFactor {isnumeric} = 0.0;
                noiseEquivalentPower_W_sqrtHz {isnumeric} = 0.0;
                darkCurrent_cnt_s {isnumeric} = 0;
            end

            self = self@SWaP([0 0 0]', 0, 0, 0);

            self.Type = type;
            self.Wavelength_m = wavelength_m;
            self.QuantumEfficiency = clip(quantumEfficiency, 0, 1);
            self.NoiseFactor = noiseFactor;
            self.NoiseEquivalentPower_W_sqrtHz = noiseEquivalentPower_W_sqrtHz;
            self.DarkCurrent_cnt_s = darkCurrent_cnt_s;
        end

        function phe_cnt_s = EnergyToPhotoElectrons(self, energy_J)
            phe_cnt_s = energy_J * self.QuantumEfficiency * self.Wavelength_m / (self.h * self.c * self.NoiseFactor);
        end
    end
end