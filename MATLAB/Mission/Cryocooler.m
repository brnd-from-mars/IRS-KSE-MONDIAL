classdef Cryocooler < SWaP & handle
    properties
    end

    methods
        function self = Cryocooler()
            arguments
            end

            self = self@SWaP([110 110 55]', 1.2, 8, 8);
        end
    end
end