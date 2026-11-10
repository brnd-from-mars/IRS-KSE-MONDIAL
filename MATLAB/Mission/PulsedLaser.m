classdef PulsedLaser < Laser & handle
    properties
        PulseEnergy_J (1, 1) {isnumeric};
        PulseLength_s (1, 1) {isnumeric};
        PulseFrequency_Hz (1, 1) {isnumeric};
    end

    methods
        function self = PulsedLaser(pulseEnergy_J, pulseLength_s, pulseFrequency_Hz)
            arguments
                pulseEnergy_J (1, 1) {isnumeric} = 2e-3;
                pulseLength_s (1, 1) {isnumeric} = 15e-9;
                pulseFrequency_Hz (1, 1) {isnumeric} = 50;
            end

            self = self@Laser(LaserType.Pulsed);

            self.SetPulseEnergy(pulseEnergy_J);
            self.PulseLength_s = pulseLength_s;
            self.PulseFrequency_Hz = pulseFrequency_Hz;
        end

        function SetPulseEnergy(self, pulseEnergy_J)
            self.PulseEnergy_J = clip(pulseEnergy_J, 0, 2e-3);
            self.AvgPower_W = 144 * (self.PulseEnergy_J / 2e-3);
            self.PeakPower_W = 589 * (self.PulseEnergy_J / 2e-3);
        end
    end
end