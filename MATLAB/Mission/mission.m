clear;
clc;

pulsed_laser = PulsedLaser(2e-3, 15e-9, 50);
cw_laser = ContinuousWaveLaser(2);

hgcdte_apd = HgCdTeAPD(0.9, 1.05, 0.5e-15);
si_spad = SiSPAD(0.5, 1, 10);

telescope = Telescope(0.8, 0.22e-3, 0.15, 0.5);

dial = PulsedDIAL(pulsed_laser, hgcdte_apd, telescope);
fprintf("Pulsed DIAL Performance: %.3f bbp\n", dial.CalculatePerformance(10, 400e3)*1e9);
fprintf("\n");
dial.Laser.OutputSWaPSummary();
dial.Detector.OutputSWaPSummary();
dial.Telescope.OutputSWaPSummary();

fprintf("\n");
fprintf("\n");
fprintf("\n");

dial = ContinuousWaveDIAL(cw_laser, si_spad, telescope);
fprintf("CW DIAL Performance: %.3f bbp\n", dial.CalculatePerformance(10, 400e3)*1e9);
fprintf("\n");
dial.Laser.OutputSWaPSummary();
dial.Detector.OutputSWaPSummary();
dial.Telescope.OutputSWaPSummary();