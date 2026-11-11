classdef SiAPD < Detector & handle
    properties
    end

    methods
        function self = SiAPD(quantumEfficiency, noiseFactor, noiseEquivalentPower_W_sqrtHz, darkCurrent_cnt_s)
            arguments
                quantumEfficiency {isnumeric} = 0.75;
                noiseFactor {isnumeric} = 5;
                noiseEquivalentPower_W_sqrtHz {isnumeric} = 0.5e-15;
                darkCurrent_cnt_s {isnumeric} = 6e9;
            end

            self = self@Detector(DetectorType.SiAPD, 862e-9, quantumEfficiency, noiseFactor, noiseEquivalentPower_W_sqrtHz, darkCurrent_cnt_s);
            self.SetSWaP([50 40 25]', 0.1, 3, 3);
        end
    end
end