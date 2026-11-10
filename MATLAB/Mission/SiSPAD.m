classdef SiSPAD < Detector & handle
    properties
    end

    methods
        function self = SiSPAD(quantumEfficiency, noiseFactor, darkCurrent_cnt_s)
            arguments
                quantumEfficiency (1, 1) {isnumeric} = 0.5;
                noiseFactor (1, 1) {isnumeric} = 1.0;
                darkCurrent_cnt_s (1, 1) {isnumeric} = 10;
            end

            self = self@Detector(DetectorType.SiSPAD, 862e-9);

            self.QuantumEfficiency = clip(quantumEfficiency, 0, 1);
            self.NoiseFactor = noiseFactor;
            self.DarkCurrent_cnt_s = darkCurrent_cnt_s;
        end
    end
end