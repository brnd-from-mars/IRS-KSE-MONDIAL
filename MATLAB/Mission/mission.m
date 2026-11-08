clear;
clc;

pulsed_laser = PulsedLaser(2e-3, 15e-9, 50);
disp(pulsed_laser);

cw_laser = ContinuousWaveLaser(2);
disp(cw_laser);