clear;
clc;


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Parameter definition
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
dial_puls_cryo_params = ["tel.oe", "tel.fov", "tel.a", "tel.filt", "laser.energy", "laser.length", "laser.freq", "det.qe", "det.nf", "det.nep", "det.dc", "tint", "range"];
dial_puls_cryo_values = [     0.8,    220e-6,    0.15,        0.5,           2e-3,          15e-9,           50,      0.9,      1.2,   0.2e-15,     50e3,     10,   400e3];
dial_puls_cryo = dictionary(dial_puls_cryo_params, dial_puls_cryo_values);

performance = [];

variation = 0.01;

for i = 0:length(dial_puls_cryo_params)
    if i ~= 0
        dial_puls_cryo_values(i) = dial_puls_cryo_values(i) * (1 - variation);
        dial_puls_cryo = dictionary(dial_puls_cryo_params, dial_puls_cryo_values);
    end

    telescope = Telescope(dial_puls_cryo("tel.oe"), dial_puls_cryo("tel.fov"), dial_puls_cryo("tel.a"), dial_puls_cryo("tel.filt"));
    pulsed_laser = PulsedLaser(dial_puls_cryo("laser.energy"), dial_puls_cryo("laser.length"), dial_puls_cryo("laser.freq"));
    hgcdte_apd = HgCdTeAPD(dial_puls_cryo("det.qe"), dial_puls_cryo("det.nf"), dial_puls_cryo("det.nep"), dial_puls_cryo("det.dc"));
    cryocooler = Cryocooler();

    dial1 = PulsedDIAL(telescope, pulsed_laser, hgcdte_apd, cryocooler);
    p = dial1.CalculatePerformance(dial_puls_cryo("tint"), dial_puls_cryo("range")) * 1e9;
    performance = [performance p];
    % fprintf("%.3f ppb\n\n", p);
    % dial1.OutputSWaPSummary();

    if i ~= 0
        dial_puls_cryo_values(i) = dial_puls_cryo_values(i) / (1 - variation);
        dial_puls_cryo = dictionary(dial_puls_cryo_params, dial_puls_cryo_values);
    end
end

disp(performance);
sensitivity = (performance - performance(1)) / performance(1) / variation;
bar(["baseline", dial_puls_cryo_params], sensitivity*100);
ylim([-110, 110]);