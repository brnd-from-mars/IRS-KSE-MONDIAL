classdef PulsedLaser < Laser & handle
    properties
        PulseEnergy_J {isnumeric};
        PulseLength_s {isnumeric};
        PulseFrequency_Hz {isnumeric};
    end

    methods
        function self = PulsedLaser(pulseEnergy_J, pulseLength_s, pulseFrequency_Hz)
            arguments
                pulseEnergy_J {isnumeric} = 2e-3;
                pulseLength_s {isnumeric} = 15e-9;
                pulseFrequency_Hz {isnumeric} = 50;
            end

            self = self@Laser(LaserType.Pulsed);

            self.SetPulse(pulseEnergy_J, pulseLength_s, pulseFrequency_Hz);
        end

        function SetPulse(self, pulseEnergy_J, pulseLength_s, pulseFrequency_Hz)
            self.PulseEnergy_J = pulseEnergy_J;
            self.PulseLength_s = pulseLength_s;
            self.PulseFrequency_Hz = pulseFrequency_Hz;

            self.AvgPower_W = 144 .* (self.PulseEnergy_J / 2e-3) .* (self.PulseFrequency_Hz / 50);
            self.PeakPower_W = 589 .* (self.PulseEnergy_J / 2e-3) .* (self.PulseFrequency_Hz / 50);
        end
    end
end