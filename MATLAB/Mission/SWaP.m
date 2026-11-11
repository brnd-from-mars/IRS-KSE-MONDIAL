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

            self.SetSWaP(size_mm, mass_kg, avgPower_W, peakPower_W);
        end

        function SetSWaP(self, size_mm, mass_kg, avgPower_W, peakPower_W)
            arguments
                self
                size_mm (3, :) {isnumeric} = [0.0; 0.0; 0.0];
                mass_kg (1, 1) {isnumeric} = 0.0;
                avgPower_W (1, 1) {isnumeric} = 0.0;
                peakPower_W (1, 1) {isnumeric} = 0.0;
            end

            self.Size_mm = size_mm;
            self.Mass_kg = mass_kg;
            self.AvgPower_W = avgPower_W;

            if (nargin >= 5)
                self.PeakPower_W = peakPower_W;
            else
                self.PeakPower_W = avgPower_W;
            end
        end

        function UpdateSWaPCollection(self)
            self.Size_mm = [];
            self.Mass_kg = 0.0;
            self.AvgPower_W = 0.0;
            self.PeakPower_W = 0.0;

            attributes = properties(self);
            for i = 1:length(attributes)
                property = self.(attributes{i});
                if and(isa(property, 'SWaP'), ~isempty(property))
                    if any(property.Size_mm)
                        self.Size_mm = [self.Size_mm property.Size_mm];
                    end
                    self.Mass_kg = self.Mass_kg + property.Mass_kg;
                    self.AvgPower_W = self.AvgPower_W + property.AvgPower_W;
                    self.PeakPower_W = self.PeakPower_W + property.PeakPower_W;
                end
            end
        end

        function OutputSWaPSummary(self)
            fprintf("%s SWaP\n", class(self));
            fprintf("    Volume: %.3f l\n", sum(prod((self.Size_mm*1e-2), 1)));
            fprintf("      Mass: %.3f kg\n", self.Mass_kg);
            fprintf("Avg. Power: %.1f W\n", self.AvgPower_W);
            fprintf("Peak Power: %.1f W\n", self.PeakPower_W);
            fprintf("\n");
        end
    end
end
