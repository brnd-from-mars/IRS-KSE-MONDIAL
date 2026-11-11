classdef SiSPAD < Detector & handle
    properties
    end

    methods
        function self = SiSPAD(quantumEfficiency, noiseFactor, noiseEquivalentPower_W_sqrtHz, darkCurrent_cnt_s)
            arguments
                quantumEfficiency {isnumeric} = 0.5;
                noiseFactor {isnumeric} = 1.0;
                noiseEquivalentPower_W_sqrtHz {isnumeric} = 0.02e-15;
                darkCurrent_cnt_s {isnumeric} = 50;
            end

            self = self@Detector(DetectorType.SiSPAD, 862e-9, quantumEfficiency, noiseFactor, noiseEquivalentPower_W_sqrtHz, darkCurrent_cnt_s);
            self.SetSWaP([120 92 30]', 0.35, 7.5, 7.5);
        end
    end
end