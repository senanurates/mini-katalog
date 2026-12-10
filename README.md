# Mini Katalog – NovaStore

**Flutter ile geliştirilmiş mini ürün katalog uygulaması**
Mobil Uygulama Geliştirme (Android / iOS) Eğitimi · Bitirme Projesi · Sena Nur Ateş

NovaStore Mini Katalog; ürünleri kategorilere göre listeleyen, arama ve filtreleme yapılabilen, ürün detaylarını gösteren ve basit bir sepet simülasyonu içeren bir mobil uygulamadır. Ürün verileri yerel bir JSON dosyasından okunarak API yanıtı simüle edilir.

---

## Kullanılan Flutter Sürümü

- **Flutter:** 3.50.2 (stable kanal)
- **Dart:** 3.14.2
- Ekstra paket kullanılmamıştır; yalnızca Flutter SDK ve `material.dart`.

## Ekran Görüntüleri

| Ana Sayfa | Ürün Listesi | Ürün Detayı | Sepet |
|---|---|---|---|
| ![Ana Sayfa](docs/screenshots/01-ana-sayfa.png) | ![Ürün Listesi](docs/screenshots/02-urun-listesi.png) | ![Ürün Detayı](docs/screenshots/03-urun-detayi.png) | ![Sepet](docs/screenshots/04-sepet.png) |

## Özellikler

- **Ana sayfa:** karşılama, arama kutusu, kampanya banner'ı (`Image.asset`), kategori kısayolları ve öne çıkan ürünler
- **Ürün listesi:** `GridView.builder` ile kart tabanlı liste, anlık arama ve kategori filtreleri
- **Ürün detayı:** görsel, kategori, puan, fiyat, stok durumu, açıklama ve özellikler
- **Sayfa geçişleri:** isimlendirilmiş rotalar (`Named Routes`) ve rota argümanları (`Route Arguments`)
- **Sepet simülasyonu:** ürün ekleme, adet artırma/azaltma, silme, toplam tutar ve sipariş onayı
- **State güncelleme:** `ChangeNotifier` + `ListenableBuilder` ile sepet rozeti ve sayfalar anlık güncellenir
- **JSON simülasyonu:** `assets/data/products.json` → `Product.fromJson()` model sınıfı

## Çalıştırma Adımları

**Gereksinimler:** Flutter SDK, Android Studio (Android Emulator) veya fiziksel Android cihaz, VS Code

```bash
# 1. Projeyi indirin
git clone https://github.com/senanurates/mini-katalog.git
cd mini-katalog

# 2. Bağımlılıkları yükleyin
flutter pub get

# 3. Emülatörü başlatın veya cihazı bağlayın, ardından:
flutter run
```

Bağlı cihazları görmek için: `flutter devices`

## Proje Yapısı

```
lib/
├── main.dart                     # Uygulama girişi, tema ve rota tanımları
├── models/
│   ├── product.dart              # Ürün modeli (fromJson / toJson)
│   └── cart.dart                 # Sepet durumu (ChangeNotifier)
├── services/
│   └── product_service.dart      # JSON dosyasından ürün okuma (API simülasyonu)
├── pages/
│   ├── home_page.dart            # Ana sayfa
│   ├── product_list_page.dart    # Ürün listesi (GridView, arama, filtre)
│   ├── product_detail_page.dart  # Ürün detayı
│   └── cart_page.dart            # Sepet
├── widgets/
│   ├── product_card.dart         # Ürün kartı
│   ├── product_image.dart        # Ürün görseli
│   ├── cart_button.dart          # Rozetli sepet butonu
│   └── section_header.dart       # Bölüm başlığı
├── theme/
│   └── app_theme.dart            # Renkler ve tema
└── utils/
    └── formatters.dart           # Fiyat biçimlendirme (₺1.299,90)

assets/
├── images/banner.png             # Kampanya görseli
└── data/products.json            # Ürün verileri (12 ürün, 5 kategori)
```

## Rotalar

| Rota | Sayfa | Argüman |
|---|---|---|
| `/` | Ana Sayfa | — |
| `/products` | Ürün Listesi | Kategori adı (`String?`) |
| `/detail` | Ürün Detayı | Ürün (`Product`) |
| `/cart` | Sepet | — |

---

**Geliştirici:** Sena Nur Ateş · [github.com/senanurates](https://github.com/senanurates)
