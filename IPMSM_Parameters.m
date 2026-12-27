clc
clear

% Simulation Configuration
StopTime  = 5; % [s] Stop Time of Simulation
SamplingTime = 1e-6;

% Motor Parameters
Vdc  = 300;         % DC voltage
P    = 8;           % Pole number
Ld   = 0.00016908;  % d-axis inductance
Lq   = 0.00046043;  % q-axis inductance
Rs   = 0.01063;     % resistance
Phia = 0.081448;    % permanent magnet flux linkage
J    = 0.0005586;   % moment of inertia
B    = 0.01;         % friction cofficient

% Current Controller % 과도가 감지되어 수정
FrequencyCC = 0.03*10000; %제어 알고리즘이 구동하는 구동 주파수
WCC         = 2* pi * FrequencyCC; %각속도
KpCd        = Ld * WCC;
KiCd        = Rs * WCC;
KaCd        = 1./KpCd;
KpCq        = Lq * WCC;
KiCq        = Rs * WCC;
KaCq        = 1./KpCq;
PeriodCC = 1e-4;

% Speed Controller
PeriodSC = 5*PeriodCC;
KpSC     = 0.6;
KiSC     = 5;
KaSC     = 1/KpSC;
IaLimit  = 200;

%Resolver Parameters
ResolutionRSV = 4096;

% Current Transducer : Current to Voltage
inCTMin     = -500;
inCTMax     = 500;
outCTMin    = 0;
outCTMax    = 5;
inCTDelta   = inCTMax - inCTMin;
outCTDelta  = outCTMax - outCTMin;

% ADC Converter : Voltage to Digital

ResolutionADC = 4096;
inADCMin     = 0;
inADCMax     = 5;
outADCMin    = 0;
outADcMax    = ResolutionADC;
inADCDelta   = inADCMax - inADCMin;
outADCDelta  = outADcMax - outADCMin;
