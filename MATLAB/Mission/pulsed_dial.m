%[text] # Pulsed Dial
%[text] ## Constants
h = 6.62607015E-34;  % [Js]
c = 299792458;  % [m/s]
%[text] ## Environment and DIAL Wavelength
bg_radiance = 0.001;  % [W/m^2/nm/sr] -- KSE02, p. 17
albedo = 0.03;  % [sr^-1] -- KSE02, p. 17

XN2O = 0.4E-6;  % [ppm] -- KSE02, p. 17

lambda_ON = 4.56E-6;  % [m] -- KSE02, p. 11

OD_ON = 1.13;  % [-] -- KSE02, p. 11
OD_OFF = 0.38;  % [-] -- KSE02, p. 11

T_ON = exp(-OD_ON) %[output:93ad2bb9]
T_OFF = exp(-OD_OFF) %[output:9e08bf15]

DAOD = OD_ON - OD_OFF %[output:62709317]
%[text] ## DIAL Pulses
t_int = 10;  % [s] -- KSE02, p. 12

f_pul = 50;  % [Hz] -- KSE02, p. 16
t_pul = 15E-9;  % [s] -- KSE02, p. 16

E_ON = 2E-3;  % [J] -- KSE02, p. 16
E_OFF = 2E-3;  % [J] -- KSE02, p. 16

M = f_pul .* t_int %[output:3b02bc8c]
%[text] ## Detector
%[text] Currently, HgCdTe ADP by Sun (2024) is being considered.
det_QE = 0.9;  % [-] -- Sun2024, p. 10
det_NF = 1.05;  % [-] -- Sun2024, p. 10
det_NEP = 0.5E-15;  % [W/sqrt(Hz)] -- Sun2024, p. 10

energy2phe = det_QE .* lambda_ON ./ (h * c * det_NF) %[output:14ab4996]

N_det = (t_pul/2) .* (energy2phe .* det_NEP)^2 %[output:26974d94]
%[text] ## Orbit, Telescope and Optical System
R = 400E3;  % [km] -- Free parameter

tele_OE = 0.8;  % [-] -- Depends on telescope technology
tele_FOV = 0.220E-3;  % [rad] -- Free parameter
tele_A = 0.15;  % [m^2] -- Free parameter
% tele_A = 0.1:0.01:1.0;  % [m^2] -- Free parameter

filter_FWHM = 0.5;  % [nm] -- Free parameter, Depends on filter technology, Ehret2008
%[text] ## Ambient
N_amb = tele_OE .* filter_FWHM .* t_pul .* bg_radiance .* pi .* (tele_A ./ R^2) .* (tele_FOV .* R / 2)^2 .* energy2phe %[output:30cce5b5]
%[text] ## Received Pulse
N_ON = E_ON .* tele_OE .* albedo .* T_ON .* (tele_A ./ R^2) .* energy2phe %[output:99d9b286]
N_OFF = E_OFF .* tele_OE .* albedo .* T_OFF .* (tele_A ./ R^2) .* energy2phe %[output:5d81c07d]

SNR_ON = N_ON ./ sqrt(N_ON + N_amb + N_det) %[output:65803d44]
SNR_OFF = N_OFF ./ sqrt(N_OFF + N_amb + N_det) %[output:8efceea0]
%[text] ## XN2O Precision
sigma_XN2O = (XN2O ./ (2*DAOD)) .* sqrt((SNR_ON.^(-2) + SNR_OFF.^(-2)) ./ M);
fprintf('sigma_XN2O = %.3f ppb', sigma_XN2O*1e9); %[output:604c5896]

% plot(tele_A, sigma_XN2O*1e9);

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":10.3}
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
%   data: {"dataType":"textualVariable","outputData":{"name":"energy2phe","value":"1.9676e+19"}}
%---
%[output:26974d94]
%   data: {"dataType":"textualVariable","outputData":{"name":"N_det","value":"0.7259"}}
%---
%[output:30cce5b5]
%   data: {"dataType":"textualVariable","outputData":{"name":"N_amb","value":"0.6732"}}
%---
%[output:99d9b286]
%   data: {"dataType":"textualVariable","outputData":{"name":"N_ON","value":"286.0231"}}
%---
%[output:5d81c07d]
%   data: {"dataType":"textualVariable","outputData":{"name":"N_OFF","value":"605.5109"}}
%---
%[output:65803d44]
%   data: {"dataType":"textualVariable","outputData":{"name":"SNR_ON","value":"16.8710"}}
%---
%[output:8efceea0]
%   data: {"dataType":"textualVariable","outputData":{"name":"SNR_OFF","value":"24.5788"}}
%---
%[output:604c5896]
%   data: {"dataType":"text","outputData":{"text":"sigma_XN2O = 0.857 ppb","truncated":false}}
%---
