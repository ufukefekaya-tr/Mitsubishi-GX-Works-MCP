# Mitsubishi PLC + HMI · GX Works ve GOT2000

**[İki aracı birlikte kur](turkce/PLC-HMI.md) · [Tek talimatı kopyala](turkce/TEK-ISTEK.md) · [ZIP indir](https://github.com/ufukefekaya-tr/Mitsubishi-GX-Works-MCP/archive/refs/heads/main.zip)**

Bir buton ve bir lamba için aynı adresleri hem PLC programında hem operatör ekranında kullanın. Bu Türkçe paket, GX Works ve GT Designer3 için iki MCP sunucusunu aynı yapay zekâ asistanına bağlar. Örnek görevde asistan PLC dosyasını hazırlayıp adresleri geri okur. Sonra bu adreslerle GOT2000 eğitim projesinin bir kopyasına ekran eklemeyi dener.

| İhtiyacınız | Başlangıç |
|---|---|
| GX Works3 / FX5U ve GOT2000 | [Ortak Windows kurulumu](turkce/PLC-HMI.md) · [Buton ve lamba deneyi](turkce/TEK-ISTEK.md) |
| Yalnızca PLC | [GX Works2 ve GX Works3 kurulumu](#kurulum) · [FX3U örneği](#uygulama) |
| HMI kaynağı ve araç listesi | [Anisyo tarafından geliştirilen GT Designer3 MCP](turkce/gt3-mcp/README.md) |
| Kurulum ve test sınırları | [Doğrulama kaydı](turkce/KANIT.md) |

MCP kaynakları açık lisanslıdır. Yerel proje işlemleri için ilgili Mitsubishi yazılımları ve lisansları gerekir. İlk denemeyi çevrimdışı kopyalar üzerinde yapın.

## PLC ile başlama

![n95 düğümünde X0 adresinden X3 adresine geçiş](turkce/ornek.svg)

Mitsubishi PLC projenizi bir MCP istemcisinden inceleyin. Asistanınız bir program değişikliğini ayrı sürüme kaydedebilir. GX Works2 için örnek akışta **FX3U giriş adresini** değiştirip yeni dosyadan doğrulayacaksınız.

**[Kaynak ZIP'ini indir](https://github.com/ufukefekaya-tr/Mitsubishi-GX-Works-MCP/archive/refs/heads/main.zip)** · [Kurulum](#kurulum) · [Türkçe örnek](#uygulama) · [Hata bildir](https://github.com/ufukefekaya-tr/Mitsubishi-GX-Works-MCP/issues/new?template=01-turkce.yml) · [Özgün belge](README.upstream.md)

| Başlık | Ayrıntı |
|---|---|
| **Hedef** | GX Works2 ve GX Works3 · model ve dil desteği değişir |
| **Çıktı** | GX Works2 `.gxw` · GX Works3 `.gx3` |
| **Bilgisayar** | Windows 10/11 x64 · hazır paket Python içerir |
| **İlk adım** | Yerel çalışma alanındaki projeleri listeleyin. |

> **Türkçe topluluk sürümü** · [Ufuk Efe Kaya](https://github.com/ufukefekaya-tr) tarafından hazırlanan kurulum ve kullanım rehberi. PLC sunucusu [Arienax/gxworks-agent](https://github.com/Arienax/gxworks-agent) projesinden gelir. Üreticiden bağımsızdır.

## Kurulum

ZIP'i açın veya aşağıdaki komutlarla indirin. ZIP kullandıysanız `README.md` ve `turkce` klasörünü birlikte gördüğünüz dizinde PowerShell açın.

```powershell
git clone https://github.com/ufukefekaya-tr/Mitsubishi-GX-Works-MCP.git
cd Mitsubishi-GX-Works-MCP
```

İlk kurulumda şu komutu çalıştırın. Yardımcı, [ana geliştiricinin v0.6.1 Windows paketini](https://github.com/Arienax/gxworks-agent/releases/download/v0.6.1/GXWorks-Agent-MCP-windows-x64.zip) indirir ve SHA-256 değerini doğrulayıp `turkce/paket-v0.6.1-r2` altına açar. Çalışma alanı için `--mode local` seçilir. ZIP içindeki adaptörlerin ve kütüphanelerin yerini değiştirmeyin.

```powershell
.\turkce\MCP-Ayar.ps1 -Indir
```

Paketi daha önce açtıysanız yalnızca `.\turkce\MCP-Ayar.ps1` çalıştırın. ZIP dosyasını kendiniz indirdiyseniz ilk kurulumda `-Indir` yerine `-Zip "C:\MCP\GXWorks-Agent-MCP-windows-x64.zip"` kullanabilirsiniz.

<details>
<summary>Paket sürümü ve SHA-256</summary>

[Kaynak sürüm v0.6.1](https://github.com/Arienax/gxworks-agent/tree/v0.6.1) · `GXWorks-Agent-MCP-windows-x64.zip`

```text
f7008fdf88a0ed89a3ba82f7994ec159f8274059b972372650d147ac5cd1fa6f
```

Bu yardımcı hazır Windows paketini kullanır. Bu depodaki kaynak kod ana dalın aşağıda belirtilen tarihli kopyasıdır. Hazır paketin dayandığı revizyon, bu depodaki kaynak sürümünden farklıdır. Özet eşleşmezse dosyayı çalıştırmayın.

</details>

### Yapay zekâ asistanına bağlama

1. [MCP-Ayar.ps1](turkce/MCP-Ayar.ps1) kurulu klasörün tam yolunu kullanarak **JSON** ayarını ekrana yazar. Sunucuyu başlatmaz ve mevcut ayarlarınızı değiştirmez.
2. `mcpServers` kullanan bir istemcide `mitsubishi-gxworks` kaydını mevcut sunucuların yanına ekleyin. TOML kullanan bir istemci için `.\turkce\MCP-Ayar.ps1 -Bicim toml` çalıştırın. Yalnızca istemcinize uygun biçimi kullanın.
3. İstemciyi yeniden başlatın ve `mitsubishi-gxworks` araçlarını kontrol edin. MCP sunucusu yerelde `stdio` üzerinden çalışır. Kullandığınız yapay zekâ hizmetine gönderilen proje içeriğini ayrıca kontrol edin.

[Elle düzenlenebilir JSON örneği](turkce/istemci.json) `C:\MCP\Mitsubishi-GX-Works-MCP` dizinini varsayar. Yolları kendi klasörünüze uyarlayın. PowerShell betikleri kısıtlıysa kurumunuzun onayladığı kurulum yolunu izleyin.

## Uygulama

### İlk kontrol

> `list_projects` ile yalnızca bu yerel çalışma alanındaki projeleri listele. Hiçbir projeyi değiştirme. Donanıma veya simülatöre bağlanma.

### FX3U giriş adresi değişikliği

> GX Works2 için hazırladığım deneme `.gxw` kopyasını içe aktar. CPU ve program dilini doğrula. FBD içindeki X0 referanslarını göster ve X3 adresinin kullanımını incele. Değişikliği uygulamadan önce benden düğüm seçmemi iste. Yalnızca onayladığım giriş düğümünü X3 yapıp ayrı sürüme kaydet. Yeni dosyayı yeniden aç. Değişen düğümü, önceki ve sonraki adresi ve dosya yolunu raporla. Derleme, simülasyon veya PLC aktarımı yapma.

**Başarı ölçütü** — Yeni dosya bağımsız oturumda okunmalı ve yalnızca seçilen adres değişmiş olmalı. `engineering_delivery` raporunda kaydetme, derleme, yeniden açma ve davranış sonuçlarını ayrı inceleyin.

## Neyi doğruladık?

Kaynak sürümde FX3U/FX3UC FBD örneğinin `n95` girişini X0’dan X3’e değiştirdik. Yeni `program.gxw` dosyasını bağımsız bir MCP sürecine içe aktarıp değişikliği geri okuduk. Windows ZIP paketinin özeti ve içeriği kontrol edildi. Bu test GX Works3 derlemesini, simülatörü veya fiziksel PLC’yi kapsamıyor.

## Sorun giderme

- **Çalışma alanı boş** — `local` modunda her proje önce oluşturulur veya çalışma alanına alınır. Mevcut projeyi düzenlemek için doğru `project_id` değerini seçin.
- **Ortam denetimi** — `gxworks-agent-mcp.exe --mode local --check` komutu yerel gereksinimleri denetler. Windows klasörünün tamamını koruyun.
- **GX Works3** — Yerel derleme için uyumlu GX Works3 kurulumu ve paketin adaptörü gerekir. CPU, dil ve işlem kapsamını [yetenek tablosunda](docs/NATIVE-CAPABILITIES.md) kontrol edin. Güvenlik CPU’ları için bu akışı kullanmayın.

**Güvenli kullanım** — İlk denemede çevrimdışı bir proje kopyası kullanın. Orijinali yedekleyin. Üretilen projeyi yetkili bir mühendis incelemeli. Fiziksel sisteme aktarım bu rehberin kapsamı dışındadır.

## Geri bildirim ve lisans

**27 Aralık 2026** · Ufuk Efe Kaya, GOT2000 rehberini, ortak kurulum yardımcısını ve tek istek örneğini ekledi. [Anisyo/gt3-mcp](https://github.com/Anisyo/gt3-mcp/tree/26eb43a2df03dcf7b2a68f298b256869c99b7200) kendi dizininde [MIT lisansı](turkce/gt3-mcp/LICENSE) ile korunuyor. GX Works motorunun lisansı AGPL-3.0.

[Bu depoya Türkçe hata bildirimi açın](https://github.com/ufukefekaya-tr/Mitsubishi-GX-Works-MCP/issues/new?template=01-turkce.yml). Yazılım sürümünü, kullandığınız istemciyi ve sorunu tekrarlayan adımları paylaşın. Müşteri projesini, özel adresleri ve erişim bilgilerini paylaşmayın.

- **Asıl proje** · [Arienax/gxworks-agent · 83de2c39](https://github.com/Arienax/gxworks-agent/tree/83de2c39f37dec89b69022cdcc3f23503862f7c1) · Arienax ve katkıcılar
- **Değişiklik kaydı · 21 Aralık 2026** · Ufuk Efe Kaya, ana README'yi Türkçe rehberle değiştirdi. Özgün metin [README.upstream.md](README.upstream.md) olarak korundu. Kurulum yardımcısı, örnek görsel, bağlantı ayarı ve Türkçe hata formu eklendi. MCP motoru değiştirilmedi.
- **Lisans** · [AGPL-3.0](LICENSE). [NOTICE](NOTICE) · [Lisans kapsamı](LICENSE-SCOPE.md) · [Üçüncü taraf bildirimleri](THIRD_PARTY_NOTICES.md). Bu değişiklikler de AGPL-3.0 kapsamındadır. Üretici yazılımları ve markaları kendi hak sahiplerine aittir.
