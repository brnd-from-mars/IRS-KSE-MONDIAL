classdef Telescope < SWaP & handle
    properties
        OpticalEfficiency {isnumeric};
        FOV_rad {isnumeric};
        Aperture_m2 {isnumeric};
        FilterFWHM_nm {isnumeric};
    end

    methods
        function self = Telescope(opticalEfficiency, fov_rad, aperture_m2, filterFWHM_nm)
            arguments
                opticalEfficiency {isnumeric} = 0.8;
                fov_rad {isnumeric} = 220e-6;
                aperture_m2 {isnumeric} = 0.15;
                filterFWHM_nm {isnumeric} = 0.5;
            end

            self = self@SWaP([0 0 0]', 0, 0, 0);

            self.OpticalEfficiency = clip(opticalEfficiency, 0, 1);
            self.FOV_rad = fov_rad;
            self.Aperture_m2 = aperture_m2;
            self.FilterFWHM_nm = filterFWHM_nm;
        end
    end
end