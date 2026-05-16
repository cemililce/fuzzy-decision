# SFR-MARCOS - Küresel Bulanık Karar Verme Sistemi

Bu proje, **Küresel Bulanık Sayılar (Spherical Fuzzy Numbers)** kullanarak **SFR-MARCOS metodolojisi**'ni MATLAB'da uygulamaktadır.

## 📋 Proje Açıklaması

SFR-MARCOS (Spherical Fuzzy Ranking Methodology for Alternative Comparison to Establish Solutions), çoklu karar vericilerin görüşlerini birleştirerek objektif karar almayı sağlayan bir metodoloji.

### Temel Özellikler:
- ✅ PDF dosyalarından veri okuma
- ✅ Küresel Üçgensel Bulanık Sayılar (STFN) ile işlemler
- ✅ Çoklu karar verici matrisleri oluşturma
- ✅ Karar matrislerini entegre etme
- ✅ Adım adım hesaplamalar

## 🏗️ Proje Yapısı

```
fuzzy-decision/
├── README.md                      # Bu dosya
├── main.m                         # Ana program
├── SFDM_Creator.m                 # Karar matrisi oluşturma
├── STFN_Operations.m              # Bulanık sayı işlemleri
├── Aggregate_SFDM.m               # Matris entegrasyonu
├── PDF_Reader.m                   # PDF okuma fonksiyonu
├── example_data.m                 # Örnek veri seti
└── docs/
    └── methodology.md             # Metodoloji açıklaması
```

## 🚀 Hızlı Başlangıç

### Gereksinimler:
- MATLAB R2020b veya daha yeni sürüm
- Image Processing Toolbox (PDF okuma için)

### Kurulum:

1. Depoyu klonlayın:
```bash
git clone https://github.com/cemililce/fuzzy-decision.git
cd fuzzy-decision
```

2. MATLAB'da `main.m` dosyasını açın ve çalıştırın:
```matlab
main
```

## 📊 Örnek Kullanım

```matlab
% Karar vericilerin sayısı
num_decision_makers = 3;
% Alternatif sayısı
num_alternatives = 4;
% Kriter sayısı
num_criteria = 5;

% SFDM oluştur
SFDM = create_SFDM(num_alternatives, num_criteria, num_decision_makers);

% Matrisleri entegre et
integrated_SFDM = aggregate_SFDM(SFDM);

% Sonuçları görüntüle
disp(integrated_SFDM);
```

## 📐 Matematiksel Temel

### Küresel Bulanık Sayı (SFN):
```
SFN = (μ, ν, π)
```
Burada:
- **μ (membership)**: Üyelik derecesi [0, 1]
- **ν (non-membership)**: Üyelik olmama derecesi [0, 1]
- **π (hesitancy)**: Tereddütlülük derecesi [0, 1]

Kısıt: μ² + ν² + π² ≤ 1

### Küresel Üçgensel Bulanık Sayı (STFN):
```
STFN = (a₁, a₂, a₃)ₛ
```
Parametreli gösterim üç ana nokta ile tanımlanır.

## 📝 Adımlar

### Step 1: Bireysel SFDM Oluşturma
Her karar verici için ayrı bir karar matrisi oluşturulur.

### Step 2: SFDM Entegrasyonu
Tüm karar vericilerin görüşleri birleştirilerek tek bir matris oluşturulur.

### Step 3: Alternatiflerin Sıralanması
SFR-MARCOS yöntemi ile alternatifler sıralanır.

## 🔧 Fonksiyonlar

### `create_SFDM(num_alternatives, num_criteria, num_decision_makers)`
Küresel bulanık karar matrisleri oluşturur.

**Giriş:**
- `num_alternatives`: Alternatif sayısı
- `num_criteria`: Kriter sayısı
- `num_decision_makers`: Karar verici sayısı

**Çıkış:**
- `SFDM`: Karar matrisleri hücresi

### `aggregate_SFDM(SFDM)`
Bireysel matrisleri entegre eder.

**Giriş:**
- `SFDM`: Karar matrisleri hücresi

**Çıkış:**
- `integrated`: Entegre edilmiş matris

### `read_pdf_data(filename)`
PDF dosyasından veri okur.

**Giriş:**
- `filename`: PDF dosya adı

**Çıkış:**
- `data`: Okunan veriler

## 📚 Referanslar

- Kutlu Gündoğdu, F., & Kahraman, C. (2019). Spherical fuzzy sets and spherical fuzzy TOPSIS method.
- Mahmood, T., & Ullah, K. (2018). Spherical fuzzy sets and their applications in multi-attribute decision making.

## 👨‍💻 Geliştirici

- **cemililce** - GitHub

## 📄 Lisans

Bu proje MIT Lisansı altında yayınlanmıştır.

## 🤝 Katkıda Bulunma

Katkılarınız hoş geldiniz! Lütfen:
1. Fork yapın
2. Feature branch oluşturun (`git checkout -b feature/amazing-feature`)
3. Değişiklikleri commit edin (`git commit -m 'Add amazing feature'`)
4. Push yapın (`git push origin feature/amazing-feature`)
5. Pull Request açın

## 📧 İletişim

Sorularınız için lütfen bir Issue açın.

---

**Son Güncelleme:** 2026-05-16
