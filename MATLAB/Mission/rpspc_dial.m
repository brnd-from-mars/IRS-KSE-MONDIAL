%[text] # RPSPC Dial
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

T_ON = exp(-OD_ON) %[output:4999acd4]
T_OFF = exp(-OD_OFF) %[output:458a0bd6]

DAOD = OD_ON - OD_OFF %[output:6706cc76]
%[text] ## DIAL Pulses
t_int = 10;  % [s] -- KSE02, p. 12

P_ON = 2;  % [W] -- KSE18, p. 18
P_OFF = 2;  % [W] -- KSE18, p. 18

% m = t_int ./ (2 .* t_C)
%[text] ## Detector
det_QE = 0.05;  % [-] -- 50 % for SPAD, 10 % for Upconversion
det_NF = 1.00  % [-] -- Guess %[output:5c4faab5]
% det_NEP = 0;  % [W/sqrt(Hz)] -- N/A
det_DC = 10  % [counts/s] -- PicoQuant %[output:4e10682f]

energy2phe = det_QE .* lambda_ON ./ (h * c * det_NF) %[output:13234cf2]

mN_det = (t_int/2) .* det_DC %[output:9fe942be]
%[text] ## Orbit, Telescope and Optical System
R = 400E3;  % [km] -- Free parameter

tele_OE = 0.8;  % [-] -- Depends on telescope technology
tele_FOV = 0.220E-3;  % [rad] -- Free parameter
tele_A = 0.15;  % [m^2] -- Free parameter
% tele_A = 0.1:0.01:1.0;  % [m^2] -- Free parameter

filter_FWHM = 3;  % [nm] -- Free parameter, Depends on filter technology, 0.1 nm narrow-band filter after upconversion
%[text] ## Ambient
mN_amb = (t_int/2) .* tele_OE .* filter_FWHM .* bg_radiance .* pi .* (tele_A ./ R^2) .* (tele_FOV .* R / 2)^2 .* energy2phe %[output:9f388cbf]
%[text] ## Received Pulse
N_ON = P_ON .* t_int .* tele_OE .* albedo .* T_ON .* tele_A ./ R^2 .* energy2phe %[output:70bd986c]
N_OFF = P_OFF .* t_int .* tele_OE .* albedo .* T_OFF .* tele_A ./ R^2 .* energy2phe %[output:428815e6]

SNR_ON = N_ON ./ (sqrt(2)*sqrt(N_ON + N_OFF + mN_amb + mN_det)) %[output:9ad4bbb5]
SNR_OFF = N_OFF ./ (sqrt(2)*sqrt(N_ON + N_OFF + mN_amb + mN_det)) %[output:712665ba]
%[text] ## XN2O Precision
sigma_XN2O = (XN2O ./ (2*DAOD)) .* sqrt(SNR_ON.^(-2) + SNR_OFF.^(-2));
fprintf('sigma_XN2O = %.3f ppb', sigma_XN2O*1E9); %[output:758a3df7]

% plot(tele_A, sigma_XN2O*1E9);

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"onright","rightPanelPercent":27.9}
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
%[output:5c4faab5]
%   data: {"dataType":"textualVariable","outputData":{"name":"det_NF","value":"1"}}
%---
%[output:4e10682f]
%   data: {"dataType":"textualVariable","outputData":{"name":"det_DC","value":"10"}}
%---
%[output:13234cf2]
%   data: {"dataType":"textualVariable","outputData":{"name":"energy2phe","value":"1.1478e+18"}}
%---
%[output:9fe942be]
%   data: {"dataType":"textualVariable","outputData":{"name":"mN_det","value":"50"}}
%---
%[output:9f388cbf]
%   data: {"dataType":"textualVariable","outputData":{"name":"mN_amb","value":"7.8535e+07"}}
%---
%[output:70bd986c]
%   data: {"dataType":"textualVariable","outputData":{"name":"N_ON","value":"1.6685e+05"}}
%---
%[output:428815e6]
%   data: {"dataType":"textualVariable","outputData":{"name":"N_OFF","value":"3.5321e+05"}}
%---
%[output:9ad4bbb5]
%   data: {"dataType":"textualVariable","outputData":{"name":"SNR_ON","value":"13.2690"}}
%---
%[output:712665ba]
%   data: {"dataType":"textualVariable","outputData":{"name":"SNR_OFF","value":"28.0904"}}
%---
%[output:758a3df7]
%   data: {"dataType":"text","outputData":{"text":"sigma_XN2O = 22.226 ppb","truncated":false}}
%---
