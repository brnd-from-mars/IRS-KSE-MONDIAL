clear;
clc;

pulsed_laser = PulsedLaser(2e-3, 15e-9, 50);

cw_laser = ContinuousWaveLaser(2);

telescope = Telescope(0.8, 0.22e-3, 0.15, 0.5);

si_spad = SiSPAD(0.5, 1, 10);

dial = DIAL(pulsed_laser, si_spad, telescope);
