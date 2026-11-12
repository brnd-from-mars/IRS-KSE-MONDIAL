clear;
clc;


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Component definition
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

apertures = 0.05:0.01:1.00;
telescope = Telescope(0.8, 220e-6, apertures, 0.5);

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

tint = 10;
range = 400e3;

dial1 = PulsedDIAL(telescope, pulsed_laser, hgcdte_apd, cryocooler);
p = dial1.CalculatePerformance(tint, range)*1e9;
% fprintf("Pulsed DIAL w/ Cryocooling Performance: %.3f ppb\n\n", p);
% dial1.OutputSWaPSummary();

dial2 = PulsedDIAL(telescope, pulsed_laser, si_apd, Cryocooler.empty, upconversion_unit);
p = dial2.CalculatePerformance(tint, range)*1e9;
% fprintf("Pulsed DIAL w/ Upconversion Performance: %.3f ppb\n\n", p);
% dial2.OutputSWaPSummary();

% dial3 = ContinuousWaveDIAL(telescope, cw_laser, si_spad, upconversion_unit);
% p = dial3.CalculatePerformance(tint, range)*1e9;
% fprintf("Continuous Wave DIAL w/ Upconversion Performance: %.3f ppb\n\n", p);
% dial3.OutputSWaPSummary();

plot(apertures, p);