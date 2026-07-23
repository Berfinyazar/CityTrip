# 🗺️ CityTrip - Modern Mobile Travel Guide

<p align="center">
  <img src="assets/images/ctlogo.png" alt="CityTrip Logo" width="150" />
</p>

<p align="center">
  <a href="https://flutter.dev"><img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" /></a>
  <a href="https://dotnet.microsoft.com/"><img src="https://img.shields.io/badge/.NET%20Core%208.0-512BD4?style=for-the-badge&logo=dotnet&logoColor=white" alt=".NET Core" /></a>
  <a href="https://www.sqlite.org/index.html"><img src="https://img.shields.io/badge/SQLite-07405E?style=for-the-badge&logo=sqlite&logoColor=white" alt="SQLite" /></a>
  <a href="https://www.openstreetmap.org/"><img src="https://img.shields.io/badge/OpenStreetMap-7EBC6F?style=for-the-badge&logo=openstreetmap&logoColor=white" alt="OpenStreetMap" /></a>
</p>

CityTrip, Türkiye'nin tarihi, kültürel ve doğal zenginliklerini keşfetmek isteyen seyahat severler için tasarlanmış modern, full-stack bir mobil seyahat rehberi uygulamasıdır. Kullanıcıların seyahat planları yapmasını, yakınlardaki sanatsal etkinlikleri takip etmesini ve gitmek istedikleri yerleri interaktif bir harita üzerinde görüntülemesini sağlar.

---

## 📸 Ekran Görüntüleri (Screenshots)

| Keşfet (Ana Sayfa) | İnteraktif Harita | Detay & Seyahat Planı |
|:---:|:---:|:---:|
| ![Keşfet Ekranı](assets/images/screenshot_home.png) | ![Harita Ekranı](assets/images/screenshot_map.png) | ![Detay Ekranı](assets/images/screenshot_detail.png) |

---

## ✨ Özellikler (Features)

*   **🔍 Akıllı Arama & Filtreleme:** Şehir veya mekan adına göre anlık arama yapabilir, kategorilere (Tarih, Doğa, Müze, Anıt) göre filtreleyebilirsiniz.
*   **🗺️ İnteraktif Harita & Kümeleme:** OpenStreetMap tabanlı harita üzerinde mekanları özel kategori ikonlarıyla görebilir, yoğun bölgelerde otomatik kümeleme (clustering) sayesinde kasmadan gezinebilirsiniz.
*   **📅 Etkinlik Takvimi:** Türkiye genelindeki festivalleri, konserleri ve sanatsal aktiviteleri inceleyebilir, bunları tek tıkla seyahat takviminize ekleyebilirsiniz.
*   **💾 Kişiselleştirilmiş Seyahat Planı:** Beğendiğiniz yerleri favorilere ekleyebilir, kendi gezi rotanızı oluşturup cihazınızda yerel olarak saklayabilirsiniz.
*   **🌓 Dinamik Tema Desteği:** Tek bir dokunuşla gözü yormayan Koyu (Dark) ve Aydınlık (Light) temalar arasında geçiş yapabilirsiniz.

---

## 🏗️ Sistem Mimarisi (Architecture)

Uygulamanın veri akışı ve servis yapısı aşağıda modellenmiştir:

```mermaid
graph TD
    subgraph Client [Mobil Uygulama - Flutter]
        UI[Arayüz - UI] --> |State Management| VM[ValueNotifier / ValueListenableBuilder]
        UI --> |Konum Servisleri| Geo[Geolocator]
        UI --> |Harita Arayüzü| Map[Flutter Map]
        VM --> |Veri Talebi| API_S[ApiService]
        VM --> |Plan & Favori Saklama| SP[SharedPreferences]
    end

    subgraph External_APIs [Dış Servisler]
        API_S --> |Adres Çözümleme| Nom[Nominatim Geocoding API]
    end

    subgraph Server [Backend - .NET Core Web API]
        API_S --> |RESTful İstekler| Ctrl[PlacesController]
        Ctrl --> |EF Core| DbCtx[AppDbContext]
        DbCtx --> |SQLite veritabanı| DB[(citytrip.db)]
    end

    style Client fill:#e3f2fd,stroke:#1565c0,stroke-width:2px
    style Server fill:#f3e5f5,stroke:#4a148c,stroke-width:2px
    style External_APIs fill:#e8f5e9,stroke:#2e7d32,stroke-width:2px
```

---

## 🛠️ Teknolojiler & Kütüphaneler

### Frontend (Mobil)
*   **Flutter & Dart** - Mobil uygulama çatısı
*   **flutter_map & latlong2** - OpenStreetMap entegrasyonu
*   **flutter_map_marker_cluster** - Haritada performanslı pin kümeleme
*   **geolocator** - Kullanıcı konum yönetimi
*   **http** - API istekleri ve ağ yönetimi
*   **shared_preferences** - Favoriler ve seyahat planı için yerel depolama

### Backend (API)
*   **ASP.NET Core Web API** - RESTful servis mimarisi
*   **Entity Framework Core** - ORM ve veritabanı yönetimi
*   **SQLite** - Hızlı ve yerel ilişkisel veritabanı

---

## 🚀 Kurulum ve Çalıştırma

### 1. Backend Servisini Başlatma
1.  Bir terminal penceresinde `backend/CityTrip.API` klasörüne gidin:
    ```bash
    cd backend/CityTrip.API
    ```
2.  Gerekli paketleri geri yükleyin ve projeyi çalıştırın:
    ```bash
    dotnet restore
    dotnet run
    ```
    *API varsayılan olarak `http://localhost:5071` adresinde çalışmaya başlayacaktır.*

### 2. Mobil Uygulamayı Başlatma
1.  Ana proje klasöründe terminali açın.
2.  Gerekli paketleri çekin:
    ```bash
    flutter pub get
    ```
3.  Uygulamayı emülatörde veya gerçek cihazda çalıştırın:
    ```bash
    flutter run
    ```

---

## 🤝 Katkıda Bulunma & Ortak Çalışma
Bu proje, yazılım geliştirme süreçlerini ve full-stack mobil mimarileri deneyimlemek amacıyla geliştirilmiş ortak bir çalışmadır.
