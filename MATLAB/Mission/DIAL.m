classdef DIAL < SWaP & handle
    properties
        Type LaserType;
        Telescope Telescope;
        Laser Laser;
        Detector Detector;
        Cryocooler Cryocooler = Cryocooler.empty;
        UpconversionUnit UpconversionUnit = UpconversionUnit.empty;
    end

    properties (Constant, Access = protected)
        BackgroundRadiance = 0.001;  % [W/m^2/nm/sr]
        Albedo = 0.03;  % [1/sr]
        XN2O = 0.4e-6;  % [-]
        OnlineOpticalDensity = 1.13;  % [-]
        OfflineOpticalDensity = 0.38;  % [-]
        OnlineTransmissivity = exp(-DIAL.OnlineOpticalDensity);  % [-]
        OfflineTransmissivity = exp(-DIAL.OfflineOpticalDensity);  % [-]
        DAOD = DIAL.OnlineOpticalDensity - DIAL.OfflineOpticalDensity;  % [-]
    end

    methods
        function self = DIAL(telescope, laser, detector, cryocooler, upconversionUnit)
            arguments
                telescope Telescope;
                laser Laser;
                detector Detector;
                cryocooler Cryocooler = Cryocooler.empty;
                upconversionUnit UpconversionUnit = UpconversionUnit.empty;
            end

            if laser.Type == LaserType.Pulsed
                if detector.Type == DetectorType.SiSPAD
                    error('DIAL:InvalidCombination', 'A pulsed laser must not be combined with an Si SPAD.');
                end
                if ~xor(detector.Type == DetectorType.HgCdTeAPD, isempty(cryocooler))
                    error('DIAL:InvalidCombination', 'Only a HgCdTeAPD must be combined with a cryocooler.');
                end
                if ~xor(detector.Type == DetectorType.SiAPD, isempty(upconversionUnit))
                    error('DIAL:InvalidCombination', 'Only a Si detector must be combined with an upconversion unit');
                end
            end

            if laser.Type == LaserType.ContinousWave
                if ismember(detector.Type, [DetectorType.HgCdTeAPD, DetectorType.SiAPD])
                    error('DIAL:InvalidCombination', 'A continuous wave laser must not be combined with an HgCdTe APD or Si APD.');
                end
                if ~isempty(cryocooler)
                    error('DIAL:InvalidCombination', 'A continuous wave laser must not be combined with a cryocooler.');
                end
                if isempty(upconversionUnit)
                    error('DIAL:InvalidCombination', 'A continuous wave laser must be combined with an upconversion unit.');
                end
            end

            self.Type = laser.Type;
            self.Telescope = telescope;
            self.Laser = laser;
            self.Detector = detector;
            self.Cryocooler = cryocooler;
            self.UpconversionUnit = upconversionUnit;

            self.UpdateSWaPCollection();
        end

        function phe = EnergyToPhotoElectrons(self, energy_J)
            if isempty(self.UpconversionUnit)
                phe = self.Detector.EnergyToPhotoElectrons(energy_J);
            else
                phe = self.Detector.EnergyToPhotoElectrons(self.UpconversionUnit.QuantumEfficiency .* energy_J);
            end
        end

        function sigma = CalculatePerformance(~, ~, ~)
            sigma = 0;
        end
    end
end