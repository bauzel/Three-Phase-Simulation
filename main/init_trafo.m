clear; clc;

% --- Genel Sistem Değerleri (100 kVA, 10 kV / 400 V, 50 Hz Dağıtım Trafosu) ---
f_nom = 50;                     % Şebeke frekansı (Hz)
S_total = 100e3;                % Toplam 3 faz gücü (VA)
S_1ph = S_total / 3;            % Tek fazlı trafo ünitesi gücü (33.33 kVA)

V1_ll = 10000;                  % Primer hat gerilimi (V rms)
V2_ll = 400;                    % Sekonder hat gerilimi (V rms)

V1_ph = V1_ll / sqrt(3);        % Y bağlı primer faz gerilimi (~5773.5 V)
V2_ph = V2_ll / sqrt(3);        % Y bağlı sekonder faz gerilimi (~230.94 V)

% --- Per-Unit (pu) Sargı ve Çekirdek Parametreleri ---
% Standart 100 kVA dağıtım trafosu kısa devre empedansı ~%4
R1_pu = 0.006;                  % Primer sargı direnci (pu)
L1_pu = 0.019;                  % Primer kaçak endüktansı (pu)
R2_pu = 0.006;                  % Sekonder sargı direnci (pu)
L2_pu = 0.019;                  % Sekonder kaçak endüktansı (pu)
Rm_pu = 200;                    % Çekirdek kayıp direnci (pu)

% --- Non-Lineer Çekirdek Doyma Eğrisi [Akım (pu), Akı (pu)] ---
% Silisli sacın ~1.0-1.15 pu civarında doyuma gitmesini modeller
Sat_Curve = [0      0;
             0.0024 1.0;
             0.015  1.15;
             0.10   1.30;
             0.50   1.45];

% --- Yük Senaryosu (Nominal Yük ve Dengesiz Yük) ---
P_load_nom = 80e3;              % Toplam aktif yük (80 kW, cos(phi)=0.8)
Q_load_nom = 60e3;              % Toplam reaktif yük (60 kVAr)

% Dengesiz yük testi için faz bazlı aktif yükler (A fazı aşırı yüklü)
P_A = 45e3;                     % A fazı (W)
P_B = 15e3;                     % B fazı (W)
P_C = 10e3;                     % C fazı (W)