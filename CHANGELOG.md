# KZLP Değişiklik Günlüğü

Tüm önemli değişiklikler [Semantic Versioning](https://semver.org/) ile sürümlenir.


## [1.1.11] - 2026-11-29

### Eklendi
- Panel giriş ekranı, oturum ve **Çıkış yap** düğmesi (parola ağdan gönderilmez; 30 dk işlemsizlikte çıkış; hatalı deneme kilidi); `scripts/set-password.sh`
- Panelden Başlat/Durdur seçimi modem yeniden başlasa da korunur (`scripts/zapret-autostart.sh`)

### Düzeltildi
- Değişiklik yapan API işlemleri yalnızca POST, `X-KZLP-Request` başlığı ve Origin kontrolüyle çalışır (CSRF)
- Host başlığı kontrolü (DNS rebinding)
- Cihaz adı, domain ve diğer dış veriler HTML'e kaçışlanarak yazılır (XSS)
- Kullanılmayan `api.php` kaldırıldı

### Değiştirildi
- 1.1.10 ve öncesinden yükseltme panel içinden değil `scripts/deploy.sh` ile yapılmalı

## [1.1.10] - 2026-07-25

### Eklendi
- Yan menüde **Hakkında** sayfası: logo, sürüm, proje açıklaması, GitHub bağlantıları (KZLP / zapret / Entware), lisans notları

## [1.1.9] - 2026-07-25

### Eklendi
- DNS bölümü Keenetic **DNS çözümleme profillerini** listeler (ör. Zapret DNS)
- **Uygula** artık Sistem profili yerine **Zapret DNS** filter profiline yazar (yoksa oluşturur)
- Sistem profili sunucuları salt okunur gösterilir

## [1.1.8] - 2026-07-25

### Eklendi
- Zapret sayfasında **DNS (Sistem profili)** bölümü: Cloudflare / Google / özel IP önayarları
- **Uygula** ile Keenetic Sistem profiline `ip name-server` yazma (`ndmc`); yalnızca KZLP’nin eklediği kayıtları kaldırma
- DNS ayarları yedek/geri yüklemeye dahil

## [1.1.7] - 2026-05-26

### Düzeltildi
- Kaydırma sırasında sol yan menü sabit kalır; yalnızca ana içerik alanı (`.main`) kayar
- Mobilde üst menü yapışkan (sticky) kalır, sayfa düzeni bozulmaz

## [1.1.6] - 2026-05-26

### Eklendi
- Özel KZLP marka logosu (yan menü)
- Yan menüde bölüm simgeleri (nav ikonları)
- **Zapret** alt menüsü: **Kurulum** ve **Panel sürümü**
- Canlı panel üst çubuğunda KZLP durum düğmesi (çalışıyor: yeşil, durmuş: mor)

### Kaldırıldı
- Üst çubuktaki saat ve manuel yenileme düğmesi


## [1.1.5] - 2026-05-26

### Düzeltildi
- CPU sıcaklığı: ham `thermal_zone0` (~65 °C) yerine Keenetic web paneli ile uyumlu gövde sıcaklığı (~45 °C, varsayılan 20 °C offset)
- İsteğe bağlı: `cpu_temp_source` (`keenetic`, `raw`, `ndmc_min`) ve `cpu_temp_offset_c` ayarları

## [1.1.4] - 2026-05-26

### Düzeltildi
- Model kodu **KN-1012** olarak gösterilir (yanlışlıkla N-1012'ye çevrilmiyordu)

## [1.1.3] - 2026-05-26

### Düzeltildi
- Router modeli: `description` alanı öncelikli; `KN-1012` → `N-1012` normalizasyonu
- `settings.json` içinde `router_model` ile sabit model adı (Hero N-1012)
- Busybox uyumlu `ndmc` ANSI temizliği

### Değiştirildi
- Canlı panelde model adı ayrı rozet olarak gösterilir

## [1.1.2] - 2026-05-26

### Düzeltildi
- Router modeli: `ndmc` çıktısında `tr -d K` Keenetic adını bozuyordu; Hero (N-1012) vb. artık doğru tespit edilir
- `/proc/device-tree/model` yalnızca `KN-1012` döndüğünde Hero adına eşlenir

### Değiştirildi
- **Panel (Canlı):** KZLP sürümü üst çubukta, menüde ve sistem özetinde gösterilir

## [1.1.1] - 2026-05-26

### Düzeltildi
- GitHub sürüm karşılaştırmasında güncelleme mevcut bayrağı (`update_available`) yanlış `false` dönüyordu

## [1.1.0] - 2026-05-26

### Eklendi
- KZLP panel sürümü (`VERSION`, `CHANGELOG.md`) ve kurulu sürüm dosyası (`kzlp.version`)
- Zapret menüsünde **KZLP Panel sürümü**: değişiklik notları, GitHub güncelleme kontrolü
- Tek tıkla panel güncellemesi (`kzlp-self-update.sh`, GitHub release veya `main` arşivi)
- Canlı panelde KZLP sürümü gösterimi; açılışta otomatik güncelleme kontrolü

### Değiştirildi
- Zapret kurulu sürümü `zapret.version` dosyasında tutulur (eski `installed.version` taşınır)

## [1.0.0] - 2026-05-26

### Eklendi
- Türkçe web paneli (KZLP) — lighttpd port 8088
- **Panel (Canlı):** CPU, RAM, disk, sıcaklık, Zapret durumu, ISS ve sistem özeti
- **Zapret** menüsü: politika cihazları (Keenetic adları), siteler (öğrenilen / istisna / hedef), yedekleme
- **Zapret Kurulum** sihirbazı: model ve ISS otomatik tespiti, ISS profilleri (Kablonet, Turk Telekom, Superonline…)
- Keenetic OPKG gereksinim kontrolü (yeşil onay işaretleri)
- Klasik bol-van zapret (nfqws) kurulumu ve politika modu (`FILTER_MARK=0xffffaaa`)
- Zapret nfqws GitHub güncellemesi (panelden)
- Otomatik hostlist öğrenme (`zapret-hosts-auto.txt`)

### Düzeltildi
- WAN arayüzü tespiti (`ppp0` / default route)
- Keenetic cihaz adları (`ndnproxyhostmap.conf`, base64 çözümü)
- Eski KZM2 / nfqws2 panelleri kurulumda otomatik kaldırma

### Notlar
- Zapret2 ile birlikte çalıştırılmamalıdır (NFQUEUE çakışması)
- Discord / Roblox için test edilmiş profil: Kablonet (`fake` + `ttl=2`)
