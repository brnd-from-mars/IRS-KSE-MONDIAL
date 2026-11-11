classdef PulsedLaser < Laser & handle
    properties
        PulseEnergy_J {isnumeric} = 0.0;
        PulseLength_s {isnumeric} = 0.0;
        PulseFrequency_Hz {isnumeric} = 0.0;
    end

    methods
        function self = PulsedLaser(pulseEnergy_J, pulseLength_s, pulseFrequency_Hz)
            arguments
                pulseEnergy_J {isnumeric} = 2e-3;
                pulseLength_s {isnumeric} = 15e-9;
                pulseFrequency_Hz {isnumeric} = 50;
            end

            self = self@Laser(LaserType.Pulsed);

            self.PulseEnergy_J = pulseEnergy_J;
            self.PulseLength_s = pulseLength_s;
            self.PulseFrequency_Hz = pulseFrequency_Hz;
        end

        function set.PulseEnergy_J(self, pulseEnergy_J)
            self.PulseEnergy_J = pulseEnergy_J;
            self.UpdateSWaPPower();
        end

        function set.PulseFrequency_Hz(self, pulseFrequency_Hz)
            self.PulseFrequency_Hz = pulseFrequency_Hz;
            self.UpdateSWaPPower();
        end

        function UpdateSWaPPower(self)
            self.AvgPower_W = 144 .* (self.PulseEnergy_J / 2e-3) .* (self.PulseFrequency_Hz / 50);
            self.PeakPower_W = 589 .* (self.PulseEnergy_J / 2e-3) .* (self.PulseFrequency_Hz / 50);
        end
    end
end