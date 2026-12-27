# Kurulum ve test kaydı

27 Aralık 2026 · [Başlangıç](../README.md) · [Ortak kurulum](PLC-HMI.md) · [İki sunucu için deneme](TEK-ISTEK.md)

## Hangi sürümler kullanılıyor?

| Bileşen | Kaynak ve sınırlar |
|---|---|
| PLC kaynak kodu | [Arienax/gxworks-agent · 83de2c39](https://github.com/Arienax/gxworks-agent/tree/83de2c39f37dec89b69022cdcc3f23503862f7c1) · [AGPL-3.0](../LICENSE) |
| PLC Windows paketi | [v0.6.1](https://github.com/Arienax/gxworks-agent/releases/tag/v0.6.1) · [Etiketin kaynak revizyonu](https://github.com/Arienax/gxworks-agent/tree/da279ce17388b75615df3e7691420860fa307021). Bu sürümün kurulum ZIP'i 23 Aralık'ta yenilendi. |
| HMI | [Anisyo/gt3-mcp · 26eb43a2](https://github.com/Anisyo/gt3-mcp/tree/26eb43a2df03dcf7b2a68f298b256869c99b7200) · [MIT](gt3-mcp/LICENSE). 17 özgün dosya ayrı dizinde, içerikleri kaynak arşiviyle eşleşiyor. |

## Bu paket hazırlanırken

- GX Works Windows ZIP'i indirildi. 44.509.235 baytlık dosyanın SHA-256 değeri GitHub sürüm kaydıyla eşleşti. Dosya yapısı, sunucu ve GX Works3 adaptörünün konumu kontrol edildi. PowerShell yardımcısı doğru arşivi açtı ve yanlış özete sahip deneme arşivini reddetti.
- PowerShell testinde Türkçe karakter ve boşluk içeren dizin kullanıldı. Gerçek GX paketi ve HMI için sınama dosya yollarıyla üretilen JSON ve TOML aynı iki sunucuyu tanımladı. Eksik HMI yolları reddedildi. Bu test Windows kurulumunun tamamını çalıştırmaz.
- Linux üzerinde GOT sunucusu MCP üzerinden 11 araç bildirdi. Adres dönüştürme çağrısında D100 ve M100 karşılıkları geri okundu. Bu deneme yerel Python ile gerçekleştirildi. GT Designer3 DLL'leri kullanılmadı.
- Önceki GX Works2 dosya denemesinde FX3U/FX3UC örneğinin X0 girişi X3 yapıldı. Yeni dosya bağımsız oturumda geri okundu.

## Geliştiricilerin bildirdikleri

[Arienax](../README.upstream.md#gx-works3--gx3) FX5U üzerinde GX Works3 1.130.0.1 ile ladder derlemesi, uygulamayı kapatıp projeyi yeniden açma ve Simulator3 kontrolünün geçtiğini bildiriyor. [Anisyo](gt3-mcp/README.md) GOT2000 için yeni temel ekran, kopyalanan temel ekran ve yeni pencere ekranının GT Designer3 ile yeniden derlendiğini bildiriyor.

İki sunucunun proje çıktıları ayrıdır. Bu paketteki ortak görev örneği Windows'ta uçtan uca çalıştırılmadı. Fiziksel PLC, panel ve aralarındaki haberleşme sınanmadı. Bu depo Mitsubishi'nin resmî ürünü değildir.
