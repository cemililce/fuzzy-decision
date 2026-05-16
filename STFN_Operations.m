function STFN_Operations()
% STFN_Operations - Küresel Üçgensel Bulanık Sayı İşlemleri
% 
% Bu fonksiyon kütüphanesi küresel bulanık sayılarla ilgili işlemleri gerçekleştirir
% SFN = (μ, ν, π) burada μ² + ν² + π² ≤ 1

end

%% GEÇERLI KÜRESEL BULANІК SAYI OLUŞTUR
function SFN = create_valid_SFN()
% Geçerli bir SFN oluşturur: μ² + ν² + π² ≤ 1
%
% Çıkış:
%   SFN: [μ, ν, π] vektörü

    % Rastgele μ seç
    mu = rand();
    
    % ν'yi μ'ye göre seç (μ² + ν² ≤ 1)
    max_nu = sqrt(1 - mu^2);
    nu = rand() * max_nu;
    
    % π'yi seç (μ² + ν² + π² ≤ 1)
    max_pi = sqrt(1 - mu^2 - nu^2);
    pi = rand() * max_pi;
    
    % Kontrol
    if (mu^2 + nu^2 + pi^2) > 1.0001
        error('SFN oluşturma hatası: μ² + ν² + π² > 1');
    end
    
    SFN = [mu, nu, pi];
end

%% GEÇERLI SFDM OLUŞTUR
function SFDM = create_valid_SFDM(num_alternatives, num_criteria, num_decision_makers)
% Geçerli bir Küresel Bulanık Karar Matrisi oluşturur
%
% Giriş:
%   num_alternatives: Alternatif sayısı
%   num_criteria: Kriter sayısı
%   num_decision_makers: Karar verici sayısı
%
% Çıkış:
%   SFDM: 1×num_decision_makers hücresi, her biri (alt×krit×3) boyutunda

    SFDM = cell(num_decision_makers, 1);
    
    for q = 1:num_decision_makers
        matrix = zeros(num_alternatives, num_criteria, 3);
        
        for i = 1:num_alternatives
            for j = 1:num_criteria
                SFN = create_valid_SFN();
                matrix(i, j, :) = SFN;
            end
        end
        
        SFDM{q} = matrix;
    end
end

%% SFN TOPLA (AGREGASYON)
function result = aggregate_SFN(sfn_array)
% Birden fazla SFN'yi toplar (ortalama)
%
% Giriş:
%   sfn_array: n×3 matrisi (n tane SFN)
%
% Çıkış:
%   result: [μ_avg, ν_avg, π_avg]

    n = size(sfn_array, 1);
    result = mean(sfn_array, 1);
end

%% SFDM ENTEGRASYONU
function integrated = aggregate_SFDM(SFDM)
% Bireysel SFDM'leri entegre eder
%
% Giriş:
%   SFDM: Karar matrisleri hücresi
%
% Çıkış:
%   integrated: Entegre edilmiş matris (alt×krit×3)

    num_decision_makers = length(SFDM);
    [num_alternatives, num_criteria, ~] = size(SFDM{1});
    
    integrated = zeros(num_alternatives, num_criteria, 3);
    
    for i = 1:num_alternatives
        for j = 1:num_criteria
            sfn_values = zeros(num_decision_makers, 3);
            
            for q = 1:num_decision_makers
                sfn_values(q, :) = squeeze(SFDM{q}(i, j, :));
            end
            
            integrated(i, j, :) = aggregate_SFN(sfn_values);
        end
    end
end

%% VALIDASYON KONTROLÜ
function is_valid = validate_SFN(sfn)
% Bir SFN'nin geçerli olup olmadığını kontrol eder
%
% Giriş:
%   sfn: [μ, ν, π] vektörü
%
% Çıkış:
%   is_valid: true/false

    mu = sfn(1);
    nu = sfn(2);
    pi = sfn(3);
    
    sum_squares = mu^2 + nu^2 + pi^2;
    is_valid = (sum_squares <= 1.0001); % Sayısal hata toleransı
end

%% SFN SKORU HESAPLA (SCORE)
function score = calculate_SFN_score(sfn)
% SFN için skoru hesaplar
%
% Giriş:
%   sfn: [μ, ν, π] vektörü
%
% Çıkış:
%   score: Hesaplanan skor

    mu = sfn(1);
    nu = sfn(2);
    pi = sfn(3);
    
    % Skor = μ - ν + π
    score = mu - nu + pi;
end

%% KÜRESEL BULANİK MESAFE HESAPLA
function dist = spherical_distance(sfn1, sfn2)
% İki SFN arasındaki Euclid mesafesini hesaplar
%
% Giriş:
%   sfn1, sfn2: [μ, ν, π] vektörleri
%
% Çıkış:
%   dist: Mesafe

    diff = sfn1 - sfn2;
    dist = sqrt(sum(diff.^2));
end
