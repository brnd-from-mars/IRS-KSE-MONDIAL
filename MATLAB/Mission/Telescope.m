classdef Telescope < SWaP & handle
    properties
        OpticalEfficiency (1, 1) {isnumeric};
        FOV_rad (1, 1) {isnumeric};
        Aperture_m2 (1, 1) {isnumeric};
        FilterFWHM_nm (1, 1) {isnumeric};
    end

    methods
        function self = Telescope(opticalEfficiency, fov_rad, aperture_m2, filterFWHM_nm)
            arguments
                opticalEfficiency (1, 1) {isnumeric} = 0.8;
                fov_rad (1, 1) {isnumeric} = 220e-6;
                aperture_m2 (1, 1) {isnumeric} = 0.15;
                filterFWHM_nm (1, 1) {isnumeric} = 0.5;
            end

            self = self@SWaP([0 0 0]', 0, 0, 0);

            self.OpticalEfficiency = clip(opticalEfficiency, 0, 1);
            self.FOV_rad = fov_rad;
            self.Aperture_m2 = aperture_m2;
            self.FilterFWHM_nm = filterFWHM_nm;
        end
    end
end