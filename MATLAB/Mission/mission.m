clear;
clc;


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Component definition
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
telescope = Telescope(0.8, 220e-6, 0.15, 0.5);

pulsed_laser = PulsedLaser(2e-3, 15e-9, 50);
cw_laser = ContinuousWaveLaser(2);

hgcdte_apd = HgCdTeAPD(0.9, 1.2, 0.2e-15, 50e3);
si_apd = SiAPD(0.75, 5.0, 0.5e-15, 6e9);
si_spad = SiSPAD(0.5, 1.0, 0.025e-15, 50);

cryocooler = Cryocooler();

upconversion_unit = UpconversionUnit(0.1);


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% System assembly
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

dial1 = PulsedDIAL(telescope, pulsed_laser, hgcdte_apd, cryocooler);
fprintf("Pulsed DIAL w/ Crypcooling Performance: %.3f ppb\n\n", dial1.CalculatePerformance(10, 400e3)*1e9);
%dial1.OutputSWaPSummary();

dial2 = PulsedDIAL(telescope, pulsed_laser, si_apd, Cryocooler.empty, upconversion_unit);
fprintf("Pulsed DIAL w/ Upconversion Performance: %.3f ppb\n\n", dial2.CalculatePerformance(10, 400e3)*1e9);
%dial2.OutputSWaPSummary();

dial3 = ContinuousWaveDIAL(telescope, cw_laser, si_spad, upconversion_unit);
fprintf("Continuous Wave DIAL w/ Upconversion Performance: %.3f ppb\n\n", dial3.CalculatePerformance(10, 400e3)*1e9);
%dial3.OutputSWaPSummary();
