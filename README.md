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


## Istifadə olunan texnologiyalar
- SQL(SQLite)
- DB Browser for SQLite
