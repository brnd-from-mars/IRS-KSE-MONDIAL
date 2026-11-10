%[text] # RPSPC Dial
%[text] ## Environment and DIAL Wavelength
clear;

bg_radiance = 0.001;  % [W/m^2/nm/sr] -- KSE02, p. 17
albedo = 0.03;  % [sr^-1] -- KSE02, p. 17

XN2O = 0.4E-6;  % [ppm] -- KSE02, p. 17

lambda_ON = 4.56E-6;  % [m] -- KSE02, p. 11

OD_ON = 1.13;  % [-] -- KSE02, p. 11
OD_OFF = 0.38;  % [-] -- KSE02, p. 11

T_ON = exp(-OD_ON) %[output:4999acd4]
T_OFF = exp(-OD_OFF) %[output:458a0bd6]

DAOD = OD_ON - OD_OFF %[output:6706cc76]
%[text] ## DIAL Pulses
t_int = 10;  % [s] -- KSE02, p. 12

laser = ContinuousWaveLaser(2);
%[text] ## Detector
detector = SiSPAD(0.5, 1.0, 10);

upc_QE = 0.1;

mN_det = 0.5 * t_int .* detector.DarkCurrent_cnt_s %[output:0761c665]
%[text] ## Orbit, Telescope and Optical System
R = 400E3;  % [km] -- Free parameter

telescope = Telescope(0.8, 220e-6, 0.15, 0.5);
%[text] ## Ambient
mN_amb = detector.EnergyToPhotoElectrons(0.5 * t_int .* telescope.OpticalEfficiency .* telescope.FilterFWHM_nm .* upc_QE .* bg_radiance .* pi .* (telescope.Aperture_m2 ./ R^2) .* (telescope.FOV_rad .* R / 2)^2) %[output:6fa5f6e5]
%[text] ## Received Pulse
N_ON = detector.EnergyToPhotoElectrons(laser.Power_W .* t_int .* telescope.OpticalEfficiency .* upc_QE .* albedo .* T_ON .* telescope.Aperture_m2 ./ R^2) %[output:9974b6f2]
N_OFF = detector.EnergyToPhotoElectrons(laser.Power_W .* t_int .* telescope.OpticalEfficiency .* upc_QE .* albedo .* T_OFF .* telescope.Aperture_m2 ./ R^2) %[output:934f8363]

SNR_ON = N_ON ./ (sqrt(2)*sqrt(N_ON + N_OFF + mN_amb + mN_det)) %[output:631ef00d]
SNR_OFF = N_OFF ./ (sqrt(2)*sqrt(N_ON + N_OFF + mN_amb + mN_det)) %[output:1af1490d]
%[text] ## XN2O Precision
sigma_XN2O = (XN2O ./ (2*DAOD)) .* sqrt(SNR_ON.^(-2) + SNR_OFF.^(-2));
fprintf('sigma_XN2O = %.3f ppb', sigma_XN2O*1e9); %[output:65089720]

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":29.4}
%---
%[output:4999acd4]
%   data: {"dataType":"textualVariable","outputData":{"name":"T_ON","value":"0.3230"}}
%---
%[output:458a0bd6]
%   data: {"dataType":"textualVariable","outputData":{"name":"T_OFF","value":"0.6839"}}
%---
%[output:6706cc76]
%   data: {"dataType":"textualVariable","outputData":{"name":"DAOD","value":"0.7500"}}
%---
%[output:0761c665]
%   data: {"dataType":"textualVariable","outputData":{"name":"mN_det","value":"50"}}
%---
%[output:6fa5f6e5]
%   data: {"dataType":"textualVariable","outputData":{"name":"mN_amb","value":"2.4743e+06"}}
%---
%[output:9974b6f2]
%   data: {"dataType":"textualVariable","outputData":{"name":"N_ON","value":"3.1540e+04"}}
%---
%[output:934f8363]
%   data: {"dataType":"textualVariable","outputData":{"name":"N_OFF","value":"6.6770e+04"}}
%---
%[output:631ef00d]
%   data: {"dataType":"textualVariable","outputData":{"name":"SNR_ON","value":"13.9044"}}
%---
%[output:1af1490d]
%   data: {"dataType":"textualVariable","outputData":{"name":"SNR_OFF","value":"29.4356"}}
%---
%[output:65089720]
%   data: {"dataType":"text","outputData":{"text":"sigma_XN2O = 21.211 ppb","truncated":false}}
%---
