classdef Cryocooler < SWaP & handle
    properties
    end

    methods
        function self = Cryocooler()
            arguments
            end

            self = self@SWaP([0 0 0]', 0, 0, 0);
        end
    end
end