$pwd = "C:\Users\HUAWEI\Desktop"
$docPath = Join-Path $pwd "Proje_Sunum_Raporu.docx"

$word = New-Object -ComObject Word.Application
$word.Visible = $false
$doc = $word.Documents.Add()
$selection = $word.Selection

$selection.Font.Name = "Times New Roman"
$selection.Font.Size = 12

# Sayfa 1: Kapak
$selection.ParagraphFormat.Alignment = 1 # Center
$selection.Font.Bold = $true
$selection.TypeText("T.C")
$selection.TypeParagraph()
$selection.TypeText("KASTAMONU ÜNİVERSİTESİ")
$selection.TypeParagraph()
$selection.TypeText("MÜHENDİSLİK MİMARLIK FAKÜLTESİ")
$selection.TypeParagraph()
$selection.TypeText("BİLGİSAYAR MÜHENDİSLİĞİ")
$selection.TypeParagraph()
$selection.TypeParagraph()
$selection.TypeParagraph()

$selection.Font.Bold = $false
$selection.TypeText("(Buraya Kastamonu Üniversitesi Logosunu Ekleyiniz)")
$selection.TypeParagraph()
$selection.TypeParagraph()
$selection.TypeParagraph()

$selection.Font.Bold = $true
$selection.TypeText("DERS KODU VE DERS ADI")
$selection.TypeParagraph()
$selection.TypeParagraph()
$selection.TypeText("PROJE ADI: Üniversite Laboratuvar Cihaz Rezervasyon ve Kullanım Log Sistemi")
$selection.TypeParagraph()
$selection.TypeParagraph()
$selection.TypeParagraph()
$selection.TypeText("PROJE SAHİBİ")
$selection.TypeParagraph()
$selection.Font.Color = 255 # Red
$selection.TypeText("Okul No Ad Soyad")
$selection.Font.Color = 0 # Black
$selection.TypeParagraph()
$selection.TypeParagraph()
$selection.TypeParagraph()
$selection.TypeText("KASTAMONU")
$selection.TypeParagraph()
$selection.TypeText("2026")

$selection.InsertBreak(7) # wdPageBreak

# Sayfa 2
$selection.ParagraphFormat.Alignment = 0 # Left
$selection.Font.Bold = $true
$selection.Font.Size = 14
$selection.TypeText("Proje Alan Tanımı")
$selection.TypeParagraph()
$selection.Font.Bold = $false
$selection.Font.Size = 11

$text1 = "Günümüzde üniversite laboratuvarlarındaki cihazların (osiloskop, mikroskop, deney setleri vb.) kullanımı genellikle manuel kayıt defterleri ile veya sözlü olarak yürütülmektedir. Bu durum, cihazların aynı saatte birden fazla kişiye söz verilmesi (çakışma), arızalanan cihazların takibinin yapılamaması ve geçmişe dönük kullanım istatistiklerinin (hangi cihazın ne kadar sık kullanıldığı) hesaplanamaması gibi yönetimsel problemlere yol açmaktadır.

Bu proje kapsamında; manuel kayıt sistemini tamamen ortadan kaldırarak elektronik ve merkezi bir veri tabanı tabanlı 'Laboratuvar Cihaz Rezervasyon ve Kullanım Log Sistemi' geliştirilmesi hedeflenmiştir. Bu sistem sayesinde öğrenciler ve akademisyenler, ihtiyaç duydukları cihazları önceden rezerve edebilecektir. Yapılacak uygulamanın avantajları şu şekilde sıralanabilir:

- Merkezi sistem ile cihaz rezervasyonlarındaki saat/tarih çakışmaları tamamen ortadan kalkmaktadır.
- Cihazlarda meydana gelebilecek arıza durumlarında sistem kayıtlarından (log) cihaza en son kimin eriştiği kesin olarak bilineceği için donanım güvenliği artmaktadır.
- Rol tabanlı yapı sayesinde (Öğrenci, Akademisyen) yetkisiz kişilerin kritik cihazlara rezervasyon yapması engellenebilmektedir.
- Hangi laboratuvarda hangi cihazların aktif veya arızalı olduğu yönetim tarafından anlık olarak raporlanabilmektedir."

$selection.TypeText($text1)
$selection.TypeParagraph()
$selection.TypeParagraph()

$selection.Font.Bold = $true
$selection.Font.Size = 14
$selection.TypeText("Kabul ve Kısıtlar")
$selection.TypeParagraph()
$selection.Font.Bold = $false
$selection.Font.Size = 11

$text2 = "Bilgi sisteminin veri tabanında tarama yapılacağı, cihazların, laboratuvarların ve kullanıcı verilerinin halihazırda sisteme kayıtlı veya sistem yöneticisi (Admin) tarafından kaydedilebilir olduğu varsayılmaktadır. Sisteme yeni kullanıcı, cihaz veya laboratuvar ekleme yetkisi sadece yetkili personelde (DBA veya Admin) bulunmaktadır.

Rezervasyon işleminin yapılabilmesi için kullanıcının sistemde 'Akademisyen' veya 'Ögrenci' rolüyle tanımlı olması zorunludur. Dolayısıyla KVKK kapsamında kimlik ve rol bilgilerinin gizliliğine ihtiyaç duyulmaktadır. 

Sistemdeki temel kısıtlar (İş Kuralları) şunlardır:
1. Bir cihaz, aynı tarih ve saat aralığında yalnızca bir kişi tarafından rezerve edilebilir.
2. Sadece 'Aktif' durumdaki cihazlar rezerve edilebilir. 'Arızalı' veya 'Bakımda' olan cihazlar rezerve edilemez.
3. Her rezervasyon işlemi, sistemin KullanimLoglari tablosunda işlem saati ile birlikte kalıcı olarak kayıt altına alınacaktır."

$selection.TypeText($text2)
$selection.InsertBreak(7)

# Sayfa 3
$selection.Font.Bold = $true
$selection.Font.Size = 14
$selection.TypeText("Proje Zaman-İş Çizelgesi")
$selection.TypeParagraph()
$selection.Font.Bold = $false
$selection.Font.Size = 11

$table1 = $doc.Tables.Add($selection.Range, 13, 4)
$table1.Borders.Enable = $true
$table1.Cell(1,1).Range.Text = "GÖREVLER"
$table1.Cell(1,2).Range.Text = "Başlangıç Tarihi"
$table1.Cell(1,3).Range.Text = "Tamamlanma Süresi"
$table1.Cell(1,4).Range.Text = "Bitiş Tarihi"

$tasks = @(
    "Proje Alan Tanımı, Kabul ve Kısıtların Belirlenmesi",
    "Proje İş-zaman Çizelgesinin Oluşturulması",
    "Ekip Organizasyon Şemasının Oluşturulması",
    "Risk Tablosunun Oluşturulması",
    "Kullanıcı Senaryolarının ve Etkileşim Diyagramlarının Oluşturulması",
    "Sözleşmelerin Hazırlanması",
    "Veritabanının Modellenmesi (ER Diyagramı ve Normalizasyon)",
    "Kullanıcı Ekranlarının Modellenmesi",
    "Veritabanının DDL ile Oluşturulması",
    "İleri Düzey SQL Programlama (View, Procedure, Trigger)",
    "Veri Analizi ve DML Sorgularının Yazılması",
    "Test ve Canlıya Alma"
)
$startDates = @("20.03.2026", "24.03.2026", "26.03.2026", "28.03.2026", "31.03.2026", "05.04.2026", "08.04.2026", "14.04.2026", "18.04.2026", "21.04.2026", "26.04.2026", "29.04.2026")
$durations = @("3 Gün", "2 Gün", "1 Gün", "2 Gün", "4 Gün", "2 Gün", "5 Gün", "3 Gün", "2 Gün", "4 Gün", "2 Gün", "2 Gün")
$endDates = @("23.03.2026", "26.03.2026", "27.03.2026", "30.03.2026", "04.04.2026", "07.04.2026", "13.04.2026", "17.04.2026", "20.04.2026", "25.04.2026", "28.04.2026", "01.05.2026")

for ($i = 0; $i -lt 12; $i++) {
    $table1.Cell($i+2, 1).Range.Text = $tasks[$i]
    $table1.Cell($i+2, 2).Range.Text = $startDates[$i]
    $table1.Cell($i+2, 3).Range.Text = $durations[$i]
    $table1.Cell($i+2, 4).Range.Text = $endDates[$i]
}

$selection.EndKey(6) # wdStory
$selection.TypeParagraph()
$selection.TypeParagraph()
$selection.TypeText("(Lütfen hocanızın şablonundaki Gantt Diyagramı görselini buraya yerleştirin)")
$selection.InsertBreak(7)

# Sayfa 4
$selection.Font.Bold = $true
$selection.Font.Size = 14
$selection.TypeText("Proje Görevleri")
$selection.TypeParagraph()
$selection.Font.Bold = $false
$selection.Font.Size = 11

$table2 = $doc.Tables.Add($selection.Range, 16, 2)
$table2.Borders.Enable = $true
$table2.Cell(1,1).Range.Text = "Sorumlusu"
$table2.Cell(1,2).Range.Text = "Görev"

$responsibilities = @(
    "Proje alan tanımı",
    "Kabul ve kısıtlar",
    "Senaryo 1: Yeni cihazın laboratuvara eklenmesi ve sisteme kaydı.",
    "Senaryo 2: Öğrencinin laboratuvarları ve boş cihazları listelemesi (Sorgulama).",
    "Senaryo 3: Kullanıcının seçtiği cihaza rezervasyon talebi oluşturması.",
    "Senaryo 4: Sistemin çakışma kontrolü yapması ve rezervasyonu onaylaması.",
    "Senaryo 5: Trigger mekanizması ile rezervasyonun Log tablolarına işlenmesi.",
    "Senaryo 6: Akademisyenin bozulan bir cihazın durumunu güncellemesi.",
    "Gantt Diyagramı Çizimi",
    "Ekip Organizasyon şeması, Görev dağılımları",
    "Etkinlik diagram senaryoları",
    "Use Case (Kullanım Durumu) Diyagramı",
    "Veritabanı ER (Varlık İlişki) Diyagramı çizimi",
    "Risk Tablosu",
    "Yazılımın Kodlaması (SQL DDL/DML, SP, Triggers)"
)

for ($i = 0; $i -lt 15; $i++) {
    $table2.Cell($i+2, 1).Range.Text = "Okul No Ad Soyad"
    $table2.Cell($i+2, 2).Range.Text = $responsibilities[$i]
}

$selection.EndKey(6)
$selection.InsertBreak(7)

# Sayfa 5
$selection.Font.Bold = $true
$selection.Font.Size = 14
$selection.TypeText("Risk Tablosu")
$selection.TypeParagraph()
$selection.Font.Bold = $false
$selection.Font.Size = 11

$table3 = $doc.Tables.Add($selection.Range, 8, 5)
$table3.Borders.Enable = $true
$table3.Cell(1,1).Range.Text = "ID - Adı"
$table3.Cell(1,2).Range.Text = "Türü/Grubu"
$table3.Cell(1,3).Range.Text = "Etkisi"
$table3.Cell(1,4).Range.Text = "Olasılık"
$table3.Cell(1,5).Range.Text = "Çözüm"

$riskNames = @(
    "1 - Aynı cihaza aynı anda birden fazla rezervasyon isteği (Çakışma)",
    "2 - Yüksek boyutlu kullanım loglarının zamanla performansı düşürmesi",
    "3 - Kötü niyetli kullanıcıların veritabanına SQL Injection saldırısı yapması",
    "4 - Cihaz laboratuvarlar arası taşındığında bütünlüğün bozulma riski",
    "5 - Sistemin devreye alınmasında sunucunun donanım yetersizliği",
    "6 - Geliştirme süreci için belirlenen teslim tarihinin aksaması",
    "7 - Kullanıcıların sistemi karmaşık bulması (Öğrenci Direnci)"
)
$riskTypes = @("Süreç/DB", "Teknoloji", "Teknoloji", "Veri Modelleme", "Ortam", "İş Yönetimi", "Müşteri")
$riskImpacts = @("Çok", "Orta", "Çok", "Çok", "Az", "Çok", "Orta")
$riskProbs = @("Yüksek", "Yüksek", "Düşük", "Düşük", "Düşük", "Orta", "Orta")
$riskSols = @(
    "Transaction ve Procedure içinde DATETIME kontrolü ile mimari tasarım.",
    "Log tablolarına Index yapılması ve eski veriyi arşive aktaran joblar.",
    "Parametrik sorgular ve Stored Procedure'ler kullanılması.",
    "LabID'nin Foreign Key olarak tutulup Update Cascade testleri yapılması.",
    "Üniversite alt yapısına veya bulut sunuculara fizibilite çıkarılması.",
    "Gantt şemasına sıkı uyum, ER modellemeye ekstra efor.",
    "Ekranların 3 tıkla rezervasyon yapılabilecek basitlikte tasarlanması."
)

for ($i = 0; $i -lt 7; $i++) {
    $table3.Cell($i+2, 1).Range.Text = $riskNames[$i]
    $table3.Cell($i+2, 2).Range.Text = $riskTypes[$i]
    $table3.Cell($i+2, 3).Range.Text = $riskImpacts[$i]
    $table3.Cell($i+2, 4).Range.Text = $riskProbs[$i]
    $table3.Cell($i+2, 5).Range.Text = $riskSols[$i]
}

$selection.EndKey(6)
$selection.InsertBreak(7)

# Sayfa 6
$selection.Font.Bold = $true
$selection.Font.Size = 14
$selection.TypeText("Veritabanı Tasarımı (Tablolar, Sütunlar ve Veri Tipleri)")
$selection.TypeParagraph()
$selection.Font.Bold = $false
$selection.Font.Size = 11

$text6 = "Bu bölümde sistemin temelini oluşturan 5 ana tablonun yapısı (DDL), içerdiği veri tipleri (Data Types) ve kısıtlamaları (Constraints) detaylandırılmıştır.

1. Kullanicilar Tablosu
Sisteme giriş yapan, cihaz rezerve eden öğrenci ve akademisyenlerin bilgilerinin tutulduğu tablodur.
* KullaniciID (PK): INT - Otomatik artan (Identity 1,1) birincil anahtardır.
* Ad: NVARCHAR(50) - Kullanıcının adı.
* Soyad: NVARCHAR(50) - Kullanıcının soyadı.
* Rol: NVARCHAR(20) - Kullanıcının sistemdeki yetki seviyesi (Örn: Öğrenci, Akademisyen, Admin).

2. Laboratuvarlar Tablosu
Üniversite bünyesinde cihazların barındığı fiziksel mekanların kaydını tutan tablodur.
* LabID (PK): INT - Otomatik artan (Identity 1,1) laboratuvar birincil anahtarı.
* LabAdi: NVARCHAR(100) - Laboratuvarın adı (Örn: Elektronik Labı).
* Konum: NVARCHAR(100) - Laboratuvarın binadaki konumu (Örn: A Blok Zemin Kat).

3. Cihazlar Tablosu
Laboratuvarlara kayıtlı olan donanımların ve anlık durumlarının (Aktif/Arızalı) tutulduğu tablodur. LabID üzerinden Laboratuvarlar tablosu ile 1:N (Bire-Çok) ilişkisine sahiptir.
* CihazID (PK): INT - Otomatik artan (Identity 1,1) cihaz birincil anahtarı.
* LabID (FK): INT - Cihazın hangi laboratuvarda bulunduğunu gösteren Yabancı Anahtar.
* CihazAdi: NVARCHAR(100) - Cihazın marka/modeli (Örn: Dijital Osiloskop).
* Durum: NVARCHAR(20) - Cihazın o an rezerve edilmeye uygun olup olmadığını belirtir.

4. Rezervasyonlar Tablosu
Sistemdeki en kritik tablomuzdur. Hangi kullanıcının, hangi cihazı, hangi tarih-saat aralığında kiraladığını tutar.
* RezervasyonID (PK): INT - Otomatik artan rezervasyon numarası.
* KullaniciID (FK): INT - Rezervasyonu yapan kullanıcının referans anahtarı.
* CihazID (FK): INT - Rezerve edilen cihazın referans anahtarı.
* BaslangicZamani: DATETIME - Cihazın kullanımına başlanacak tarih ve saat.
* BitisZamani: DATETIME - Cihazın iade edileceği tarih ve saat.

5. KullanimLoglari Tablosu
Güvenlik ve hesap verilebilirlik (Accountability) için tasarlanmış bağımsız log tablosudur. Trigger'lar vasıtasıyla işlemler otomatik kaydedilir.
* LogID (PK): INT - Log işlem numarası.
* Mesaj: NVARCHAR(500) - Yapılan işlemin detay metni.
* IslemTarihi: DATETIME - İşlemin sistem saatine göre ne zaman yapıldığı.

--------------------------------------------------------------
Gelişmiş Veritabanı Özellikleri (Trigger ve Stored Procedure)

Aşağıdaki SQL Trigger'ı sistemin en önemli gereksinimlerinden biri olan 'Loglama (Kayıt tutma)' işlemini otomatikleştirir;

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

Yukarıdaki Trigger sayesinde, rezervasyon yapıldığı anda kimseye ihtiyaç duymadan güvenlik açısından sistem günlüğüne bir satır kayıt atılmaktadır."

$selection.TypeText($text6)

try {
    # 12 = wdFormatDocumentDefault
    $doc.SaveAs2([ref]$docPath, [ref]12)
    $word.Quit()
} catch {
    Write-Host $_.Exception.Message
    $word.Quit()
}
