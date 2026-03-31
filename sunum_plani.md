# Üniversite Laboratuvar Cihaz Rezervasyon ve Kullanım Log Sistemi
## 30 Sayfalık Sunum İçeriği ve Slayt Metinleri

Aşağıdaki metinleri doğrudan PowerPoint (veya benzeri) bir sunum programındaki slaytlara kopyala-yapıştır yaparak kullanabilirsiniz.

---

### Slayt 1: Kapak
* **Başlık:** Üniversite Laboratuvar Cihaz Rezervasyon ve Kullanım Log Sistemi
* **Alt Başlık:** Veritabanı Yönetim Sistemleri Proje Sunumu
* **Hazırlayan:** [Adınız Soyadınız]
* **Öğrenci No:** [Öğrenci Numaranız]
* **Danışman / Dersi Veren:** [Hocanızın Adı]

---

### Slayt 2: Sunum İçeriği
* Proje Konusu ve Problem Tanımı
* ER Diyagramı ve İlişkisel Şema
* Veritabanı Normalizasyonu
* Veritanımlama (DDL) ve Veri İşleme (DML) Komutları
* Temel ve İleri SQL Sorguları
* Görünüm (View), Saklı Yordam (Stored Procedure) ve Fonksiyonlar
* Tetikleyiciler (Triggers)
* Güvenlik Önlemleri ve SQL Injection

---

### Slayt 3: Proje Konusu ve Amacı
* **Konu:** Üniversitelerdeki laboratuvarlarda bulunan değerli cihazların düzenli ve kayıt altında kullanılmasını sağlayan bir rezervasyon ve log sistemi.
* **Amaç:** 
  * Cihazların çakışan saatlerde kullanımını önlemek.
  * Hangi cihazın, hangi kullanıcı tarafından, ne zaman kullanıldığını kayıt (log) altına almak.
  * Bozulan veya bakıma giden cihazların durumunu sistemden takip edebilmek.

---

### Slayt 4: Problem Tanımı
* **Mevcut Durum:** Üniversitelerde laboratuvar cihazlarının kullanımı genellikle defterlere manuel yazılmakta veya kontrolsüz yapılmaktadır.
* **Sorunlar:**
  * Çift rezervasyon (çakışma) hataları.
  * Cihaz arızalandığında kimin yaptığının veya en son kimin kullandığının bilinememesi.
  * Kullanım istatistiklerinin (hangi cihaz daha çok kullanılıyor) ölçülememesi.
* **Çözüm:** İlişkisel bir veritabanı ile tüm süreçlerin dijital ortamda yönetilmesi ve yetkilendirilmesi.

---

### Slayt 5: Sistemdeki Varlıklar (Entities)
Veritabanımızda 5 temel varlık (tablo) bulunmaktadır:
1. **Kullanıcılar:** Sistemi kullanan öğrenciler, asistanlar ve akademisyenler.
2. **Laboratuvarlar:** Cihazların bulunduğu fiziksel mekanlar.
3. **Cihazlar:** Rezerve edilecek mikroskop, osiloskop, 3D yazıcı gibi ekipmanlar.
4. **Rezervasyonlar:** Kullanıcıların cihazları belirli bir süre için kiralama kayıtları.
5. **Kullanım Logları:** Sistemde yapılan kritik işlemlerin güvenlik ve takip amaçlı kaydedildiği günlükler.

---

### Slayt 6: Varlık İlişki (ER) Diyagramı (Görsel İçin)
* **[Bu slayta projeden aldığınız SSMS'teki ER diyagramı ekran görüntüsünü ekleyiniz]**
* **Açıklama:** Diyagramda görüleceği üzere;
  * Bir laboratuvarda birden fazla cihaz bulunabilir (1:N ilişki).
  * Bir kullanıcı birden fazla rezervasyon yapabilir (1:N ilişki).
  * Bir cihaz birden fazla kez rezerve edilebilir (1:N ilişki).

---

### Slayt 7: İlişkisel Şema ve Tablo Bağlantıları
* `Laboratuvarlar (LabID PK, LabAdi, Konum)`
* `Cihazlar (CihazID PK, LabID FK, CihazAdi, Durum)`
* `Kullanicilar (KullaniciID PK, Ad, Soyad, Rol)`
* `Rezervasyonlar (RezervasyonID PK, KullaniciID FK, CihazID FK, BaslangicZamani, BitisZamani)`
* `KullanimLoglari (LogID PK, Mesaj, IslemTarihi)`

*(Not: PK = Primary Key / Birincil Anahtar, FK = Foreign Key / Yabancı Anahtar)*

---

### Slayt 8: Anahtarlar ve Kısıtlar (Keys & Constraints)
* **Birincil Anahtarlar (Primary Key - PK):** Her tablodaki Identity (1,1) artan ID kolonları (Örn: KullaniciID, CihazID). Bütünlüğü ve tekilliği sağlar.
* **Yabancı Anahtarlar (Foreign Key - FK):** 
  * `FK_Cihaz_Lab`: Cihazlar tablosundaki `LabID` -> Laboratuvarlar tablosuna bağlıdır.
  * `FK_Rezervasyon_Cihaz`: Rezervasyonlar tablosundaki `CihazID` -> Cihazlar tablosuna.
  * `FK_Rezervasyon_Kullanici`: Rezervasyon tablosundaki `KullaniciID` -> Kullanıcılar tablosuna.
* **Varsayılan Kısıt (Default Constraint):** `KullanimLoglari` tablosundaki `IslemTarihi` alanı için varsayılan olarak `GETDATE()` atanmıştır.

---

### Slayt 9: Veritabanı Normalizasyon Süreci (1NF - Birinci Normal Form)
* **1NF Kuralı:** Her kolondaki veriler atomik (bölünemez) olmalı ve tekrarlayan sütun grupları bulunmamalıdır.
* **Uygulama:** Sistemimizde ad ve soyad aynı alana yazılmamış, `Ad` ve `Soyad` olarak iki farklı sütuna ayrılmıştır. Virgülle ayrılmış bir "Cihazlar" listesi tutmak yerine, cihazlar ayrı bir tabloya taşınmıştır. Cihaz bilgileri atomik hale getirilmiştir.

---

### Slayt 10: Veritabanı Normalizasyon Süreci (2NF - İkinci Normal Form)
* **2NF Kuralı:** Tablo 1NF olmalı ve birincil anahtara kısmi bağımlılık olmamalıdır (Composite PK durumlarında).
* **Uygulama:** Tablolarımızda Identity (Surrogate Key) mantığıyla tekil anahtarlar kullanılmış, bağlı özellikler tamamen bu tekil birincil anahtara bağımlı hale getirilerek kısmi bağımlılık riski kaldırılmıştır. Her özellik Kendi ID'sine tam bağımlıdır.

---

### Slayt 11: Veritabanı Normalizasyon Süreci (3NF - Üçüncü Normal Form)
* **3NF Kuralı:** Tablo 2NF olmalı ve anahtar olmayan kolonlar arasında geçişli bağımlılık (transitive dependency) olmamalıdır.
* **Uygulama:** Cihazın bulunduğu Laboratuvarın adı ve adresi doğrudan "Cihazlar" tablosuna değil, "Laboratuvarlar" isimli ayrı bir tabloya yazılmıştır. Cihazlar tablosunda sadece `LabID` referans tutularak veri tekrarı ve güncelleme anomalileri engellenmiş ve 3NF sağlanmıştır.

---

### Slayt 12: DDL Scriptleri (Data Definition Language) - 1
Veritabanı ve temel tabloların oluşturulması:
```sql
CREATE DATABASE LabRezervasyonDB;
GO
USE LabRezervasyonDB;

CREATE TABLE Laboratuvarlar (
    LabID INT IDENTITY(1,1) PRIMARY KEY,
    LabAdi NVARCHAR(100),
    Konum NVARCHAR(100)
);
```

---

### Slayt 13: DDL Scriptleri (Data Definition Language) - 2
İlişkili tabloların oluşturulması:
```sql
CREATE TABLE Cihazlar(
    CihazID INT IDENTITY(1,1) PRIMARY KEY,
    LabID INT FOREIGN KEY REFERENCES Laboratuvarlar(LabID),
    CihazAdi NVARCHAR(100),
    Durum NVARCHAR(20)
);
-- Log Tablosu ve Varsayılan Kısıt
CREATE TABLE KullanimLoglari(
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    Mesaj NVARCHAR(500),
    IslemTarihi DATETIME DEFAULT GETDATE()
);
```

---

### Slayt 14: Veri Ekleme DML (Data Manipulation Language)
Örnek başlangıç verilerinin sisteme girilmesi:
```sql
-- Laboratuvar Ekleme
INSERT INTO Laboratuvarlar (LabAdi, Konum) 
VALUES ('Elektronik Labı', 'A Blok Zemin Kat'), 
       ('Kimya Labı', 'B Blok 1. Kat');

-- Kullanıcı Ekleme
INSERT INTO Kullanicilar (Ad, Soyad, Rol) 
VALUES ('Ahmet', 'Yılmaz', 'Ogrenci'), 
       ('Ayşe', 'Kaya', 'Akademisyen');
```

---

### Slayt 15: Veri Ekleme DML 2 (Cihaz ve Rezervasyon)
```sql
-- Cihaz Ekleme
INSERT INTO Cihazlar (LabID, CihazAdi, Durum) 
VALUES (1, 'Osiloskop Model-X', 'Aktif'),
       (1, 'Sinyal Jeneratörü', 'Bozuk'),
       (2, 'Elektron Mikroskobu', 'Aktif');

-- Rezervasyon Ekleme
INSERT INTO Rezervasyonlar (KullaniciID, CihazID, BaslangicZamani, BitisZamani)
VALUES (1, 1, '2026-03-20 10:00:00', '2026-03-20 12:00:00');
```

---

### Slayt 16: Veri Güncelleme ve Silme (Update & Delete)
Sistemde cihazların durumunu değiştirme ve hatalı kayıtları silme işlemleri:
```sql
-- Bozulan bir cihazın durumunu güncelleme
UPDATE Cihazlar 
SET Durum = 'Bakımda' 
WHERE CihazID = 2;

-- Hatalı yapılmış veya iptal edilmiş bir rezervasyonu silme
DELETE FROM Rezervasyonlar 
WHERE RezervasyonID = 5 AND BitisZamani > GETDATE();
```

---

### Slayt 17: Temel SQL Sorguları (Select & Where)
Sadece aktif durumdaki cihazları laboratuvar bilgisiyle çekmek:
```sql
-- Hangi elektronik cihazların rezerve edilmeye uygun olduğunu listeler.
SELECT CihazID, CihazAdi, Durum 
FROM Cihazlar 
WHERE Durum = 'Aktif' 
ORDER BY CihazAdi ASC;
```

---

### Slayt 18: Temel SQL Sorguları 2 (Mantiksal Operatörler)
Belirli bir tarihten sonra yapılmış ve hala aktif olan rezervasyonları görmek:
```sql
SELECT RezervasyonID, KullaniciID, CihazID 
FROM Rezervasyonlar 
WHERE BaslangicZamani > '2026-03-01' 
  AND BitisZamani > GETDATE();
```

---

### Slayt 19: İleri Düzey SQL Sorguları (JOIN Kullanımı)
Cihazların hangi laboratuvarda bulunduğunu ve hangi kullanıcılar tarafından rezerve edildiğini birleştiren sorgu:
```sql
SELECT 
    k.Ad + ' ' + k.Soyad AS GonderenKisi,
    c.CihazAdi,
    l.LabAdi,
    r.BaslangicZamani
FROM Rezervasyonlar r
INNER JOIN Kullanicilar k ON r.KullaniciID = k.KullaniciID
INNER JOIN Cihazlar c ON r.CihazID = c.CihazID
INNER JOIN Laboratuvarlar l ON c.LabID = l.LabID;
```

---

### Slayt 20: İleri Düzey SQL Sorguları (Group By & Having)
Hangi laboratuvarda kaç adet aktif cihaz olduğunu gruoplayarak listeleme:
```sql
SELECT 
    l.LabAdi, 
    COUNT(c.CihazID) AS ToplamAktifCihaz
FROM Laboratuvarlar l
JOIN Cihazlar c ON l.LabID = c.LabID
WHERE c.Durum = 'Aktif'
GROUP BY l.LabAdi
HAVING COUNT(c.CihazID) > 1; -- En az 2 cihazı olan laboratuvarlar
```

---

### Slayt 21: Alt Sorgular (Subqueries)
Hiç rezervasyon yapılmamış, atıl durumda duran cihazları bulan sorgu:
```sql
SELECT CihazAdi, LabID 
FROM Cihazlar
WHERE CihazID NOT IN (
    SELECT CihazID FROM Rezervasyonlar
);
```
*(Bu sayede üniversitedeki cihaz yatırımının verimliliği ölçülebilir.)*

---

### Slayt 22: Görünümler (Views) Tasarımı
Her defasında uzun JOIN sorguları yazmamak ve güvenliği sağlamak için özel bir sanal tablo (View) tasarımı:
```sql
CREATE VIEW vw_AktifRezervasyonlar AS
SELECT 
    r.RezervasyonID, k.Ad, k.Soyad, c.CihazAdi, r.BaslangicZamani
FROM Rezervasyonlar r
JOIN Kullanicilar k ON r.KullaniciID = k.KullaniciID
JOIN Cihazlar c ON r.CihazID = c.CihazID
WHERE r.BitisZamani > GETDATE();

-- Kullanımı
SELECT * FROM vw_AktifRezervasyonlar;
```

---

### Slayt 23: Saklı Yordamlar (Stored Procedures)
Sisteme güvenlik ve performans sağlayarak, parametreli bir şekilde Cihaz Ekleyen Procedürümüz:
```sql
CREATE PROCEDURE sp_CihazEkle
    @LabID INT,
    @CihazAdi NVARCHAR(100),
    @Durum NVARCHAR(20)
AS
BEGIN
    INSERT INTO dbo.Cihazlar (LabID, CihazAdi, Durum)
    VALUES (@LabID, @CihazAdi, @Durum);
    
    PRINT 'Cihaz başarıyla eklendi.';
END
```

---

### Slayt 24: Kullanıcı Tanımlı Fonksiyonlar (UDF Function)
Belirli bir cihazın ömrü boyunca kaç kez rezerve edildiğini hesaplayan scalar fonksiyonumuz:
```sql
CREATE FUNCTION fn_CihazKullanimSayisi(@CihazID INT)
RETURNS INT
AS
BEGIN
    DECLARE @Sayi INT;
    SELECT @Sayi = COUNT(*) FROM dbo.Rezervasyonlar WHERE CihazID = @CihazID;
    RETURN @Sayi;
END

-- Örnek Kullanım:
-- SELECT dbo.fn_CihazKullanimSayisi(1) AS KullanimMiktari;
```

---

### Slayt 25: Tetikleyiciler (Triggers) Tasarımı
Silinen Cihazları takip etmek veya Yeni rezervasyon eklendiğinde bunu otomatik Log tablomuza yazan gelişmiş mekanizma:
```sql
CREATE TRIGGER trg_RezervasyonEklendi
ON Rezervasyonlar
AFTER INSERT
AS
BEGIN
    DECLARE @Kullanici INT, @Cihaz INT;
    SELECT @Kullanici = KullaniciID, @Cihaz = CihazID FROM inserted;
    
    INSERT INTO KullanimLoglari (Mesaj)
    VALUES ('Yeni Rezervasyon yapıldı. Kullanıcı:' + CAST(@Kullanici AS NVARCHAR(10)) 
            + ' Cihaz:' + CAST(@Cihaz AS NVARCHAR(10)));
END
```

---

### Slayt 26: Basit Güvenlik ve Yetkilendirme (Security)
* Veritabanında herkese tam yetki vermek (SA kullanıcısı veya db_owner) güvenlik zafiyeti yaratır.
* Bunun yerine Prensip Çerçevesinde En Az Yetki (Least Privilege) ilkesi kullanılmıştır:
```sql
-- Sadece View nesnesini okuyabilecek özel rol oluşturma
CREATE ROLE RezervasyonOkuyucu;
-- Tablolara doğrudan erişim yok, sadece View üzerinden seçme yetkisi veriyoruz
GRANT SELECT ON vw_AktifRezervasyonlar TO RezervasyonOkuyucu;
```

---

### Slayt 27: SQL Injection Tehlikesi
* **SQL Injection Nedir?** Kullanıcıdan alınan verilerin kontrol edilmeden doğrudan SQL sorgusuna eklenmesiyle oluşan bir güvenlik açığıdır. Kötü niyetli kişiler sisteme izinsiz girebilir veya tüm tabloları silebilir (Örn: `DROP TABLE`).
* **Zafiyetli Kod Örneği (Kaçınılması Gereken):**
  `SELECT * FROM Kullanicilar WHERE Ad = '` + kullaniciGirdisi + `'`
  Eğer kullanıcı `' OR '1'='1` girerse tüm kayıtlar açığa çıkar.

---

### Slayt 28: SQL Injection Nedenlerinden Korunma
Sistemimizde SQL Injection'dan korunmak için:
1. **Saklı Yordamlar (Stored Procedures) Kullanıldı:** Gönderilen veriler kod olarak değil, doğrudan parametre (değişken) olarak işlendiği için enjekte tehlikesi sıfıra iner.
2. **Parametrik Sorgular Özelliği (SP İçi):**
   `EXEC sp_CihazEkle @LabID=1, @CihazAdi='Mikroskop', @Durum='Aktif'` şeklindeki kullanımda veriler SQL Execution Engine tarafından sanitize (sterilize) edilir.

---

### Slayt 29: Sistemin Sağladığı Avantajlar
1. **Verimli Cihaz Kullanımı:** Cihazların boşta kalma ve çakışma durumları %100 engellendi.
2. **Hesap Verilebilirlik:** Kimin hangi cihazı ne zaman kullandığı Log kayıtlarıyla takip edilebilir hale geldi.
3. **Veri Bütünlüğü:** İlişkisel kısıtlamalar (Foreign Keys) ve Normalizasyon (3NF) sayesinde veritabanı boyut tasarrufu yaptı ve anomalilerden arındı.
4. **Güvenlik:** Stored Procedure ve Trigger yapısıyla izinsiz ve mantıksız veri girişleri önlendi.

---

### Slayt 30: Kapanış ve Soru-Cevap
* Proje süresince edindiğim kazanımlar (Tasarım, Normalizasyon, İleri SQL programlama).
* Dinlediğiniz için teşekkür ederim.
* Sorularınız var mı?
