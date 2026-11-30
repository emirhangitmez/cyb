# Vardiya Takip · Kullanım Kılavuzu

Bakım atölyeleri için vardiya defteri ve iş takip uygulaması. Tarayıcıdan kullanılır, hiçbir bilgisayara program kurmaya gerek yoktur.

**Adres:** `http://SUNUCU-ADI:8000` (sunucu kurulumunda ekranda yazan adres). Masaüstüne kısayol olarak ekleyin.

---

## 1. Giriş

1. Adresi açın, size verilen **kullanıcı adı** ve **şifre** ile girin.
2. İlk girişten sonra sağ üstteki **Şifre** bağlantısından şifrenizi değiştirin.
3. Oturum 12 saat açık kalır. İşiniz bitince **Çıkış**'a basın.

Şifrenizi unutursanız admin'e haber verin, yeni şifre belirler.

---

## 2. Vardiya Defteri (herkes)

Üst menüden **Vardiya Defteri**.

**Vardiyaya başlarken:** En üstteki **Devreden açık işler** listesine bakın. Önceki vardiyanın bitiremediği işler buradadır.

**Devreden bir işi bitirdiyseniz:** Kutusuna ne yaptığınızı yazın ve **Tamamlandı**'ya basın.

**Yeni arıza yazmak için:** **+ Arıza kaydı ekle**.
- Tarih ve vardiya kendiliğinden gelir.
- **Postabaşı**, **Makine / Hat**, **Arıza**, **Yapılan iş** alanlarını doldurun.
- İş bittiyse **Tamamlandı**, bitmediyse **Devam ediyor** seçin. "Devam ediyor" kayıtlar bir sonraki vardiyanın en üstünde çıkar.
- Sonraki vardiyaya veya yöneticilere söylemek istediğiniz bir şey varsa **Not** alanına yazın.

**Eski günlere bakmak için:** Tarih kutusunu veya **‹ Önceki gün** / **Sonraki gün ›** düğmelerini kullanın.

Personel, formen ve mühendis sadece kendi atölyesini görür. Müdür hepsini görür.

---

## 3. İşler

Üst menüden **İşler**. Sekmeler:
- **Bana atananlar:** Size verilen açık işler.
- **Açık işler:** Atölyenizin bitmemiş işleri.
- **Onay bekleyenler:** Bitmiş, mühendis onayı bekleyen işler.
- **Bitenler:** Onaylanıp kapanmış işler.

Kırmızı çizgili iş **süresi dolmuş**, sarı çizgili iş **acil** demektir.

### Personel
1. Size iş atanınca sağ üstteki 🔔 zilde sayı çıkar ve sağ altta kısa bir uyarı görünür.
2. İşi açın, **İşe başladım**'a basın.
3. İş bitince ne yaptığınızı yazıp **İş bitti**'ye basın. İş mühendis onayına gider.
4. Sorun veya bekleyen parça varsa sağdaki **Not yaz** kutusunu kullanın.

### Formen
- **+ Yeni iş isteği** ile kendi atölyenize iş açabilirsiniz.
- Atölyenize gelen, kişi atanmamış işlerde bir personel seçip **Ata**'ya basın. Kişiyi sonradan **Değiştir** ile değiştirebilirsiniz.
- Formen işi onaylayamaz, onay mühendistedir.

### Mühendis (kendi atölyesi)
- Atölyenize iş açar, personel atar.
- **Onay bekleyenler** sekmesindeki işi açıp **Onayla ve kapat** ya da nedenini yazarak **Geri gönder** dersiniz.
- Süresi dolan işler için bildirim alırsınız.

### Müdür
- Tüm atölyeleri görür, iş açar, personel atayabilir.
- Onay hakkı vardır ama onay beklenmez, onayı mühendisler yapar.
- **Bildirim sadece kendi açtığınız iş bitip onaylandığında gelir.** Diğer aşamalar için bildirim gönderilmez.

### İş açarken
- **Ne yapılacak?** kısa ve net olsun (ör. "Pres 3 motor sargı ölçümü").
- **Bitiş süresi**ni gerçekçi verin. Süre dolunca atanan kişiye, formene ve mühendise bildirim gider.
- Kişiyi hemen atayabilir ya da boş bırakabilirsiniz. Boş bırakırsanız atölyenin formenine bildirim gider.

---

## 4. Admin paneli (sadece admin)

Üst menüden **Admin paneli**.
- **Kişiler:** **+ Yeni kişi** ile ad soyad, kullanıcı adı, şifre, **görev** ve **atölye** girin. Mühendis, formen ve personel için atölye zorunludur. İşten ayrılanı silmeyin, **Aktif** kutusunu kaldırın; geçmiş kayıtları korunur. **Şifre** bağlantısıyla yeni şifre verilir.
- **Görevler:** Müdür, Mühendis, Formen, Personel hazır gelir. Yeni görev (ör. "Postabaşı") ekleyip bir yetki seviyesine bağlayabilirsiniz.
- **Atölyeler:** Elektrik ve Mekanik hazır gelir, yenisi eklenebilir.

---

## 5. Sunucu kurulumu (bir kez, IT veya admin)

Sunucu, ağda **sürekli açık duran** bir Windows bilgisayardır.

1. Bilgisayara **Python 3.11 veya üstü** kurun (python.org). Kurulumda **"Add python.exe to PATH"** kutusunu işaretleyin.
2. Uygulama klasörünü sabit bir yere kopyalayın, örneğin `C:\VardiyaTakip`. Masaüstü veya OneDrive klasörü önerilmez.
3. Klasördeki **`sunucu_kurulum.bat`** dosyasına **sağ tıklayıp "Yönetici olarak çalıştır"** deyin. Kurulum şunları yapar:
   - Gerekli paketleri kurar ve veritabanını hazırlar.
   - İlk **admin** hesabını oluşturur (kullanıcı adı ve şifre sorar).
   - Güvenlik duvarında **8000** portunu açar (sadece iç ağ).
   - Sunucuyu **bilgisayar her açıldığında kendiliğinden başlatır**.
   - **Her gece 02:00'de yedek** alır.
4. Ekranda yazan adresi (`http://BILGISAYAR-ADI:8000`) diğer bilgisayarlarda tarayıcıda açıp deneyin.

Sunucu bilgisayarının ağ adresinin değişmemesi için IT'den **sabit IP** istemeniz önerilir.

**Sunucu dosyaları:**

| Dosya | Ne işe yarar |
|---|---|
| `sunucu_kurulum.bat` | İlk kurulum (yönetici olarak) |
| `sunucu_yeniden_baslat.bat` | Güncelleme sonrası sunucuyu yeniden başlatır (yönetici olarak) |
| `yedek_al.bat` | İstediğiniz an elle yedek alır |
| `sunucu_kaldir.bat` | Otomatik başlamayı, gece yedeğini ve güvenlik duvarı kuralını kaldırır; verileri silmez |
| `logs\` | Sunucu ve yedek kayıtları (sorun olursa buraya bakın) |

## 6. Yedekler ve geri yükleme

- Yedekler `yedekler` klasöründe `vardiya-YIL-AY-GÜN_SAAT.sqlite3` adıyla tutulur. **Son 30 gün** saklanır, eskileri silinir.
- Yedek klasörünü ara sıra başka bir diske veya ağ klasörüne de kopyalamanız önerilir.

**Geri yüklemek için:**
1. Görev Zamanlayıcı'da **Vardiya Takip > Sunucu** görevini **Sonlandır** ile durdurun.
2. Klasörde komut satırı açıp şunu yazın:
   `venv\Scripts\python.exe manage.py geri_yukle`
   Bu komut en yeni yedeği yükler. Belirli bir yedek için dosya adını ekleyin:
   `venv\Scripts\python.exe manage.py geri_yukle yedekler\vardiya-2026-12-01_0200.sqlite3`
3. Mevcut veriler önce `yedekler\geri-yukleme-oncesi.sqlite3` olarak saklanır.
4. **`sunucu_yeniden_baslat.bat`** ile sunucuyu tekrar başlatın.

## 7. Sık sorulanlar

- **Sayfa açılmıyor:** Sunucu bilgisayarı açık mı? Kendi bilgisayarında `http://localhost:8000` açılıyor mu? Açılıyorsa sorun ağda/güvenlik duvarındadır.
- **Başkasının eklediği kayıt görünmüyor:** Sayfalar 15-30 saniyede bir kendini yeniler. Beklemek istemezseniz F5'e basın.
- **"Yetkiniz yok" yazıyor:** O sayfa rolünüze kapalıdır. Yanlışlık olduğunu düşünüyorsanız admin görevinizi/atölyenizi kontrol etsin.
