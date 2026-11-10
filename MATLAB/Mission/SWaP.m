classdef SWaP < handle
    properties
        Size_mm (3, :) {isnumeric};
        Mass_kg (1, 1) {isnumeric};
        AvgPower_W (1, 1) {isnumeric};
        PeakPower_W (1, 1) {isnumeric};
    end

    methods
        function self = SWaP(size_mm, mass_kg, avgPower_W, peakPower_W)
            arguments
                size_mm (3, :) {isnumeric} = [0.0; 0.0; 0.0];
                mass_kg (1, 1) {isnumeric} = 0.0;
                avgPower_W (1, 1) {isnumeric} = 0.0;
                peakPower_W (1, 1) {isnumeric} = 0.0;
            end
            
            self.Size_mm = size_mm;
            self.Mass_kg = mass_kg;
            self.AvgPower_W = avgPower_W;
            
            if (nargin >= 4)
                self.PeakPower_W = peakPower_W;
            else
                self.PeakPower_W = avgPower_W;
            end
        end

        function OutputSWaPSummary(self)
            fprintf("%s SWaP\n", class(self));
            fprintf("Volume: %.0f mm^3\n", sum(prod((self.Size_mm), 1)));
            fprintf("Mass: %.3f kg\n", self.Mass_kg);
            fprintf("Avg. Power: %.3f kg\n", self.AvgPower_W);
            fprintf("Peak Power: %.3f kg\n", self.PeakPower_W);
            fprintf("\n");
        end
    end
end
