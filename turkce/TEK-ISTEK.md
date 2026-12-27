# Tek istekle PLC ve operatör ekranı

[İki sunucuyu kurun](PLC-HMI.md) · [Ana sayfa](../README.md)

## 1. Önce ikisinin de bağlandığını görün

Yeni bir sohbet açın. Aşağıdaki isteği gönderin. Bu adım proje dosyası gerektirmez.

```text
Aynı oturumda iki sunucuyu sırayla çağır. mitsubishi-gxworks üzerinden list_projects ile yalnızca proje sayısını bildir. Sonra mitsubishi-got üzerinden gt3_device_codec aracına items=["D100","M100","M101"] ver. Sunucu adlarıyla birlikte ham dönüşleri özetle. Dosya değiştirme, cihaz veya simülatör bağlantısı açma. Bir araç yoksa adını yaz ve sonucu uydurma.
```

Boş proje listesi normaldir. HMI yanıtında `D100 → 83.640/i`, `M100 → 13.64/b` ve `M101 → 13.65/b` eşleşmelerini arayın.

## 2. Tek talimatı kopyalayın

Bu eğitim örneğinde bir ekrandaki buton basılıyken lamba yanar. Komut ve durum ayrı bitlerdir. Fiziksel çıkış kullanılmaz. GT Designer3 ile uyumlu, PLC bağlantı türü önceden seçilmiş boş bir GOT2000 eğitim projesini `C:\MCP\Deneme\Panel.GTX` olarak kaydedip editörde kapatın. Gerekirse aşağıdaki yolu ve modeli değiştirin. Yeni, boş bir PLC çalışma alanı seçin.

```text
Tek bir çevrimdışı eğitim örneği hazırla. İki MCP sunucusunu bu sırayla kullan. Hedef GX Works3 / FX5U ve GOT2000. Kaynak HMI kopyam C:\MCP\Deneme\Panel.GTX. Her iki aracı ve gerekli yerel yazılımları baştan kontrol et. Orijinal dosyaları, mevcut projeleri ve bağlantı ayarlarını değiştirme. Donanıma bağlanma, aktarım yapma, fiziksel çıkış kullanma.

1. Önce mitsubishi-got ile gt3_info ve gt3_devices çağır. Panel kopyasının model, çözünürlük ve adreslerini incele. Mevcut PLC seçimiyle uyumsuzluk varsa veya M100 / M101 zaten kullanılıyorsa dur ve açıkla. Yeni bir temel ekran için boş bir numara bul.
2. mitsubishi-gxworks ile yeni bir FX5U eğitim projesi oluştur. Proje adı IsikDeneme olsun. M100 anlık buton komutu, M101 lamba durumu. Normalde açık M100 kontağı M101 normal bobinini sürsün. Mühürleme, SET ve gerçek giriş/çıkış kullanma. Modeli ve ladder ağını doğrula. Ayrı bir .gx3 çıktısı kaydet, yeniden oku ve iki adresi kaynaktan kontrol et. Desteklenmeyen işlemi başarılı sayma.
3. Kaydedilen PLC programındaki adresleri kullan. mitsubishi-got ile gt3_edit çağır. Boş numarada yeni temel ekran oluştur. Panel boyutuna sığan, birbirine değmeyen bir BASILI TUT butonu (switch_bit, mode=momentary, M100) ve bir DURUM lambası (lamp, M101) ekle. Ayrı bir Panel_Isik.GTX dosyasına yaz. Çıktı varsa üzerine yazma. Şema denetimini açık tut.
4. Yeni .GTX dosyasını gt3_screen_read, gt3_devices ve gt3_check ile yeniden oku. PLC ile HMI üzerinde okuduğun adresleri eşleştir. İki çıktı yolunu, ekran numarasını, buton ve lambanın adreslerini ve yapılan kontrolleri bir tabloyla ver. Kaydetme, geri okuma, derleme ve simülasyonu ayrı ayrı raporla. Bir adım durursa hangi çıktının gerçekten oluştuğunu ve eksik gereksinimi yaz.
```

## 3. Sonucu nasıl okuyacaksınız?

| İşlev | GX Works3 | GT Designer3 | Beklenti |
|---|---|---|---|
| Anlık komut | M100 kontak | M100 buton | Basılıyken 1, bırakıldığında 0 |
| Yazılım durumu | M101 bobin | M101 lamba | M100 durumunu izler |

Bu tablo beklenen mantığı gösterir. Geri okuma ile adresler doğrulanabilir. Çalışma davranışını doğrulamak için uygun simülatör, bağlantı ayarı ve ayrı bir deneme gerekir. GOT ekranı başlangıç ekranı yapılmaz. GT Designer3 içinde raporlanan yeni sayfayı açın. Eğitim projesi dışında kullanmadan önce bağımsız mühendislik kontrolü gerekir.
