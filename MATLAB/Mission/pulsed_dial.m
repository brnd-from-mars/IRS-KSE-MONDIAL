%[text] # Pulsed Dial
%[text] ## Environment and DIAL Wavelength
clear;

bg_radiance = 0.001;  % [W/m^2/nm/sr] -- KSE02, p. 17
albedo = 0.03;  % [sr^-1] -- KSE02, p. 17

XN2O = 0.4E-6;  % [ppm] -- KSE02, p. 17

lambda_ON = 4.56E-6;  % [m] -- KSE02, p. 11

OD_ON = 1.13;  % [-] -- KSE02, p. 11
OD_OFF = 0.38;  % [-] -- KSE02, p. 11

T_ON = exp(-OD_ON) %[output:93ad2bb9]
T_OFF = exp(-OD_OFF) %[output:9e08bf15]

DAOD = OD_ON - OD_OFF %[output:62709317]

t_int = 10;  % [s] -- KSE02, p. 12
%[text] ## DIAL Pulses
laser = PulsedLaser(2e-3, 15e-9, 50);

M = laser.PulseFrequency_Hz .* t_int %[output:3b02bc8c]
%[text] ## Detector
%[text] Currently, HgCdTe ADP by Sun (2024) is being considered.
detector = HgCdTeAPD(0.9, 1.05, 0.5e-15);

N_det = 0.5 * laser.PulseLength_s .* detector.EnergyToPhotoElectrons(detector.NoiseEquivalentPower_W_sqrtHz)^2 %[output:14ab4996]
%[text] ## Orbit, Telescope and Optical System
R = 400e3;  % [m] -- Free parameter

telescope = Telescope(0.8, 220e-6, 0.15, 0.5);
%[text] ## Ambient
N_amb = detector.EnergyToPhotoElectrons(telescope.OpticalEfficiency .* telescope.FilterFWHM_nm .* laser.PulseLength_s .* bg_radiance .* pi .* (telescope.Aperture_m2 ./ R^2) .* (telescope.FOV_rad .* R / 2)^2) %[output:26974d94]
%[text] ## Received Pulse
N_ON = detector.EnergyToPhotoElectrons(laser.PulseEnergy_J .* telescope.OpticalEfficiency .* albedo .* T_ON .* (telescope.Aperture_m2 ./ R^2)) %[output:30cce5b5]
N_OFF = detector.EnergyToPhotoElectrons(laser.PulseEnergy_J .* telescope.OpticalEfficiency .* albedo .* T_OFF .* (telescope.Aperture_m2 ./ R^2)) %[output:99d9b286]

SNR_ON = N_ON ./ sqrt(N_ON + N_amb + N_det) %[output:5d81c07d]
SNR_OFF = N_OFF ./ sqrt(N_OFF + N_amb + N_det) %[output:65803d44]
%[text] ## XN2O Precision
sigma_XN2O = (XN2O ./ (2*DAOD)) .* sqrt((SNR_ON.^(-2) + SNR_OFF.^(-2)) ./ M);
fprintf('sigma_XN2O = %.3f ppb', sigma_XN2O*1e9); %[output:3ec239a0]

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":24.2}
%---
%[output:93ad2bb9]
%   data: {"dataType":"textualVariable","outputData":{"name":"T_ON","value":"0.3230"}}
%---
%[output:9e08bf15]
%   data: {"dataType":"textualVariable","outputData":{"name":"T_OFF","value":"0.6839"}}
%---
%[output:62709317]
%   data: {"dataType":"textualVariable","outputData":{"name":"DAOD","value":"0.7500"}}
%---
%[output:3b02bc8c]
%   data: {"dataType":"textualVariable","outputData":{"name":"M","value":"500"}}
%---
%[output:14ab4996]
%   data: {"dataType":"textualVariable","outputData":{"name":"N_det","value":"0.7259"}}
%---
%[output:26974d94]
%   data: {"dataType":"textualVariable","outputData":{"name":"N_amb","value":"0.6732"}}
%---
%[output:30cce5b5]
%   data: {"dataType":"textualVariable","outputData":{"name":"N_ON","value":"286.0231"}}
%---
%[output:99d9b286]
%   data: {"dataType":"textualVariable","outputData":{"name":"N_OFF","value":"605.5109"}}
%---
%[output:5d81c07d]
%   data: {"dataType":"textualVariable","outputData":{"name":"SNR_ON","value":"16.8710"}}
%---
%[output:65803d44]
%   data: {"dataType":"textualVariable","outputData":{"name":"SNR_OFF","value":"24.5788"}}
%---
%[output:3ec239a0]
%   data: {"dataType":"text","outputData":{"text":"sigma_XN2O = 0.857 ppb","truncated":false}}
%---
