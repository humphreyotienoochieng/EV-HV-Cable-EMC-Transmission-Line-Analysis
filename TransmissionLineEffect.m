clear; clc;

% ===== User parameters =====
Z0   = 50;
td   = 20e-9;      % 20 ns
Cload = 1e-6;
Rs   = 0.2;

f = logspace(6, 8.7, 3000);   % 1 MHz to ~500 MHz
w = 2*pi*f;

% EMC band
f1 = 1e6; f2 = 30e6;
band = (f>=f1 & f<=f2);

% Candidate snubbers
Rsn_list = [20 33 50 68 100];
Csn_list = [47e-12 68e-12 100e-12 150e-12 220e-12 330e-12];

% ===== Helper anonymous functions =====
j = 1i;

Zc = @(C) 1./(j*w*C);

par = @(Za,Zb) (Za.*Zb)./(Za+Zb);

Zin_tline = @(ZL) Z0 .* (ZL + j*Z0.*tan(w*td)) ./ (Z0 + j*ZL.*tan(w*td));

Gamma = @(Zin) (Zin - Z0)./(Zin + Z0);

% ===== Baseline (no snubber) =====
ZL0 = Zc(Cload);
Zin0 = Zin_tline(ZL0);
G0 = Gamma(Zin0);

% ===== Sweep =====
results = [];
k = 1;

for Rsn = Rsn_list
    for Csn = Csn_list
        Zsn = Rsn + Zc(Csn);
        ZL  = par(Zc(Cload), Zsn);
        Zin = Zin_tline(ZL);
        G   = Gamma(Zin);

        % Metrics in EMC band
        avgG = mean(abs(G(band)));
        maxG = max(abs(G(band)));

        % Optional: "overloading" penalty above 100 MHz
        hf = (f>=100e6);
        hfLoad = mean(1./abs(Zsn(hf))); % proxy for how hard you load HF
        score = avgG + 0.2*maxG + 0.05*hfLoad;  % tune weights if desired

        results(k,:) = [Rsn, Csn, avgG, maxG, score];
        k = k+1;
    end
end

% Sort by score (lower is better)
results = sortrows(results, 5);

% Display top 5
disp("Top 5 snubber candidates (Rsn, Csn, avg|G|, max|G|, score):");
disp(results(1:5,:));

bestR = results(1,1);
bestC = results(1,2);

% ===== Plot baseline vs best =====
Zsn_best = bestR + Zc(bestC);
ZL_best = par(Zc(Cload), Zsn_best);
Zin_best = Zin_tline(ZL_best);
G_best = Gamma(Zin_best);

figure; semilogx(f, 20*log10(abs(G0)), f, 20*log10(abs(G_best)));
grid on; xlabel('Frequency (Hz)'); ylabel('|Γ_in| (dB)');
legend('No snubber','Best snubber');
xlim([1e6 5e8]);

figure; semilogx(f, angle(G0)*180/pi, f, angle(G_best)*180/pi);
grid on; xlabel('Frequency (Hz)'); ylabel('∠Γ_in (deg)');
legend('No snubber','Best snubber');
xlim([1e6 5e8]);
