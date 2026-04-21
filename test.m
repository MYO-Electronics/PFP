

time = 15001:26500;
x = emg(:,time); %signal selection
param.auto = 1; %Manual decomposition or automatic decomposition
param.fs=2048; %Sampling rate
param.dc =2; %delay factor
param.df = 2; %delay factor
param.wavelength = 62; %MUAP wave length
param.peelnum = 4; %peel-off rounds

[Spike,wave_form,residual] = PFP(x,[],param);%s: spike train wave_form: MUAP 2D waveforms
%residual: residual signal after peel-off
