# İş Zaman Çizelgesi (Gantt Diyagramı)

Aşağıdaki metni kopyalayıp internette "Mermaid Live Editor" (https://mermaid.live/) sitesine yapıştırırsanız, size hocanızın örneğindeki gibi görsel bir zaman çizelgesi (Gantt tablosu) resmi verecektir. O resmi kopyalayıp Word dosyanıza yapıştırabilirsiniz.

```mermaid
gantt
    title Proje Zaman-İş Çizelgesi
    dateFormat  YYYY-MM-DD
    section Analiz & Planlama
    Proje Alan Tanımı ve Kısıtlar         :a1, 2026-03-20, 3d
    İş-Zaman Çizelgesi & Organizasyon     :a2, after a1, 3d
    Risk Tablosunun Oluşturulması         :a3, after a2, 2d
    section Senaryo & Modelleme
    Senaryo ve Etkileşim Diyagramları     :b1, 2026-03-31, 4d
    Sözleşmelerin Hazırlanması            :b2, after b1, 2d
    Veritabanı Modelleme (ER & Norm)      :b3, after b2, 5d
    Kullanıcı Ekranları Modellemesi       :b4, after b3, 3d
    section Geliştirme (Kodlama)
    Veritabanı Oluşturulması (DDL)        :c1, 2026-04-18, 2d
    İleri SQL (View, SP, Trigger)         :c2, after c1, 4d
    DML Sorguları ve Test Verileri        :c3, after c2, 2d
    section Test & Devreye Alma
    Proje Dokümantasyonu ve Raporlama     :d1, 2026-04-26, 3d
    Sistem Testleri                       :d2, after d1, 2d
    Canlıya Alma                          :d3, after d2, 1d
```
