classdef SiAPD < Detector & handle
    properties
    end

    methods
        function self = SiAPD(quantumEfficiency, noiseFactor, noiseEquivalentPower_W_sqrtHz)
            arguments
                quantumEfficiency {isnumeric} = 0.9;
                noiseFactor {isnumeric} = 1.05;
                noiseEquivalentPower_W_sqrtHz {isnumeric} = 0.5e-15;
            end

            self = self@Detector(DetectorType.SiAPD, 862e-9);

            self.QuantumEfficiency = clip(quantumEfficiency, 0, 1);
            self.NoiseFactor = noiseFactor;
            self.NoiseEquivalentPower_W_sqrtHz = noiseEquivalentPower_W_sqrtHz;
        end
    end
end