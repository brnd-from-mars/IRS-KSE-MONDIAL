clear;
clc;


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Component definition
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
telescope = Telescope(0.8, 0.22e-3, 0.15, 0.5);

pulsed_laser = PulsedLaser(2e-3, 15e-9, 50);
cw_laser = ContinuousWaveLaser(2);

hgcdte_apd = HgCdTeAPD(0.9, 1.05, 0.5e-15);
si_apd = SiAPD(0.5, 1.05, 0.5e-15);
si_spad = SiSPAD(0.5, 1, 10);

cryocooler = Cryocooler();

upconversion_unit = UpconversionUnit(0.1);


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% System assembly
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

dial1 = PulsedDIAL(telescope, pulsed_laser, hgcdte_apd, cryocooler);
fprintf("Pulsed DIAL w/ Crypcooling Performance: %.3f bbp\n\n", dial1.CalculatePerformance(10, 400e3)*1e9);
dial1.Telescope.OutputSWaPSummary();
dial1.Laser.OutputSWaPSummary();
dial1.Detector.OutputSWaPSummary();
dial1.Cryocooler.OutputSWaPSummary();
fprintf("\n\n\n");

dial2 = PulsedDIAL(telescope, pulsed_laser, si_apd, Cryocooler.empty, upconversion_unit);
fprintf("Pulsed DIAL w/ Upconversion Performance: %.3f bbp\n\n", dial2.CalculatePerformance(10, 400e3)*1e9);
dial2.Telescope.OutputSWaPSummary();
dial2.Laser.OutputSWaPSummary();
dial2.Detector.OutputSWaPSummary();
dial2.UpconversionUnit.OutputSWaPSummary();
fprintf("\n\n\n");

dial3 = ContinuousWaveDIAL(telescope, cw_laser, si_spad, upconversion_unit);
fprintf("Continuous Wave DIAL Performance: %.3f bbp\n\n", dial3.CalculatePerformance(10, 400e3)*1e9);
dial3.Telescope.OutputSWaPSummary();
dial3.Laser.OutputSWaPSummary();
dial3.Detector.OutputSWaPSummary();
dial3.UpconversionUnit.OutputSWaPSummary();
% fprintf("\n\n\n");