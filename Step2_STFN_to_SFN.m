%% ADIM 2: STFN'DEN SFN'YE DÖNÜŞTÜRME DETAYLI AÇIKLAMASI
% Bu script, Equation 32'deki skor formülünün nasıl uygulandığını gösterir

clear all; close all; clc;

fprintf('\n');
fprintf('╔════════════════════════════════════════════════════════════════════╗\n');
fprintf('║  ADIM 2: STFN → SFN DÖNÜŞTÜRME - DETAYLI AÇIKLAMA                 ║\n');
fprintf('║         Skor Formülü: S(a,b) = μ - ν + π                          ║\n');
fprintf('╚════════════════════════════════════════════════════════════════════╝\n\n');

%% STFN VE SFN TANIMLARI

fprintf('1. STFN (Spherical Triangular Fuzzy Number) - Üçgensel Form\n');
fprintf('   STFN = (a₁, a₂, a₃)ₛ\n\n');

fprintf('2. SFN (Spherical Fuzzy Number) - Sferik Form\n');
fprintf('   SFN = (μ, ν, π)\n');
fprintf('   Kısıt: μ² + ν² + π² ≤ 1\n\n');

fprintf('3. SKOR FORMÜLÜ (Equation 32)\n');
fprintf('   S(SFN) = μ - ν + π\n\n');

%% DILSEL ÖLÇEK ÖRNEĞİ

fprintf('─────────────────────────────────────────────────────────────────────\n');
fprintf('DİLSEL ÖLÇEK VE KARŞILIKLARI\n');
fprintf('─────────────────────────────────────────────────────────────────────\n\n');

linguistic_data = table(...
    {'ES'; 'FS'; 'LS'; 'VLS'}, ...
    {'Equally Significant'; 'Fairly Significant'; 'Less Significant'; 'Very Less Significant'}, ...
    {[1, 1, 1]; [1/3, 1/2, 1/2]; [1/4, 1/3, 1/3]; [1/5, 1/5, 1/5]}, ...
    {[0.76, 0.25, 0.28]; [0.66, 0.35, 0.29]; [0.56, 0.45, 0.30]; [0.46, 0.55, 0.28]}, ...
    'VariableNames', {'Code', 'Linguistic', 'STFN', 'SFN'});

disp(linguistic_data);
fprintf('\n');

%% SKOR HESAPLAMASI ÖRNEĞİ

fprintf('─────────────────────────────────────────────────────────────────────\n');
fprintf('SKOR HESAPLAMASI ÖRNEKLERİ\n');
fprintf('─────────────────────────────────────────────────────────────────────\n\n');

% FS örneği
fprintf('Örnek 1: Fairly Significant (FS)\n');
fprintf('─────────────────────────────────────────────\n');
mu_fs = 0.66;
nu_fs = 0.35;
pi_fs = 0.29;

fprintf('SFN = (μ, ν, π) = (%.2f, %.2f, %.2f)\n', mu_fs, nu_fs, pi_fs);

% Kontrol
sum_squares = mu_fs^2 + nu_fs^2 + pi_fs^2;
fprintf('Validasyon: μ² + ν² + π² = %.4f + %.4f + %.4f = %.4f\n', ...
    mu_fs^2, nu_fs^2, pi_fs^2, sum_squares);
if sum_squares <= 1
    fprintf('✓ Geçerli (≤ 1)\n');
else
    fprintf('✗ Geçersiz (> 1)\n');
end

% Skor
score_fs = mu_fs - nu_fs + pi_fs;
fprintf('\nSkor Hesaplaması:\n');
fprintf('S(FS) = μ - ν + π = %.2f - %.2f + %.2f = %.4f\n\n', mu_fs, nu_fs, pi_fs, score_fs);

% LS örneği
fprintf('Örnek 2: Less Significant (LS)\n');
fprintf('─────────────────────────────────────────────\n');
mu_ls = 0.56;
nu_ls = 0.45;
pi_ls = 0.30;

fprintf('SFN = (μ, ν, π) = (%.2f, %.2f, %.2f)\n', mu_ls, nu_ls, pi_ls);

% Kontrol
sum_squares = mu_ls^2 + nu_ls^2 + pi_ls^2;
fprintf('Validasyon: μ² + ν² + π² = %.4f + %.4f + %.4f = %.4f\n', ...
    mu_ls^2, nu_ls^2, pi_ls^2, sum_squares);
if sum_squares <= 1
    fprintf('✓ Geçerli (≤ 1)\n');
else
    fprintf('✗ Geçersiz (> 1)\n');
end

% Skor
score_ls = mu_ls - nu_ls + pi_ls;
fprintf('\nSkor Hesaplaması:\n');
fprintf('S(LS) = μ - ν + π = %.2f - %.2f + %.2f = %.4f\n\n', mu_ls, nu_ls, pi_ls, score_ls);

% VLS örneği
fprintf('Örnek 3: Very Less Significant (VLS)\n');
fprintf('─────────────────────────────────────────────\n');
mu_vls = 0.46;
nu_vls = 0.55;
pi_vls = 0.28;

fprintf('SFN = (μ, ν, π) = (%.2f, %.2f, %.2f)\n', mu_vls, nu_vls, pi_vls);

% Kontrol
sum_squares = mu_vls^2 + nu_vls^2 + pi_vls^2;
fprintf('Validasyon: μ² + ν² + π² = %.4f + %.4f + %.4f = %.4f\n', ...
    mu_vls^2, nu_vls^2, pi_vls^2, sum_squares);
if sum_squares <= 1
    fprintf('✓ Geçerli (≤ 1)\n');
else
    fprintf('✗ Geçersiz (> 1)\n');
end

% Skor
score_vls = mu_vls - nu_vls + pi_vls;
fprintf('\nSkor Hesaplaması:\n');
fprintf('S(VLS) = μ - ν + π = %.2f - %.2f + %.2f = %.4f\n\n', mu_vls, nu_vls, pi_vls, score_vls);

%% SKOR KARŞILAŞTIRMASI

fprintf('─────────────────────────────────────────────────────────────────────\n');
fprintf('SKOR KARŞILAŞTIRMASI (ÖLÇÜLENDIRME)\n');
fprintf('─────────────────────────────────────────────────────────────────────\n\n');

scores = [score_es; score_fs; score_ls; score_vls];
names = {'ES', 'FS', 'LS', 'VLS'};

fprintf('%-5s | %10s\n', 'Kod', 'Skor');
fprintf('%-5s | %10s\n', '---', '---');
fprintf('%-5s | %10.4f\n', 'ES', score_es);
fprintf('%-5s | %10.4f\n', 'FS', score_fs);
fprintf('%-5s | %10.4f\n', 'LS', score_ls);
fprintf('%-5s | %10.4f\n', 'VLS', score_vls);

fprintf('\nYorumlama:\n');
fprintf('- ES (Equally Significant) en yüksek skora sahiptir\n');
fprintf('- VLS (Very Less Significant) en düşük skora sahiptir\n');
fprintf('- Skor arttıkça önem artar\n\n');

%% VİZÜALİZASYON

figure('Position', [100 100 1400 700]);

% Sıra 1: Skor Karşılaştırması
subplot(2, 3, 1);
bar(1:4, [score_es, score_fs, score_ls, score_vls], 'FaceColor', [0.3 0.6 0.9]);
set(gca, 'XTickLabel', {'ES', 'FS', 'LS', 'VLS'});
ylabel('Skor Değeri');
title('Dilsel Değerlerin Skor Karşılaştırması');
grid on;
ylim([0 0.8]);

% Sıra 1: μ Karşılaştırması
subplot(2, 3, 2);
mu_values = [0.76, 0.66, 0.56, 0.46];
bar(1:4, mu_values, 'FaceColor', [0.9 0.3 0.3]);
set(gca, 'XTickLabel', {'ES', 'FS', 'LS', 'VLS'});
ylabel('Üyelik Derecesi (μ)');
title('Üyelik Derecesi (μ) Karşılaştırması');
grid on;
ylim([0 1]);

% Sıra 1: ν Karşılaştırması
subplot(2, 3, 3);
nu_values = [0.25, 0.35, 0.45, 0.55];
bar(1:4, nu_values, 'FaceColor', [0.3 0.9 0.3]);
set(gca, 'XTickLabel', {'ES', 'FS', 'LS', 'VLS'});
ylabel('Üyelik Olmama Derecesi (ν)');
title('Üyelik Olmama Derecesi (ν) Karşılaştırması');
grid on;
ylim([0 1]);

% Sıra 2: π Karşılaştırması
subplot(2, 3, 4);
pi_values = [0.28, 0.29, 0.30, 0.28];
bar(1:4, pi_values, 'FaceColor', [0.9 0.9 0.3]);
set(gca, 'XTickLabel', {'ES', 'FS', 'LS', 'VLS'});
ylabel('Tereddütlülük Derecesi (π)');
title('Tereddütlülük Derecesi (π) Karşılaştırması');
grid on;
ylim([0 0.4]);

% Sıra 2: SFN 3D Gösterim
subplot(2, 3, 5);
scatter3(mu_values, nu_values, pi_values, 200, [1 2 3 4], 'filled');
xlabel('μ'); ylabel('ν'); zlabel('π');
title('SFN Uzayında Dilsel Değerlerin Konumu');
grid on;
legend('ES', 'FS', 'LS', 'VLS', 'Location', 'best');

% Sıra 2: Skor Pasta
subplot(2, 3, 6);
normalized_scores = [score_es, score_fs, score_ls, score_vls] / sum([score_es, score_fs, score_ls, score_vls]);
pie(normalized_scores, {'ES', 'FS', 'LS', 'VLS'});
title('Skor Yüzde Dağılımı');

sgtitle('SFR-MARCOS: STFN → SFN Dönüştürme Analizi', 'FontSize', 16, 'FontWeight', 'bold');

fprintf('✓ Grafik oluşturuldu.\n\n');
