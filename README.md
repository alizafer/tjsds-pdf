# TJSDS · Word → PDF yayım aracı (web sürümü)

Turkish Journal of Statistics and Data Science · e-ISSN 3062-3774

Bu klasör, aracın bir web adresinden açılan sürümüdür. Editörler adresi tarayıcıda açar, `.docx` ve Word'ün oluşturduğu `.pdf` dosyasını sayfaya bırakır ve tamamlanmış PDF'i ve denetim raporunu kaydeder.

**Dosyalar bilgisayardan çıkmaz.** Sunucu yalnızca sayfanın kendisini verir. İşlem tarayıcının içinde yapılır. Sayfanın içerik güvenliği kuralı (`connect-src 'none'`, `form-action 'none'`) sayfanın ağa veri göndermesini tarayıcı düzeyinde kapatır. Sunucunun kayıtlarında yalnızca sayfanın açıldığı görülür; dosya adları ya da içerikleri görülmez.

## Klasördekiler

| Dosya | Ne işe yarar |
|---|---|
| `index.html` | Aracın tamamı (kütüphaneler içinde, dışarıdan hiçbir şey yüklemez) |
| `sw.js` | Çevrimdışı çalışma: aracın kendi dosyalarını tarayıcıda saklar |
| `manifest.webmanifest`, `icon-*.png`, `icon.svg`, `apple-touch-icon.png` | "Uygulama olarak yükle" için ad ve simgeler |
| `TJSDS_PDF.bas` | Windows Word makrosu (sayfadan da indirilebilir) |
| `.nojekyll` | GitHub Pages'in dosyaları işlememesi için (gizli dosya; yüklenmese de sorun olmaz) |
| `LISANSLAR.txt` | Sayfaya gömülü yazı tiplerinin lisansı |
| `README.md` | Bu dosya |

Sunucu tarafında hiçbir program çalışmaz; HTTPS veren her statik barındırma yeterlidir. "Uygulama olarak yükle" ve çevrimdışı çalışma yalnızca HTTPS adreslerinde vardır.

## Yayımlama

### A) GitHub Pages (önerilen, ücretsiz)

1. github.com'da derginin hesabıyla oturum açın (yoksa ücretsiz hesap açın; kişisel değil dergi adına bir hesap, sonradan el değiştirmeyi kolaylaştırır).
2. Sağ üstte **+ › New repository**. Ad: `tjsds-pdf`. Görünürlük: **Public** (ücretsiz planda Pages yalnızca herkese açık depolarda çalışır; depoda yalnızca aracın kodu bulunur, makale ya da kişisel veri yoktur). **Create repository**.
3. Açılan sayfada **uploading an existing file** bağlantısına tıklayın. Bu klasördeki tüm dosyaları sürükleyip bırakın. **Commit changes**.
4. Deponun **Settings › Pages** sayfasında "Build and deployment" altında Source: **Deploy from a branch**, Branch: **main**, klasör: **/ (root)** › **Save**.
5. Bir iki dakika sonra aynı sayfada adres görünür:
   `https://<hesap-adı>.github.io/tjsds-pdf/`

Kendi alan adınızı (ör. `pdf.tjsds.org`) kullanmak isterseniz aynı sayfadaki **Custom domain** alanına yazın ve alan adının DNS'ine GitHub'ın gösterdiği CNAME kaydını ekleyin.

### B) Kurumun web sunucusu

Klasörün içeriğini olduğu gibi HTTPS ile yayınlanan bir dizine kopyalayın (ör. `https://.../tjsds-pdf/`). Ek ayar gerekmez. Sunucu `.webmanifest` dosyasını tanımıyorsa `application/manifest+json` türünü eklemek yeterlidir.

### C) Netlify ya da Cloudflare (sürükle-bırak)

app.netlify.com/drop ya da cloudflare.com/drop sayfasına klasörü bırakın. Kalıcı olması için siteyi bir hesapla sahiplenin: sahiplenilmeyen siteler kısa sürede (yaklaşık bir saat) silinir.

### Google Sites'taki dergi sitesi

Google Sites bu tür bir sayfayı barındıramaz. Aracı yukarıdakilerden biriyle yayımlayıp dergi sitesine (editör sayfasına) bir **Düğme** ya da bağlantı olarak ekleyin.

## Editörler için

- Adresi Chrome ya da Edge'de açın. Başlıktaki **⬇ Uygulama olarak yükle** düğmesi (ya da adres çubuğunun sağındaki yükleme simgesi) aracı Başlat menüsüne ve görev çubuğuna kendi penceresiyle kurar. Yüklenen araç internet olmadan da çalışır.
- Mac'te Safari: **Dosya › Dock'a Ekle**.
- Word makrosunu bu adresteki sayfanın "Word'de PDF oluşturma" sekmesinden indirirseniz makro, PDF'i oluşturduktan sonra aracı kendiliğinden açar.

## Güncelleme

Yeni sürümde değişen dosyaları (en az `index.html` ve `sw.js`) aynı yere yeniden yükleyin; GitHub'da deponun ana sayfasında **Add file › Upload files** ile üzerine yazılır. Editörlerin bir şey yapması gerekmez: sayfa ya da yüklenen uygulama internete bağlıyken açıldığında yeni sürüm kendiliğinden gelir.

Dergi bilgileri (e-ISSN, yayıncı, dergi adı) `index.html` dosyasının sonundaki `window.TJSDS_CONFIG` satırındadır. Editör, sayfanın "Dergi bilgileri" sekmesinden kendi tarayıcısı için de değiştirebilir.

## Lisanslar

Araçta kullanılan kütüphaneler: pdf-lib 1.17.1 (MIT, © 2019 Andrew Dillon), JSZip 3.10.1 (MIT, © 2009-2016 Stuart Knightley ve katkıda bulunanlar), pako (MIT, © 2014-2017 Vitaly Puzrin, Andrei Tuputcyn). MIT lisans metni `index.html` dosyasının başındaki açıklama bloğunda yer alır. Sayfaya gömülü yazı tipleri Source Sans 3 ve Source Serif 4 (© Adobe) SIL Open Font License 1.1 ile dağıtılır; metni `LISANSLAR.txt` dosyasındadır.
