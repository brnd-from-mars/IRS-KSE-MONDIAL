classdef UpconversionUnit < SWaP & handle
    properties
        QuantumEfficiency {isnumeric} = 0.0;
    end

    methods
        function self = UpconversionUnit(quantumEfficiency)
            arguments
                quantumEfficiency {isnumeric} = 0.1;
            end

            self = self@SWaP([200 200 100; ...
                               40  40  20]', 1.05, 81, 81);

            self.QuantumEfficiency = clip(quantumEfficiency, 0, 1);
        end
    end
end