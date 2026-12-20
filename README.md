# Kampüs Arena

Ad Soyad: Abdullah Osman
Port: 8552

Bilişim Sistemleri Altyapı ve Teknolojileri dersi dönem ödevi.

Bu projede Bilişim Kulübü için bir duyuru sayfası hazırladım.
İçerik olarak e-spor ve oyun geliştirme etkinliklerini seçtim.
Turnuva, Unity atölyesi ve oyun geliştirme buluşmaları gibi
duyurular ekledim.

## Yaptığım işlemler

### 0. Depo oluşturma
GitHub'da boş bir depo oluşturdum ve SSH bağlantısı ile
Ubuntu ortamına indirdim. Kanıt dosyaları için ayrı bir klasör açtım.

### 1. Sistem bilgileri
Ubuntu'ya ayrılan bellek miktarını, disk durumunu, işlemci
sayısını ve IP adresini kontrol ettim. Çıktıları kaydettim.

### 2. Klasör ve izinler
kulup adında bir grup oluşturdum ve kullanıcımı bu gruba ekledim.
Sayfanın bulunacağı /srv/kulup klasörüne 775 izni verdim.

### 3. Web sunucusu
Nginx kurulumunu yaptım. Varsayılan portu 8552 olarak
değiştirdim ve sayfanın bulunduğu klasörü ayarladım.

### 4. Duyuru betiği
duyurular.txt dosyasındaki satırları okuyarak HTML sayfası
oluşturan betiği düzenledim. Sayfaya basit bir CSS tasarımı
ekledim. Cron ile 5 dakikada bir güncellenmesini sağladım.
Sonradan bir Game Jam duyurusu ekleyerek çalıştığını kontrol ettim.

### 5. Ağ kontrolü
ss ve curl komutlarıyla portu ve sunucunun yanıtını kontrol ettim.
200 OK yanıtını aldım ve sayfayı tarayıcıdan açtım.

### 6. Günlükler
Nginx servis ve erişim günlüklerinin son beş satırını inceledim.
Tarayıcıdan ve curl üzerinden yaptığım istekleri gördüm.

### 7. Yedekleme
Web sayfasının bulunduğu klasörü tar komutuyla sıkıştırarak
yedekledim. Dosya adına güncel tarihi ekledim ve arşivin
içeriğini kontrol ettim.

### 8. GitHub
Her aşamada oluşturduğum kanıt dosyalarını ayrı kayıtlarla
GitHub'a gönderdim.

## Karşılaştığım sorunlar

Ubuntu kurulumunda WSL ile ilgili bir hata aldım.
Windows özelliklerini etkinleştirip bilgisayarı yeniden başlattım.
GitHub bağlantısında da publickey hatası aldım.
SSH anahtarını GitHub hesabıma ekleyip bağlantıyı tekrar denedim.

## Yapay zekâ kullanımı

Ödevi planlamak, Linux komutlarını öğrenmek, kurulum sırasında
aldığım hataları çözmek, duyuru betiğini ve sayfa tasarımını
hazırlamak, README metnini düzenlemek için ChatGPT'den yardım aldım.
Komutları kendi Ubuntu ortamımda çalıştırıp sonuçlarını kontrol ettim.
