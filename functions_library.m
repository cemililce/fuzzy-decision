function functions_library()
% UTILITY FUNCTIONS - SFR-MARCOS İçin Yardımcı Fonksiyonlar

end

%% SKOR HESAPLA
function score = calculate_score(mu, nu, pi)
% Equation 32'deki skor formülünü hesaplar
% Score = μ - ν + π

score = mu - nu + pi;
end

%% SFN VALIDASYONU
function is_valid = validate_SFN(mu, nu, pi)
% μ² + ν² + π² ≤ 1 koşulunu kontrol eder

sum_squares = mu^2 + nu^2 + pi^2;
is_valid = sum_squares <= 1.0001; % Sayısal hata toleransı

end

%% ORTALAMAyıl HESAPLA (AGREGASYON)
function [avg_mu, avg_nu, avg_pi] = aggregate_SFN_values(mu_array, nu_array, pi_array)
% Çoklu karar vericinin SFN değerlerinin ortalamasını hesaplar

avg_mu = mean(mu_array);
avg_nu = mean(nu_array);
avg_pi = mean(pi_array);

end

%% AĞIRLIK NORMALIZASYONU
function normalized_weights = normalize_weights(raw_weights)
% Ağırlıkları normalleştirerek toplamı 1 yapır

total = sum(raw_weights(raw_weights > 0));
normalized_weights = raw_weights / total;

end

%% SKOR MATRISI OLUŞTUR
function score_matrix = create_score_matrix(mu_matrix, nu_matrix, pi_matrix)
% Üç matrisin skorlarını hesaplar

[rows, cols] = size(mu_matrix);
score_matrix = zeros(rows, cols);

for i = 1:rows
    for j = 1:cols
        score_matrix(i, j) = calculate_score(mu_matrix(i, j), nu_matrix(i, j), pi_matrix(i, j));
    end
end

end

%% KRITER SIRALAMASI
function [ranked_criteria, ranked_scores] = rank_criteria(criterion_scores)
% Kriterləri skorlarına göre sıralar

[ranked_scores, indices] = sort(criterion_scores, 'descend');
ranked_criteria = indices;

end

%% MANHATTAN MESAFESI
function distance = manhattan_distance(sfn1, sfn2)
% İki SFN arasındaki Manhattan mesafesini hesaplar
% sfn1, sfn2 = [μ, ν, π]

distance = abs(sfn1(1) - sfn2(1)) + abs(sfn1(2) - sfn2(2)) + abs(sfn1(3) - sfn2(3));

end

%% EUCLID MESAFESI
function distance = euclidean_distance(sfn1, sfn2)
% İki SFN arasındaki Euclid mesafesini hesaplar

diff = sfn1 - sfn2;
distance = sqrt(sum(diff.^2));

end

%% HAMMING MESAFESI
function distance = hamming_distance(sfn1, sfn2)
% İki SFN arasındaki Hamming mesafesini hesaplar (ağırlıklı)

weights = [0.4, 0.3, 0.3]; % μ, ν, π ağırlıkları
diff = abs(sfn1 - sfn2);
distance = sum(weights .* diff);

end

%% FUZZY ÇARPIM
function result = sfn_multiply(sfn1, sfn2)
% İki SFN'nin çarpımını hesaplar
% Sonuç garantili geçerli olmayabilir

mu = sfn1(1) * sfn2(1);
nu = sfn1(2) + sfn2(2) - sfn1(2) * sfn2(2);
pi = sfn1(3) * sfn2(3);

result = [mu, nu, pi];
end

%% FUZZY TOPLAM
function result = sfn_add(sfn1, sfn2)
% İki SFN'nin toplamını hesaplar

mu = sfn1(1) + sfn2(1) - sfn1(1) * sfn2(1);
nu = sfn1(2) * sfn2(2);
pi = sfn1(3) + sfn2(3) - sfn1(3) * sfn2(3);

result = [mu, nu, pi];
end

%% TABLO YAZDIR (Utility)
function print_sfn_table(sfn_data, criteria_names)
% SFN verilerini tablo şeklinde yazdırır

fprintf('%-15s | %8s | %8s | %8s | %10s\n', 'Kriter', 'μ', 'ν', 'π', 'Skor');
fprintf('%-15s | %8s | %8s | %8s | %10s\n', '---', '---', '---', '---', '---');

for i = 1:length(criteria_names)
    sfn = sfn_data(:, i);
    score = calculate_score(sfn(1), sfn(2), sfn(3));
    fprintf('%-15s | %8.4f | %8.4f | %8.4f | %10.4f\n', ...
        criteria_names{i}, sfn(1), sfn(2), sfn(3), score);
end

end

%% KOŞULLU NORMALIZASYON (Fayda / Maliyet)
function normalized = conditional_normalize(values, type)
% Fayda kriteri: büyük değer daha iyi
% Maliyet kriteri: küçük değer daha iyi

if strcmp(type, 'benefit')
    min_val = min(values);
    max_val = max(values);
    normalized = (values - min_val) / (max_val - min_val);
elseif strcmp(type, 'cost')
    min_val = min(values);
    max_val = max(values);
    normalized = (max_val - values) / (max_val - min_val);
else
    error('Tür ''benefit'' veya ''cost'' olmalıdır');
end

end

%% ENTROPI HESAPLA
function entropy = calculate_entropy(probabilities)
% Shannon entropısını hesaplar

% Sıfır olmayanları filtrele
p = probabilities(probabilities > 0);
entropy = -sum(p .* log2(p));

end

%% TUTARLILIK İNDEKSİ (CI)
function ci = calculate_consistency_index(scores, num_criteria)
% Karşılaştırma matrisinin tutarlılık indeksini hesaplar

lambda_max = max(scores);
ci = (lambda_max - num_criteria) / (num_criteria - 1);

end
