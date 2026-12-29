clear;
clc;
close all;


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Component definition
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

aperture = 0.30;

% aperture = 0.1:0.01:1.0;
telescope = Telescope(0.8, 220e-6, aperture, 0.5);

pulsed_laser = PulsedLaser(2e-3, 15e-9, 50);
cw_laser = ContinuousWaveLaser(2);

hgcdte_apd = HgCdTeAPD(0.9, 1.2, 0.2e-15, 50e3);
si_apd = SiAPD(0.65, 4.0, 15e-15, 6e9);
si_spad = SiSPAD(0.15, 1.0, 0.025e-15, 50);

cryocooler = Cryocooler();

upconversion_unit = UpconversionUnit(0.1);


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% System assembly
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% tint = 0.0001:0.01:20;
tint = 10;

% range = 250e3:10e3:1000e3;
range = 500e3;

dial1 = PulsedDIAL(telescope, pulsed_laser, hgcdte_apd, cryocooler);
p = dial1.CalculatePerformance(tint, range)*1e9;
fprintf("Pulsed DIAL w/ Cryocooling Performance: %.3f ppb\n\n", p);
dial1.OutputSWaPSummary();

% dial2 = PulsedDIAL(telescope, pulsed_laser, si_apd, Cryocooler.empty, upconversion_unit);
% p = dial2.CalculatePerformance(tint, range)*1e9;
% fprintf("Pulsed DIAL w/ Upconversion Performance: %.3f ppb\n\n", p);
% dial2.OutputSWaPSummary();
% 
% dial3 = ContinuousWaveDIAL(telescope, cw_laser, si_spad, upconversion_unit);
% p = dial3.CalculatePerformance(tint, range)*1e9;
% fprintf("Continuous Wave DIAL w/ Upconversion Performance: %.3f ppb\n\n", p);
% dial3.OutputSWaPSummary();


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Plots
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

rgb = @(hex) reshape(sscanf(hex, '%2x'), 1, []) / 255;

C.primary   = rgb('047857');
C.secondary = rgb('0A2540');
C.alert     = rgb('EF4444');
C.text      = rgb('044D37');
C.bg        = rgb('E4F2EB');
C.order     = [C.secondary; C.alert];

% Apply defaults to this figure only.
fig = figure('Color', C.bg);

set(fig, ...
    'DefaultAxesColorOrder',      C.order, ...
    'DefaultAxesColor',           C.bg, ...
    'DefaultAxesXColor',          C.primary, ...
    'DefaultAxesYColor',          C.primary, ...
    'DefaultTextColor',           C.text, ...
    'DefaultLegendTextColor',     C.text, ...
    'DefaultAxesFontSize',        11, ...
    'DefaultAxesTitleFontWeight', 'bold', ...
    'DefaultAxesLineWidth',       0.8, ...
    'DefaultLineLineWidth',       2.0, ...
    'DefaultAxesBox',             'off', ...
    'DefaultAxesTickDir',         'out', ...
    'DefaultAxesYGrid',           'on', ...
    'DefaultAxesGridColor',       C.text, ...
    'DefaultAxesGridAlpha',       0.15);

ax = axes('Parent', fig);

% plot(aperture, p, "LineWidth", 3.0);
% xlabel("Aperture [m^2]", "FontWeight", "bold");
% ylabel("\sigma_{XN_2O} [ppb]", "FontWeight", "bold");
% xlim([0, 1]);
% ylim([0, 1.1]);
% grid on;


% plot(range, p, "LineWidth", 3.0);
% xlabel("Range [m]", "FontWeight", "bold");
% ylabel("\sigma_{XN_2O} [ppb]", "FontWeight", "bold");
% xlim([0e3, 1000e3]);
% ylim([0, 2.4]);
% grid on;


% plot(tint, p, "LineWidth", 3.0);
% xlabel("Integration Time [s]", "FontWeight", "bold");
% ylabel("\sigma_{XN_2O} [ppb]", "FontWeight", "bold");
% xlim([0, 20]);
% ylim([0, 2.4]);
% grid on;