classdef ContinuousWaveLaser < Laser & handle
    properties
        Power_W (1, 1) {isnumeric};
    end

    methods
        function self = ContinuousWaveLaser(power_W)
            arguments
                power_W (1, 1) {isnumeric} = 2e-3;
            end

            self = self@Laser(LaserType.ContinousWave);

            self.SetPower(power_W);
        end

        function SetPower(self, power_W)
            self.Power_W = clip(power_W, 0, 2);
            self.AvgPower_W = 371 * (self.Power_W / 2);
            self.PeakPower_W = 371 * (self.Power_W / 2);
        end
    end
end