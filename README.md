# -Northwind--SQL--Project
Northwind verilənlər bazası əsasında SQL sorğuları vasitəsilə satış, müştəri, məhsul və sifariş məlumatlarının təhlili.

Bu layihə Northwind verilənlər bazası üzərində aparılan SQL analizlərini əhatə edir. Layihə addım-addım (checkpoint əsaslı) qurulub — sadə SELECT sorğularından tutmuş window funksiyalarına və indekslərə qədər SQL-in əsas mövzularını əhatə edir.

## Dataset Strukturu
- Categories – Məhsulların aid olduğu kateqoriyaları saxlayır
- CustomerCustomerDemo – Müştərilər ilə demoqrafik məlumatlar arasında əlaqəni təmin edən köməkçi cədvəl
- CustomerDemographics – Müştərilərin demoqrafik profil məlumatlarını ehtiva edir
- Customers – Müştəri şirkətlərinin əlaqə və ünvan məlumatlarını saxlayır
- EmployeeTerritories – Əməkdaşların məsuliyyət daşıdığı ərazilər arasında əlaqəni müəyyən edir
- Employees – Əməkdaşların şəxsi, vəzifə və işə başlama məlumatlarını saxlayır
- Order Details – Hər sifarişin tərkibindəki məhsulları, miqdarı, qiyməti və endirimi qeyd edir
- Orders – Müştərilər tərəfindən verilmiş sifarişlərin tarix, çatdırılma və məsul əməkdaş məlumatlarını ehtiva edir
- Products – Satışa çıxarılan məhsulların adı, qiyməti, stok miqdarı və kateqoriyasını saxlayır
- Regions – Şirkətin fəaliyyət göstərdiyi coğrafi regionları müəyyən edir
- Shippers – Sifarişləri çatdıran daşıyıcı şirkətlərin məlumatlarını ehtiva edir
- Suppliers – Məhsulları təmin edən təchizatçıların əlaqə məlumatlarını saxlayır
- Territories – Regionlara bölünmüş satış ərazilərini müəyyən edir

## Layihə Haqqında
| Checkpoint | Əhatə etdiyi mövzular |
|------------|------------------------|
| Checkpoint 1 | `SELECT`, `WHERE`, `ORDER BY`, `LIMIT/TOP` |
| Checkpoint 2 | JOIN-lar (INNER, LEFT, lazım olarsa self-join) 3+ cədvəl üzrə|
| Checkpoint 3 | GROUP BY/HAVING ilə aqreqasiya|
| Checkpoint 4 | Çox addımlı məntiq üçün subquery və CTE (WITH) |
| Checkpoint 5 | Window funksiyaları (RANK, ROW_NUMBER, SUM() OVER ilə running total)|
| Checkpoint 6 | Sorğu optimallaşdırma anlayışı (index-in nəyə kömək edəcəyini izah, correlated subquery-ni JOIN-a çevirmək)  |

## Checkpoint 1 
### 1)Satışda olan ən bahalı 10 məhsul hansılardır?
![Checkpoint 1_1 Result](checkpoint1_1.png)
### 2)London şəhərində yerləşən müştəri şirkətləri hansılardır?
![Checkpoint 1_2 Result](checkpoint1_2.png)
### 3)2012-ci il ərzində ABŞ-a göndərilmiş son 10 sifariş hansılardır?
![Checkpoint 1_3 Result](checkpoint1_3.png)
### 4)Braziliyaya göndərilmiş çatdırılma xərci ən yüksək olan ilk 5 sifariş hansılardır?
![Checkpoint 1_4 Result](checkpoint1_4.png)
### 5)Kritik stok səviyyəsində olan və hələ də satışda olan məhsullar hansılardır?
![Checkpoint 1_5 Result](checkpoint1_5.png)

## Checkpoint 2
### 1)Əməkdaşların məhsul kateqoriyaları üzrə satış performansı necədir?
![Checkpoint 2_1 Result](checkpoint2_1.png)
### 2)Hansı işçi,hansı ölkədəki müştərilərə,hansı təchizatçının məhsullarını satıb, neçə sifariş vasitəsilə nə qədər gəlir əldə edib?
![Checkpoint 2_2 Result](checkpoint2_2.png)
### 3)Ölkələr üzrə məhsul kateqoriyalarının satış göstəriciləri necədir?
![Checkpoint 2_3 Result](checkpoint2_3.png)

## Checkpoint 3
### 1)Almaniya bazarında yüksək satış performansı göstərən top 5 məhsul kateqoriyaları hansılardır? 
Yüksək performans meyarları: 
--minimum 3 sifariş, minimum 3 unikal müştəri, 
--minimum 50 ədəd satış,
--ümumi gəlir 2000$-dan çox
![Checkpoint 3 Result](checkpoint3.png)

## Checkpoint 4
### 1)Hansı müştərilər Aktiv/Risk/Churned-dir və onların dəyər seqmenti (VIP və ya Standard) nədir?
![Checkpoint 4_1 Result](checkpoint4_1.png)
### 2)Hər kateqoriya üzrə orta qiymətdən baha olan məhsullar hansılardır?
![Checkpoint 4_2 Result](checkpoint4_2.png)

## Checkpoint 5
### 1)Hər işçinin idarə etdiyi sifarişləri gəlirə görə sıralayıb hər sifariş üçün unikal sıra nömrəsini, reytinqini və DENSE_RANK göstərmək.
![Checkpoint 5_1 Result](checkpoint5_1.png)
### 2)2012-ci ildə hər işçinin idarə etdiyi sifarişləri gəlirə görə sıralayıb hər sifariş üçün əvvəlki sifarişin gəlirini,işçinin orta sifariş gəlirini hesablamaq və yalnız orta gəlirdən yüksək olan sifarişləri göstərmək.
![Checkpoint 5_2 Result](checkpoint5_2.png)

##  Checkpoint 6
![Checkpoint6 Result](checkpoint6.png)
## Istifadə olunan texnologiyalar
- SQL(SQLite)
- DB Browser for SQLite

## Layihənin Məqsədi

Bu layihənin məqsədi Northwind verilənlər bazası üzərində SQL bacarıqlarını real məlumatlar üzərində tətbiq edərək biznes suallarına cavab verən analizlər aparmaqdır. Layihə çərçivəsində mürəkkəb SQL sorğuları yazmaq, cədvəllər arasında düzgün əlaqələr qurmaq, aqreqasiya və analitik (window) funksiyalarından istifadə etmək, sorğuların performansını optimallaşdırmaq və oxunaqlı, strukturlaşdırılmış SQL kodu yazmaq hədəflənmişdir.

