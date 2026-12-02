# SQL ve MySQL Öğrenme Rehberi

Bu dosya, laboratuvarda nerede kaldığını hatırlaman ve konuları rastgele değil, birbirinin üzerine koyarak öğrenmen için hazırlandı.

Hedef yalnızca birkaç SQL sorgusu ezberlemek değil. İlişkisel veritabanlarını tasarlamayı, MySQL sunucusunu yönetmeyi, veriyi güvenli tutmayı ve sorguların nasıl çalıştığını anlamayı öğreneceksin.

---

## 1. Önce iki kavramı ayıralım

- **SQL**, veritabanına ne yapılacağını söylemek için kullandığın dildir. Veri sorgulama, ekleme, değiştirme, silme ve veritabanı nesnelerini tanımlama işlemlerinde kullanılır.
- **MySQL**, SQL dilini kullanan bir ilişkisel veritabanı yönetim sistemidir (RDBMS). Veriyi disk üzerinde saklama, bağlantıları yönetme, kullanıcı yetkilendirme, transaction, yedekleme ve benzeri işleri üstlenir.

Bu yüzden çalışma iki paralel beceri geliştirecek:

1. SQL ile veriyi ve veritabanı nesnelerini kullanmak.
2. MySQL sunucusunu güvenli, tutarlı ve verimli biçimde yönetmek.

## 2. Laboratuvar ortamını hazırla

Bu repodaki denemeleri kendi bilgisayarındaki yerel MySQL Server üzerinde yap.

1. MySQL Server'ın çalıştığını kontrol et.
2. VS Code'da SQLTools üzerinden yerel bağlantını aç.
3. Günlük denemeler için ayrı bir veritabanı kullan. Örneğin:

```sql
CREATE DATABASE IF NOT EXISTS sql_laboratuvari
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE sql_laboratuvari;
```

4. Her konu için ayrı bir `.sql` dosyası oluştur.
5. SQLTools'ta çalıştırmadan önce doğru bağlantıda ve doğru veritabanında olduğuna bak.

İlk kontroller:

```sql
SELECT VERSION();
SHOW DATABASES;
USE sql_laboratuvari;
SHOW TABLES;
```

> **Güvenlik:** Alıştırmalarını kendi laboratuvar veritabanında yap. Gerçek/üretim veritabanında deneme sorguları çalıştırma. Şifreleri SQL dosyalarına, README'ye veya GitHub'a yazma.

## 3. Klasörleri nasıl kullanacaksın?

### `01-sql-temelleri` — SQL dilinin temeli

Buraya tek başına SQL öğrenirken ilk karşılaşacağın komutları koy.

Önerilen dosyalar:

- `veritabani-ve-tablo-olusturma.sql`: CREATE DATABASE, CREATE TABLE, DROP TABLE gibi temel DDL komutları.
- `veri-tipleri.sql`: INT, DECIMAL, VARCHAR, TEXT, DATE, DATETIME, BOOLEAN benzeri tiplerin kullanımı.
- `select-ve-filtreleme.sql`: SELECT, FROM, WHERE, DISTINCT, ORDER BY, LIMIT.
- `ekleme-guncelleme-silme.sql`: INSERT, UPDATE, DELETE.
- `null-ve-kosullar.sql`: NULL, IS NULL, AND, OR, NOT, IN, BETWEEN, LIKE.

**Buradaki amaç:** Bir tablodan veri okuyabilmek, koşullara göre filtreleyebilmek ve temel veri işlemlerini yapabilmek.

### `02-veritabani-tasarimi` — Veritabanı nasıl tasarlanır?

Burada tek tek komut ezberlemekten çok, veriyi doğru modellemeyi öğren.

Önerilen dosyalar:

- `primary-and-foreign-keys.sql`: PRIMARY KEY ve FOREIGN KEY.
- `constraints.sql`: NOT NULL, UNIQUE, DEFAULT ve CHECK kısıtlamaları.
- `iliskiler.sql`: Bire-bir, bire-çok ve çoka-çok ilişkiler.
- `normalizasyon.md`: 1NF, 2NF ve 3NF; tekrar eden veriyi ve güncelleme anomalilerini azaltma.

**Buradaki amaç:** Bir tabloyu ne zaman bölmen gerektiğini, tabloları hangi anahtarlarla ilişkilendireceğini ve veri bütünlüğünü nasıl koruyacağını anlamak.

### `03-sorgular` — Birden fazla tablodan anlamlı sonuç çıkarma

Buraya raporlama ve daha karmaşık veri okuma sorgularını koy.

Önerilen dosyalar:

- `joins.sql`: INNER JOIN, LEFT JOIN, RIGHT JOIN.
- `aggregate-functions.sql`: COUNT, SUM, AVG, MIN, MAX.
- `group-by-having.sql`: Gruplama ve grup koşulları.
- `subqueries.sql`: Alt sorgular.
- `cte.sql`: WITH ile Common Table Expressions.
- `views.sql`: CREATE VIEW ve görünümler.

**Buradaki amaç:** Tek bir tablodan veri çekmenin ötesine geçip ilişkili verilerden rapor üretebilmek.

### `04-mysql-yonetimi` — MySQL sunucusunu yönetme

Bu klasör, SQL öğrenmenin veritabanı yönetimi tarafına ayrılmıştır.

Önerilen dosyalar:

- `users-and-privileges.sql`: CREATE USER, GRANT, REVOKE ve yetki mantığı.
- `backup-and-restore.md`: mysqldump ile yedek alma ve geri yükleme komutları.
- `security.md`: En az ayrıcalık ilkesi, güçlü kimlik doğrulama ve güvenli bağlantı notları.
- `configuration.md`: MySQL yapılandırma dosyası ve önemli sunucu ayarları.
- `monitoring.md`: Sunucu durumunu, bağlantıları ve logları takip etme.

**Buradaki amaç:** MySQL'e yalnızca sorgu gönderilen bir araç gibi değil, yönetilmesi gereken bir sunucu gibi bakmak.

Not: `mysqldump`, servis yönetimi ve bazı sistem kontrolleri SQL sorgusu değil, terminal/shell komutudur. Bunları `.sql` yerine `.md` dosyalarında açıkla.

### `05-islemler-ve-performans` — Tutarlılık ve hız

Önerilen dosyalar:

- `transactions.sql`: START TRANSACTION, COMMIT, ROLLBACK.
- `isolation-and-locking.md`: ACID, isolation seviyeleri ve kilitler.
- `indexes.sql`: İndeks oluşturma ve kaldırma.
- `explain.sql`: EXPLAIN ile sorgu planını inceleme.
- `query-optimization.md`: Sorgu maliyeti, indeks seçimi ve ölçüm notları.

**Buradaki amaç:** Aynı anda birden fazla işlem olduğunda verinin tutarlı kalmasını ve sorguların gereksiz yere yavaşlamamasını sağlamak.

### `06-ileri-mysql` — İleri MySQL özellikleri

Temel sorgulara, ilişkisel tasarıma ve transaction konularına hâkim olduktan sonra buraya geç.

Önerilen dosyalar:

- `stored-procedures.sql`: Stored procedure.
- `functions.sql`: Stored function.
- `triggers.sql`: Trigger.
- `events.sql`: Event Scheduler.
- `json-data.sql`: MySQL JSON veri tipi ve fonksiyonları.

**Buradaki amaç:** MySQL'in daha gelişmiş özelliklerini tanımak ve gerçekten ihtiyaç duyduğun yerde kullanmak. Bu konulara erken geçmek zorunda değilsin.

### `projeler` — Öğrendiklerini birleştir

Küçük ama tamamlanmış veritabanı çalışmaları oluştur. Örnekler:

- Öğrenci ve ders kayıt sistemi.
- Kütüphane ve ödünç kitap sistemi.
- Stok ve sipariş takip sistemi.

Bir proje klasöründe mümkünse şunlar bulunsun:

- `README.md`: Projenin amacı, kuralları ve nasıl kurulacağı.
- `01-schema.sql`: Veritabanı ve tablo yapıları.
- `02-sample-data.sql`: Tamamen örnek/test verileri.
- `03-queries.sql`: Projenin sorguları ve raporları.
- Gerekirse `admin-notes.md`: Yetkilendirme, yedekleme ve yönetim notları.

---

## 4. Önerilen öğrenme sırası

Klasör numaraları bir yol haritası sunar; her konuyu tek seferde bitirmek zorunda değilsin. Özellikle sorgular ve tasarım konularına ilerledikçe tekrar dönmen normal.

### Aşama 1 — Tabloları ve temel SQL'i tanı

Öğren:

- Veritabanı, tablo, satır ve sütun kavramları.
- Veri tipleri ve NULL.
- CREATE DATABASE, CREATE TABLE.
- SELECT, WHERE, ORDER BY, LIMIT.

Pratik:

- `sql_laboratuvari` adında bir veritabanı oluştur.
- Bir `ogrenciler` tablosu oluştur.
- En az 5 örnek öğrenci ekle.
- Öğrencileri listele, ada göre filtrele ve yaşa göre sırala.

**Tamamlandı saymak için:** Bir tabloyu kendin oluşturup verisini sorgulayabilmelisin.

### Aşama 2 — CRUD işlemlerini öğren

CRUD şu dört temel işlemdir:

- Create: INSERT ile kayıt ekleme.
- Read: SELECT ile kayıt okuma.
- Update: UPDATE ile kayıt değiştirme.
- Delete: DELETE ile kayıt silme.

Pratik:

- Yeni öğrenci ekle.
- Bir öğrencinin e-posta adresini değiştir.
- Belirli koşula uyan öğrencileri listele.
- Test amaçlı bir kaydı sil.

**Dikkat:** UPDATE ve DELETE sorgularında WHERE koşulunu kontrol et. WHERE olmadan çalıştırılan bir komut birçok veya bütün satırları etkileyebilir. Silme/güncelleme alıştırmalarını yalnızca test verisinde yap.

### Aşama 3 — İyi veritabanı tasarla

Öğren:

- PRIMARY KEY ve FOREIGN KEY.
- NOT NULL, UNIQUE, DEFAULT ve CHECK.
- Bire-bir, bire-çok ve çoka-çok ilişkiler.
- Normalizasyon: 1NF, 2NF, 3NF.

Pratik:

- Öğrenciler ve dersler tablolarını tasarla.
- Bir öğrencinin birden fazla derse, bir dersin de birden fazla öğrenciye bağlanmasını modelle.
- Bu çoka-çok ilişkiyi ara tabloyla kur.
- Hatalı veya eksik veri eklemeyi deneyerek kısıtlamaların nasıl koruma sağladığını gözlemle.

**Tamamlandı saymak için:** İlişkileri anahtarlarla kurabilmeli ve neden o şekilde tasarladığını açıklayabilmelisin.

### Aşama 4 — İlişkili tablolardan sorgu üret

Öğren:

- INNER JOIN ve LEFT JOIN.
- COUNT, SUM, AVG, MIN, MAX.
- GROUP BY ve HAVING.
- Alt sorgular ve CTE.

Pratik:

- Her öğrencinin aldığı dersleri listele.
- En çok kayıt yapılan dersi bul.
- Öğrenci başına ders sayısını hesapla.
- Ortalama notun üzerinde olan öğrencileri bul.

**Tamamlandı saymak için:** Birden fazla tabloyu birleştirip anlamlı rapor çıkarabilmelisin.

### Aşama 5 — Görünümler ve ileri sorgular

Öğren:

- CASE.
- Subquery ve CTE kullanım farkları.
- VIEW oluşturma ve kullanma.

Pratik:

- Öğrenci ders özetini veren bir VIEW oluştur.
- Aynı raporu normal sorgu ve CTE ile yaz.
- Sorguların okunabilirliğini karşılaştır.

### Aşama 6 — Transaction ve veri tutarlılığı

Öğren:

- ACID kavramları.
- START TRANSACTION, COMMIT, ROLLBACK.
- Autocommit.
- Isolation seviyeleri ve kilitlerin temel mantığı.

Pratik:

- İki hesap arasında bakiye aktarımını örnekle.
- Önce bir hesabı azalt, sonra diğerini artır.
- İşlem ortasında ROLLBACK yapıp verinin eski hâline döndüğünü gözlemle.
- Başarılı işlemde COMMIT kullan.

### Aşama 7 — MySQL yönetimi ve güvenlik

Öğren:

- MySQL kullanıcıları ve yetkiler.
- Root kullanıcısının neden günlük uygulama kullanıcısı olmaması gerektiği.
- GRANT ve REVOKE.
- Yedek alma ve geri yükleme.
- Yapılandırma, servis, log ve durum kontrolleri.

Pratik:

- Laboratuvar için sınırlı yetkili ayrı bir kullanıcı oluştur.
- Sadece belirli veritabanına erişim ver.
- Test veritabanının yedeğini al ve ayrı bir adla geri yükle.
- Yedek dosyasının içeriğini ve hassas veri riskini incele.

**Güvenlik kuralı:** Gerçek parolaları repoya koyma. Kullanıcı/şifre içeren örnekleri paylaşılabilir dosyalara yazma; gerçek parolayı terminalde veya güvenli yerel yapılandırmada tut.

### Aşama 8 — İndeks ve sorgu performansı

Öğren:

- İndeksin neyi hızlandırdığı ve hangi maliyetleri getirdiği.
- EXPLAIN çıktısını okuma.
- Sorgu planı, satır tahmini ve indeks kullanımı.
- Gereksiz indekslerin ekleme/güncelleme maliyetini artırması.

Pratik:

- Yeterli sayıda test kaydı oluştur.
- Bir filtre sorgusunu EXPLAIN ile incele.
- Uygun bir indeks ekle ve sorgu planını tekrar incele.
- Her sütuna gelişigüzel indeks ekleme; sorgu desenine göre karar ver.

### Aşama 9 — İleri MySQL özellikleri

Stored procedure, function, trigger, event ve JSON özelliklerine geç. Her birinin ne zaman işe yaradığını ve uygulama kodunda çözmenin daha doğru olabileceği durumları da araştır.

Bu aşama, önceki aşamaları anladığında başlayacağın genişletme alanıdır; ilk öğrenme hedefin değildir.

---

## 5. Her SQL dosyasını nasıl yazmalısın?

Bir dosya tek bir konuya odaklansın. Dosyanın başına kısa bir açıklama ekle:

```sql
-- Konu: WHERE ile filtreleme
-- Amaç: Koşula uyan kayıtları seçmek.
-- Ön koşul: sql_laboratuvari veritabanında ogrenciler tablosu bulunmalı.

USE sql_laboratuvari;

-- 20 yaş ve üzerindeki öğrencileri getir.
SELECT *
FROM ogrenciler
WHERE yas >= 20;
```

Dosya adını içeriğini anlatacak şekilde seç. Aynı konuda birkaç dosya varsa numaralandırabilirsin: `01-basic-select.sql`, `02-filtering.sql` gibi.

Bir SQL dosyasını çalıştırmadan önce şu soruları sor:

1. Hangi veritabanında çalışıyorum?
2. Bu dosyanın ön koşulu olan tablo veya veriler var mı?
3. Sorgunun sonucunun ne olacağını tahmin edebiliyor muyum?
4. Bu sorgu veri ekliyor, değiştiriyor veya siliyor mu?
5. Yanlış çalışırsa geri alabilir miyim?

## 6. Ezberlemek yerine nasıl çalışmalısın?

Her yeni konuda bu döngüyü uygula:

1. **Kavramı oku:** Komutun ne yaptığını ve hangi problemi çözdüğünü öğren.
2. **Kodu kendin yaz:** Kopyala-yapıştır yerine sorguyu kendin kur.
3. **Sonucu tahmin et:** Çalıştırmadan önce hangi satırların geleceğini düşün.
4. **Çalıştır ve incele:** Sonuç beklediğinden farklıysa nedenini araştır.
5. **Değiştirerek dene:** Koşulu, sıralamayı veya tablo verisini değiştir.
6. **Hata üret ve anla:** Yanlış sütun adı, eksik koşul veya hatalı veri tipi gibi güvenli hatalarla veritabanının tepkisini gözlemle.
7. **Kendi cümlenle not al:** Komutun ne zaman işe yaradığını yaz.

Bir konuyu yalnızca sorguyu çalıştırabildiğinde bitirmiş sayma. Neden o sonucu verdiğini ve farklı durumda nasıl davranacağını açıklayabiliyorsan öğrenmişsindir.

## 7. Git ile ilerlemeni takip et

Her küçük denemeden sonra commit oluşturmak zorunda değilsin. Anlamlı bir konu veya alıştırma tamamlandığında kaydet:

```bash
git status
git add .
git commit -m "Add basic SELECT exercises"
git push
```

Örnek commit mesajları:

- `Add basic SELECT and filtering examples`
- `Practice primary and foreign keys`
- `Add MySQL user privilege notes`
- `Document transaction experiments`

Git geçmişi, hangi konuları ne zaman çalıştığını görmeni sağlar.

---

## 8. Şu anki başlangıç görevin

Henüz başlangıç aşamasındaysan sırayla şunları yap:

- [ ] MySQL Server'ın çalıştığını doğrula.
- [ ] SQLTools üzerinden yerel bağlantıyı test et.
- [ ] `sql_laboratuvari` veritabanını oluştur.
- [ ] `01-sql-temelleri` içine `veritabani-ve-tablo-olusturma.sql` dosyasını ekle.
- [ ] `ogrenciler` tablosunu kendin tasarla.
- [ ] En az 5 örnek kayıt ekle.
- [ ] SELECT, WHERE ve ORDER BY sorgularını ayrı ayrı dene.
- [ ] Öğrendiklerini Git'e commit et.

**Takıldığın yerde:** Hata mesajını, çalıştırdığın sorguyu ve beklediğin sonucu birlikte not al. Bu repo sadece başarılı sorguların değil, çözdüğün sorunların da laboratuvarı olsun.

---

## 9. Resmî başvuru kaynağı

- [MySQL Reference Manual](https://dev.mysql.com/doc/) — MySQL'in veri tipleri, SQL komutları, yönetim, güvenlik ve performans özellikleri için resmî dokümantasyonu.

Bir konuyu öğrenirken önce kendi küçük denemeni yap; ardından resmî dokümantasyondan davranışını doğrula.
