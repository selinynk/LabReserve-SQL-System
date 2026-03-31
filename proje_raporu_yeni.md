# Üniversite Laboratuvar Cihaz Rezervasyon Sistemi
## Proje Raporu / Sunumu (Örnek Şablona Göre Uyarlanmış Hali)

Aşağıdaki içerikleri, hocanızın size verdiği Word/PPT Şablonundaki ilgili başlıkların altına doğrudan kopyala-yapıştır yapabilirsiniz. (*Kırmızı renkli yerleri kendi bilgilerinize göre doldurunuz.*)

---

### SAYFA 1: KAPAK (Örnekteki Kapak Sayfası)

**T.C**
**KASTAMONU ÜNİVERSİTESİ**
**MÜHENDİSLİK MİMARLIK FAKÜLTESİ**
**BİLGİSAYAR MÜHENDİSLİĞİ**

**(Üniversite Logosu)**

**DERS KODU VE DERS ADI:** [Dersinizin Adı ve Kodunu Yazın, Örn: BSM305 Veritabanı Yönetim Sistemleri]
**PROJE ADI:** Üniversite Laboratuvar Cihaz Rezervasyon ve Kullanım Log Sistemi

**PROJE SAHİBİ**
[Öğrenci Numaranız] - [Adınız Soyadınız]

**KASTAMONU**
**2026**

---

### SAYFA 2: PROJE ALAN TANIMI VE KISITLAR

#### Proje Alan Tanımı

Günümüzde üniversite laboratuvarlarındaki cihazların (osiloskop, mikroskop, deney setleri vb.) kullanımı genellikle manuel kayıt defterleri ile veya sözlü olarak yürütülmektedir. Bu durum, cihazların aynı saatte birden fazla kişiye söz verilmesi (çakışma), arızalanan cihazların takibinin yapılamaması ve geçmişe dönük kullanım istatistiklerinin (hangi cihazın ne kadar sık kullanıldığı) hesaplanamaması gibi yönetimsel problemlere yol açmaktadır.

Bu proje kapsamında; manuel kayıt sistemini tamamen ortadan kaldırarak elektronik ve merkezi bir veri tabanı tabanlı "Laboratuvar Cihaz Rezervasyon ve Kullanım Log Sistemi" geliştirilmesi hedeflenmiştir. Bu sistem sayesinde öğrenciler ve akademisyenler, ihtiyaç duydukları cihazları önceden rezerve edebilecektir. Yapılacak uygulamanın avantajları şu şekilde sıralanabilir:

* Merkezi sistem ile cihaz rezervasyonlarındaki saat/tarih çakışmaları tamamen ortadan kalkmaktadır.
* Cihazlarda meydana gelebilecek arıza durumlarında sistem kayıtlarından (log) cihaza en son kimin eriştiği kesin olarak bilineceği için donanım güvenliği artmaktadır.
* Rol tabanlı yapı sayesinde (Öğrenci, Akademisyen) yetkisiz kişilerin kritik cihazlara rezervasyon yapması engellenebilmektedir.
* Hangi laboratuvarda hangi cihazların aktif veya arızalı olduğu yönetim tarafından anlık olarak raporlanabilmektedir.

#### Kabul ve Kısıtlar

Bilgi sisteminin veri tabanında tarama yapılacağı, cihazların, laboratuvarların ve kullanıcı verilerinin halihazırda sisteme kayıtlı veya sistem yöneticisi (Admin) tarafından kaydedilebilir olduğu varsayılmaktadır. Sisteme yeni kullanıcı, cihaz veya laboratuvar ekleme yetkisi sadece yetkili personelde (DBA veya Admin) bulunmaktadır.

Rezervasyon işleminin yapılabilmesi için kullanıcının sistemde "Akademisyen" veya "Ögrenci" rolüyle tanımlı olması zorunludur. Dolayısıyla KVKK kapsamında kimlik ve rol bilgilerinin gizliliğine ihtiyaç duyulmaktadır. 

Sistemdeki temel kısıtlar (İş Kuralları) şunlardır:
1. Bir cihaz, aynı tarih ve saat aralığında yalnızca bir kişi tarafından rezerve edilebilir.
2. Sadece "Aktif" durumdaki cihazlar rezerve edilebilir. "Arızalı" veya "Bakımda" olan cihazlar rezerve edilemez.
3. Her rezervasyon işlemi, sistemin `KullanimLoglari` tablosunda işlem saati ile birlikte kalıcı olarak kayıt altına alınacaktır.

---

### SAYFA 3: PROJE ZAMAN-İŞ ÇİZELGESİ (GANTT CHART) VE TABLOSU

*(Not: Bu kısmı örnekteki Excel / Gantt veya Tablo formatına göre Word'de bir tablo çizerek veya örnekteki Excel grafiğini uyarlayarak ekleyiniz. Örnek tarihler aşağıdadır)*

**Görevlerin Zamanlama Tablosu**

| GÖREVLER | Başlangıç Tarihi | Tamamlanma Süresi | Bitiş Tarihi |
| :--- | :--- | :--- | :--- |
| Proje Alan Tanımı, Kabul ve Kısıtların Belirlenmesi | 20.03.2026 | 3 Gün | 23.03.2026 |
| Proje İş-zaman Çizelgesinin Oluşturulması | 24.03.2026 | 2 Gün | 26.03.2026 |
| Ekip Organizasyon Şemasının Oluşturulması | 26.03.2026 | 1 Gün | 27.03.2026 |
| Risk Tablosunun Oluşturulması | 28.03.2026 | 2 Gün | 30.03.2026 |
| Kullanıcı Senaryolarının ve Etkileşim Diyagramlarının Oluşturulması | 31.03.2026 | 4 Gün | 04.04.2026 |
| Sözleşmelerin Hazırlanması | 05.04.2026 | 2 Gün | 07.04.2026 |
| Veritabanının Modellenmesi (ER Diyagramı ve Normalizasyon) | 08.04.2026 | 5 Gün | 13.04.2026 |
| Kullanıcı Ekranlarının Modellenmesi | 14.04.2026 | 3 Gün | 17.04.2026 |
| Veritabanının DDL ile Oluşturulması | 18.04.2026 | 2 Gün | 20.04.2026 |
| İleri Düzey SQL Programlama (View, Procedure, Trigger) | 21.04.2026 | 4 Gün | 25.04.2026 |
| Veri Analizi ve DML Sorgularının Yazılması | 26.04.2026 | 2 Gün | 28.04.2026 |
| Test ve Canlıya Alma | 29.04.2026 | 2 Gün | 01.05.2026 |

---

### SAYFA 4: PROJE GÖREVLERİ (SENARYOLAR VE UML)

| Sorumlusu | Görev |
| :--- | :--- |
| [Adınız Soyadınız] | Proje alan tanımı |
| [Adınız Soyadınız] | Kabul ve kısıtlar |
| [Adınız Soyadınız] | **Senaryo 1:** Yeni cihazın laboratuvara eklenmesi ve sisteme kaydı. |
| [Adınız Soyadınız] | **Senaryo 2:** Öğrencinin laboratuvarları ve boş cihazları listelemesi (Sorgulama). |
| [Adınız Soyadınız] | **Senaryo 3:** Kullanıcının seçtiği cihaza tarih/saat aralığı ile rezervasyon talebi oluşturması. |
| [Adınız Soyadınız] | **Senaryo 4:** Sistemin çakışma kontrolü yapması ve başarılıysa rezervasyonu onaylaması. |
| [Adınız Soyadınız] | **Senaryo 5:** Trigger mekanizması ile rezervasyonun Log tablolarına otomatik işlenmesi. |
| [Adınız Soyadınız] | **Senaryo 6:** Akademisyenin bozulan bir cihazın durumunu "Arızalı" olarak güncellemesi (Update). |
| [Adınız Soyadınız] | Gantt Diyagramı Çizimi |
| [Adınız Soyadınız] | Ekip Organizasyon şeması, Görev dağılımları |
| [Adınız Soyadınız] | Etkinlik (Activity) Diagram - Rezervasyon Oluşturma Süreci |
| [Adınız Soyadınız] | Etkinlik (Activity) Diagram - Cihaz Durumu Güncelleme |
| [Adınız Soyadınız] | Use Case (Kullanım Durumu) Diyagramı |
| [Adınız Soyadınız] | Veritabanı ER (Varlık İlişki) Diyagramı çizimi (SQL Server Management Studio üzerinden alınmıştır) |
| [Adınız Soyadınız] | Risk Tablosu |
| [Adınız Soyadınız] | Veritabanı Kodlaması (SQL DDL, DML, SP, Triggers) |
| [Adınız Soyadınız] | Proje Belgelerinin Dokümantasyonu ve Sunumu |

---

### SAYFA 5: RİSK TABLOSU

*(Word dosyanıza ekleyeceğiniz Risk tablosunun veritabanı projelerine uyarlanmış hali)*

| Risk ID | Adı | Türü / Grubu | Etkisi | Olasılık | Çözüm |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **1** | Aynı cihaza aynı anda birden fazla rezervasyon isteği gelmesi (Çakışma / Concurrency) | Süreç / Veri Tabanı | Çok | Yüksek | Transaction (İşlem kilitleri) ve Procedure içinde DATETIME kontrolü ile sistem mimarisi tasarlanmalıdır. |
| **2** | Yüksek boyutlu kullanım loglarının zamanla veritabanını şişirmesi ve performansı düşürmesi | Teknoloji / Ürün | Orta | Yüksek | Log tablolarına indekslemeler (Index) yapılmalı ve veri tabanında eski veriyi arşive aktaracak job'lar tasarlanmalıdır. |
| **3** | Kötü niyetli kullanıcıların veritabanına SQL Injection saldırısı yapması | Teknoloji | Çok | Düşük | Yazılım geliştirilirken Stored Procedure'ler ve parametrik sorgular kullanılacaktır. |
| **4** | Cihaz laboratuvarlar arası taşındığında 3NF Bütünlüğünün bozulma riski | Veri Modelleme | Çok | Düşük | Cihazların bulunduğu LabID doğrudan Foreign Key olarak tutulacak, güncelleme (Update/Cascade) testleri iyi yapılacaktır. |
| **5** | Sistemin devreye alınmasında kullanılacak sunucunun donanım yetersizliği (RAM/Disk) | Teknoloji / Ortam | Az | Düşük | Üniversite alt yapısına veya bulut (Cloud) sunuculara entegrasyon için fizibilite çıkarılacaktır. |
| **6** | Geliştirme süreci için belirlenen teslim tarihinin aksaması | İş Yönetimi | Çok | Orta | Gantt şemasına sıkı sıkıya uyulacak, projenin en kritik fazı olan ER modellemeye daha fazla efor harcanacaktır. |
| **7** | Kullanıcıların sistemi karmaşık bulması ve manuel kullanıma dönmek istemesi (Öğrenci Direnci) | Müşteri / Kullanıcı | Orta | Orta | Ekranlar sadece 3 tıkla rezervasyon yapılabilecek kadar basit Use Case'lerle tasarlanacaktır. |

---

### SAYFA 6: VERİTABANI TASARIMI (TABLOLAR, SÜTUNLAR VE VERİ TİPLERİ)

Bu bölümde sistemin temelini oluşturan 5 ana tablonun yapısı (DDL), içerdiği veri tipleri (Data Types) ve kısıtlamaları (Constraints) detaylandırılmıştır.

#### 1. Kullanicilar Tablosu
Sisteme giriş yapan, cihaz rezerve eden öğrenci ve akademisyenlerin bilgilerinin tutulduğu tablodur.
* **KullaniciID (PK):** `INT` - Otomatik artan (Identity 1,1) birincil anahtardır.
* **Ad:** `NVARCHAR(50)` - Kullanıcının adı.
* **Soyad:** `NVARCHAR(50)` - Kullanıcının soyadı.
* **Rol:** `NVARCHAR(20)` - Kullanıcının sistemdeki yetki seviyesi (Örn: Öğrenci, Akademisyen, Admin).

#### 2. Laboratuvarlar Tablosu
Üniversite bünyesinde cihazların barındığı fiziksel mekanların kaydını tutan tablodur.
* **LabID (PK):** `INT` - Otomatik artan (Identity 1,1) laboratuvar birincil anahtarı.
* **LabAdi:** `NVARCHAR(100)` - Laboratuvarın adı (Örn: Elektronik Labı).
* **Konum:** `NVARCHAR(100)` - Laboratuvarın binadaki konumu (Örn: A Blok Zemin Kat).

#### 3. Cihazlar Tablosu
Laboratuvarlara kayıtlı olan donanımların ve anlık durumlarının (Aktif/Arızalı) tutulduğu tablodur. `LabID` üzerinden `Laboratuvarlar` tablosu ile 1:N (Bire-Çok) ilişkisine sahiptir.
* **CihazID (PK):** `INT` - Otomatik artan (Identity 1,1) cihaz birincil anahtarı.
* **LabID (FK):** `INT` - Cihazın hangi laboratuvarda bulunduğunu gösteren Yabancı Anahtar.
* **CihazAdi:** `NVARCHAR(100)` - Cihazın marka/modeli (Örn: Dijital Osiloskop).
* **Durum:** `NVARCHAR(20)` - Cihazın o an rezerve edilmeye uygun olup olmadığını belirtir (Aktif, Arızalı, Bakımda vs.).

#### 4. Rezervasyonlar Tablosu
Sistemdeki en kritik tablomuzdur. Hangi kullanıcının, hangi cihazı, hangi tarih-saat aralığında kiraladığını tutar. `Kullanicilar` ve `Cihazlar` tabloları ile ilişkili N:N (Çoğa-Çok) çözüm tablosudur.
* **RezervasyonID (PK):** `INT` - Otomatik artan rezervasyon numarası.
* **KullaniciID (FK):** `INT` - Rezervasyonu yapan kullanıcının referans anahtarı.
* **CihazID (FK):** `INT` - Rezerve edilen cihazın referans anahtarı.
* **BaslangicZamani:** `DATETIME` - Cihazın kullanımına başlanacak tarih ve saat.
* **BitisZamani:** `DATETIME` - Cihazın iade edileceği tarih ve saat.

#### 5. KullanimLoglari Tablosu
Güvenlik ve hesap verilebilirlik (Accountability) için tasarlanmış bağımsız log tablosudur. Trigger'lar vasıtasıyla sistemdeki işlemler buraya otomatik kaydedilir.
* **LogID (PK):** `INT` - Log işlem numarası.
* **Mesaj:** `NVARCHAR(500)` - Yapılan işlemin (Örn: Yeni Cihaz Eklendi, Rezervasyon Yapıldı) detay metni.
* **IslemTarihi:** `DATETIME` - İşlemin sistem saatine göre ne zaman yapıldığı (`DEFAULT GETDATE()` kısıtlaması ile otomatik atanır).

---

### SAYFA 7 VE SONRASI: İLERİ DÜZEY SQL İŞLEMLERİ (TRIGGER VE STORED PROCEDURE)
*(Buradan sonraki kısımları hocanın istediği teknik isterler doğrultusunda sunuma eklemelisiniz)*

**1. Veritabanı Kavramsal Tasarımı (ER Diyagramı)**
*(SSMS'teki diyagram ekran görüntünüzü ekleyin)*

**2. İş Kurallarını Sağlayan Gelişmiş Özellikler (Trigger ve Stored Procedure)**
Aşağıdaki SQL Trigger'ı sistemin en önemli gereksinimlerinden biri olan "Loglama (Kayıt tutma)" işlemini otomatikleştirir;
```sql
CREATE TRIGGER trg_RezervasyonEklendi
ON Rezervasyonlar
AFTER INSERT
AS
BEGIN
    DECLARE @Kullanici INT, @Cihaz INT;
    SELECT @Kullanici = KullaniciID, @Cihaz = CihazID FROM inserted;
    
    INSERT INTO KullanimLoglari (Mesaj)
    VALUES ('Yeni Rezervasyon yapıldı. Kullanıcı ID:' + CAST(@Kullanici AS NVARCHAR(10)) 
            + ' Cihaz ID:' + CAST(@Cihaz AS NVARCHAR(10)));
END
```
Yukarıdaki Trigger sayesinde, rezervasyon yapıldığı anda kimseye ihtiyaç duymadan güvenlik açısından sistem günlüğüne bir satır kayıt atılmaktadır.
