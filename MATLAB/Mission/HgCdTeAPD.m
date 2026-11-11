classdef HgCdTeAPD < Detector & handle
    properties
    end

    methods
        function self = HgCdTeAPD(quantumEfficiency, noiseFactor, noiseEquivalentPower_W_sqrtHz, darkCurrent_cnt_s)
            arguments
                quantumEfficiency {isnumeric} = 0.9;
                noiseFactor {isnumeric} = 1.05;
                noiseEquivalentPower_W_sqrtHz {isnumeric} = 0.2e-15;
                darkCurrent_cnt_s {isnumeric} = 50e3;
            end

            self = self@Detector(DetectorType.HgCdTeAPD, 4560e-9, quantumEfficiency, noiseFactor, noiseEquivalentPower_W_sqrtHz, darkCurrent_cnt_s);
            self.SetSWaP([0 0 0]', 0, 0, 0);  % included in cryocooler
        end
    end
end