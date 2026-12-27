# Mitsubishi PLC ve GOT2000 ekranını aynı asistana bağlayın

[Ana sayfa](../README.md) · [Kopyalanabilir görev](TEK-ISTEK.md) · [GOT2000 kaynağı](gt3-mcp/README.md)

Tek bir MCP istemcisine iki yerel sunucu eklenecek. Asistan ilk sunucudan PLC programını, ikincisinden ekran nesnelerini okuyabilir. Örnek görevde önce iki aracın bağlı olduğunu kontrol eder, sonra aynı iki iç biti kullanan ayrı proje dosyaları hazırlarsınız.

| Sunucu | Görevi | Bilgisayarınızda gereken |
|---|---|---|
| `mitsubishi-gxworks` | GX Works2 `.gxw` ve GX Works3 `.gx3` | Güncel Windows x64 paketi. FX5U örneğinin yerel işlemleri için lisanslı GX Works3 ve uyumlu adaptör |
| `mitsubishi-got` | GT Designer3 ve GOT2000 `.GTX` | Lisanslı GT Designer3, GOT2000 bileşeni ve boş bir eğitim projesi |

Her iki MCP projesinin kaynak kodu bu depoda. Mitsubishi yazılımları ve lisansları pakete dahil değildir. Fiziksel PLC veya panel gerekmez.

## 1. Kurulum

1. Windows 10/11 x64 üzerinde [ZIP dosyasını](https://github.com/ufukefekaya-tr/Mitsubishi-GX-Works-MCP/archive/refs/heads/main.zip) indirin. Arşivi kısa bir yola çıkarın. Örnek klasör `C:\MCP\Mitsubishi`. Tek tırnak içeren klasör adlarından kaçının.
2. GT Designer3 için geliştiricinin belirttiği GOT2000 1.3xx kurulumunda `C:\Program Files (x86)\MELSOFT\GTD3_2000\App` altında `GTD3_2000.exe` ve `zipmgr.dll` bulunmalı. Yalnız PLC kullanacaksanız [PLC kurulumuna](../README.md#kurulum) geçin.
3. PowerShell içinde `uv --version` çalıştırın. Komut yoksa [uv kurulumunu](https://docs.astral.sh/uv/getting-started/installation/) yapın. Windows Package Manager kullanıyorsanız `winget install --id astral-sh.uv -e` komutuyla kurup terminali yeniden açabilirsiniz.
4. `README.md` ile `turkce` klasörünü birlikte gördüğünüz dizinde PowerShell açın. [Kurulum yardımcısını](PLC-HMI.ps1) ve [GOT kurucusunu](gt3-mcp/install.ps1) inceleyin. İlk kurulumda şu komutu çalıştırın.

```powershell
.\turkce\PLC-HMI.ps1 -Kur
```

Yardımcı GX Works Windows paketini geliştiriciden indirir, [SHA-256 değerini](../README.md#kurulum) doğrular ve ayrı bir dizine açar. Ardından GOT kurucusunu `-NoRegister` ile çağırır. HMI için Python 3.12 x64 ve x86 ortamları ile MCP bağımlılıkları kurulur. İlk kurulum internet erişimi gerektirir. Sonuçta JSON metni görünür. İstemcinin mevcut ayarlarına yazılmaz. Proje araması, ekran kütüphanesi toplama ve donanım bağlantısı başlatılmaz.

Windows paketini önceden indirdiyseniz ilk komut yerine `.\turkce\PLC-HMI.ps1 -Kur -Zip "C:\MCP\GXWorks-Agent-MCP-windows-x64.zip"` kullanabilirsiniz. Eski Türkçe paket yüklüyse yeni ZIP'i ayrı dizine açın. 23 Aralık 2026'da yenilenen GX paketinin kurulum yolu `paket-v0.6.1-r2` olarak değişti.

## 2. Bir istemci seçin

Aşağıdaki komutlar kurulu dosyaları kontrol edip ayarları ekrana yazar. Her iki sunucunun da aynı yerel oturumda görünmesi gerekir.

### Claude Desktop ve JSON kullanan istemciler

```powershell
.\turkce\PLC-HMI.ps1 -Bicim json
```

Claude Desktop'ta **Ayarlar → Geliştirici → Yapılandırmayı düzenle** bölümünü açın. Dosya boşsa tüm çıktıyı yapıştırın. Mevcut ayarlarınız varsa yalnızca `mcpServers` içindeki iki kaydı ekleyin. [Örnek JSON](plc-hmi.json) sabit bir dizin gösterir. Komut çıktısında bilgisayarınızdaki gerçek yollar bulunur.

### Codex CLI ve aynı yerel ortamı kullanan ChatGPT Desktop

```powershell
.\turkce\PLC-HMI.ps1 -Bicim toml
```

İki tabloyu `%USERPROFILE%\.codex\config.toml` dosyanıza ekleyin. Aynı isimdeki tabloyu ikinci kez oluşturmayın. [Örnek TOML](plc-hmi.toml) · [OpenAI MCP kılavuzu](https://developers.openai.com/codex/mcp/). Codex CLI kullanıyorsanız `codex mcp list` ile iki kaydı kontrol edebilirsiniz. Yerel sunucular için internetten erişilebilir bir port açmayın.

## 3. Birlikte deneyin

İstemciyi tamamen kapatıp açın. [Önce bağlantı denemesini, ardından tek istekle PLC ve HMI örneğini çalıştırın](TEK-ISTEK.md). İkinci deneme için yeni, boş bir PLC çalışma alanı ve uyumlu bir GOT2000 eğitim projesi kullanın. Gelen dosyaları ayrı adlarla kaydedin.

| Sorun | Kontrol |
|---|---|
| Yalnız bir sunucu görünüyor | Aynı istemci profiline iki kaydı da eklediğinizi kontrol edin. Eski PLC kaydını çoğaltmayın. |
| `.GTX` açılamıyor | GOT2000 kurulumunu, dosyanın kopya olduğunu ve `.venv32\Scripts\python.exe` dosyasını kontrol edin. |
| SHA-256 uyuşmuyor | Kurulumu durdurun. [Geliştiricinin dağıtımını](https://github.com/Arienax/gxworks-agent/releases/tag/v0.6.1) ve paketin tarihini kontrol edin. |
| GX Works3 açılamıyor | Lisans, desteklenen sürüm ve GX Works3 adaptörünü kontrol edin. [Uyumluluk notları](../docs/NATIVE-CAPABILITIES.md) |
| Kurulum komutu engelleniyor | Kurumunuzun izin verdiği betik çalıştırma yöntemini kullanın. |

Yalnızca paylaşmaya yetkili olduğunuz eğitim dosyalarını kullanın. Üretilen programı fiziksel sisteme göndermeyin. Bu akış dosya hazırlamaya yöneliktir. Yerel IDE ve simülasyon sonuçlarını ayrıca kontrol edin.
