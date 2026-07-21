--checkpoint1-Əsas SELECT/WHERE/ORDER BY/LIMIT 
--1)Satışda olan ən bahalı 10 məhsul hansılardır?
select ProductName,
       UnitPrice
from Products
where Discontinued = 0
order by UnitPrice desc
limit 10;

/*Bu sorğu şirkətin hazırda satdığı premium məhsulları müəyyən etmək,qiymət strategiyası ilə bağlı qərarlar vermək üçün istifadə oluna bilər.*/
 
--2)London şəhərində yerləşən müştəri şirkətləri hansılardır?
select CompanyName,
       ContactName,
	   Phone,
	   Address
from Customers
where City = 'London'
order by CompanyName asc;
/*Bu sorgu vasitəsi ilə London şəhərində yerləşən müştəri şirkətlərinin və onların əlaqə məlumatlarının siyahısını əldə edə və regional müştəri bazasını
analiz edə bilərik*/
--3)2012-ci il ərzində ABŞ-a göndərilmiş son 10 sifariş
select CustomerID,
       OrderID,
       ShippedDate,
	   Freight,
       ShipCountry
from Orders
where ShipCountry = 'USA'
  and ShippedDate between '2012-01-01' and '2012-12-31'
order by ShippedDate desc
limit 10;
/*Bu sorgu müəyyən dövr ərzində ABŞ-a göndərilən son sifarişləri və onların çatdırılma xərclərini analiz edərək göndəriş fəaliyyətini 
və logistika performansını qiymətləndirmək üçün istifadə oluna bilər*/

--4)Braziliyaya göndərilmiş çatdırılma xərci ən yüksək olan ilk 5 sifariş hansılardır?
select CustomerID,
       OrderID,
       OrderDate,
       Freight,
       ShipCountry
from Orders
where ShipCountry = 'Brazil'
order by Freight desc
limit 5;
/*Sorğu Braziliyaya göndərilən sifarişlər arasında ən yüksək çatdırılma xərclərinə malik sifarişləri müəyyən edərək logistika xərclərinin analizi üçün məlumat təqdim edir.*/

--5)Kritik stok səviyyəsində olan və hələ də satışda olan məhsullar hansılardır?
select ProductName,
       UnitsInStock,
	   ReorderLevel,
       UnitPrice
from Products
where UnitsInStock <= ReorderLevel
  and Discontinued = 0
order by UnitsInStock asc,
         UnitPrice desc;
/*Bu sorğu hansı məhsulların stokunun kritik səviyyəyə düşdüyünü müəyyən edərək stok çatışmazlığının və satış itkilərinin qarşısını almağa kömək edəcək məlumatı təqdim edir.*/

--checkpoint2-Join
--1)Əməkdaşların məhsul kateqoriyaları üzrə satış performansı necədir?
select e.EmployeeID,
       e.LastName||' '||e.FirstName as EmployeeFullName,
	   cat.CategoryName,
	   round(sum(od.UnitPrice * od.Quantity * (1 - od.Discount)),2) as TotalRevenue
from Employees e
join Orders o on e.EmployeeID=o.EmployeeID
join [Order details] od 
   on o.OrderID=od.OrderID
join Products p 
   on od.ProductID=p.ProductID
join Categories cat 
   on p.CategoryID=cat.CategoryID
group by e.EmployeeID,
         e.LastName,
	     e.FirstName,
	     cat.CategoryName
order by TotalRevenue Desc;
/*Bu analiz şirkətə əməkdaşların hansı kateqoriyalarda daha uğurlu olduğunu müəyyən etməyə və satış strategiyasını optimallaşdırmağa kömək edir.*/
 
--2)Hansı işçi,hansı ölkədəki müştərilərə,hansı təchizatçının məhsullarını satıb, neçə sifariş vasitəsilə nə qədər gəlir əldə edib?
select e.EmployeeID,
       concat(e.FirstName,' ',e.LastName) as EmployeeFullName,
	   concat(m.FirstName,' ',m.LastName) as ManagerFullName,
	   c.Country as CustomerCountry,
	   s.CompanyName as SupplierName,
	   count(DISTINCT o.OrderId) as TotalOrders,
	   round(sum(od.UnitPrice * od.Quantity * (1 - od.Discount)), 2) as TotalRevenue
from Employees e
left join Employees m 
    on e.ReportsTo = m.EmployeeID
join  Orders o 
    on e.EmployeeID = o.EmployeeID
join Customers c 
    on o.CustomerID = c.CustomerID
join [Order Details] od 
    on o.OrderID = od.OrderID
join Products p 
    on od.ProductID = p.ProductID
join Suppliers s 
    on p.SupplierID = s.SupplierID
group by 
    e.EmployeeID, e.FirstName, e.LastName,
    m.FirstName, m.LastName,
    c.Country, s.CompanyName
order by TotalRevenue desc,TotalOrders desc;
/*Bu analiz şirkətə ən uğurlu işçiləri, ən gəlirli ölkələri və təchizatçıları müəyyən etməyə kömək edir*/

--3)Ölkələr üzrə məhsul kateqoriyalarının satış göstəriciləri necədir?
select
    c.Country,
    cat.CategoryName,
    count(distinct o.OrderID) as TotalOrders,
    sum(od.Quantity) as TotalQuantity
from Customers c
join Orders o 
  on c.CustomerID = o.CustomerID
join [Order Details] od
  on o.OrderID = od.OrderID
join Products p
  on od.ProductID = p.ProductID
join Categories cat
  on p.CategoryID = cat.CategoryID
group by
    c.Country,
    cat.CategoryName
order by
    TotalQuantity desc,
    TotalOrders desc;
/*Bu analiz şirkətə ölkələr üzrə hansı məhsul kateqoriyalarına daha çox tələbat olduğunu müəyyən etməyə kömək edir.*/
 
 
--checkpoint3-GROUP BY/HAVING ilə aqreqasiya
--1)Almaniya bazarında yüksək satış performansı göstərən top 5 məhsul kateqoriyaları hansılardır? 
--Yüksək performans meyarları: 
--minimum 3 sifariş, minimum 3 unikal müştəri, 
--minimum 50 ədəd satış,
--ümumi gəlir 2000$-dan çox
select cat.CategoryName,
       count(DISTINCT o.OrderID) as TotalOrders,
	   count(DISTINCT c.CustomerID) as DistinctCustomers,
	   sum(od.Quantity) as TotalUnitsSold,
	   round(sum(od.UnitPrice * od.Quantity * (1 - od.Discount)),2) as TotalRevenue
from Orders o
join Customers c 
  on o.CustomerID = c.CustomerID
join [Order Details] od 
  on o.OrderID = od.OrderID
join Products p 
  on od.ProductID = p.ProductID
join Categories cat 
  on p.CategoryID = cat.CategoryID
where c.Country = 'Germany' 
group by cat.CategoryName
having count(DISTINCT o.OrderID) >=3
    and count(DISTINCT c.CustomerID) >=3
	and sum(od.Quantity) >=50
	and round(sum(od.UnitPrice * od.Quantity * (1 - od.Discount)),2) >= 2000
order by TotalRevenue DESC
limit 5;
/*Bu analiz Almaniya bazarında yüksək satış performansı göstərən məhsul kateqoriyalarını müəyyən etməyə kömək edir.*/

--checkpoint4:Çox addımlı məntiq üçün subquery və CTE (WITH)
--Hansı müştərilər Aktiv/Risk/Churned-dir və onların dəyər seqmenti (VIP və ya Standard) nədir?
WITH CustomerRevenue as (
     select
	    c.CustomerID,
        c.CompanyName,
        COUNT(DISTINCT o.OrderID) as TotalOrders,
        MAX(o.OrderDate) as LastOrderDate,
        ROUND(SUM(od.Quantity * od.UnitPrice * (1 - od.Discount)), 2) as TotalRevenue
    from Customers c
    inner join Orders o 
	   on c.CustomerID = o.CustomerID
    inner join "Order Details" od 
	   on o.OrderID = od.OrderID
    GROUP BY c.CustomerID, c.CompanyName
),
CustomerSegmented as (
    select *,
        CASE
            WHEN LastOrderDate >= date((select max(OrderDate) from Orders), '-3 months') THEN 'Aktiv'
            WHEN LastOrderDate >= date((select max(OrderDate) from Orders), '-10 months') THEN 'Risk'
            ELSE 'Churned'
        END AS ChurnStatus,
        CASE
            WHEN TotalRevenue >= 4500000 and TotalOrders >= 200 THEN 'VIP'
            ELSE 'Standard'
        END AS ValueStatus
    from CustomerRevenue
)
select  CustomerID,
        CompanyName,
        TotalOrders,
        LastOrderDate,
        TotalRevenue,
        ChurnStatus,
        ValueStatus,
        ChurnStatus || ' - ' || ValueStatus as CombinedSegment
from CustomerSegmented
order by TotalRevenue desc;
/*Bu analiz müştərilərin dəyərini və alış aktivliyini qiymətləndirməyə kömək edir.*/
 
--2)Hər kateqoriya üzrə orta qiymətdən baha olan məhsullar hansılardır?
select c.CategoryName,
       p.ProductName,
       p.UnitPrice
from Products p
join Categories c
    on p.CategoryID = c.CategoryID
where p.UnitPrice >(select avg(p2.UnitPrice)
                    from Products p2
                    where p2.CategoryID = p.CategoryID)
order by
    c.CategoryName,
    p.UnitPrice desc;
/*Bu analiz hər kateqoriyada premium məhsulları müəyyən etməyə kömək edir.*/

--checkpoint5
--1)Hər işçinin idarə etdiyi sifarişləri gəlirə görə sıralayıb hər sifariş üçün unikal sıra nömrəsini, reytinqini və DENSE_RANK göstərmək.
WITH Order_Revenue as (
select e.EmployeeID,
       e.FirstName || ' ' || e.LastName as EmployeeName,
	   o.OrderID,
	   round(sum(od.Quantity * od.UnitPrice*(1-od.Discount)),2) as OrderRevenue
from Employees e
join Orders o
  on e.EmployeeID=o.EmployeeID
join "Order details" od
  on o.OrderID=od.OrderID
group by e.EmployeeID,
         e.FirstName,
		 e.LastName,
		 o.OrderID
)
select EmployeeID,
       EmployeeName,
       OrderID,
	   OrderRevenue,
	   row_number() over(partition by EmployeeID order by OrderRevenue  desc) as RowNum,
	   rank() over(partition by EmployeeID order by OrderRevenue desc) as  RankNum,
	   dense_rank() over(partition by EmployeeID order by OrderRevenue desc) as  DenseRank
from Order_Revenue
order by EmployeeID,OrderRevenue desc; 
/*Bu analiz hər işçinin ən gəlirli sifarişlərini və müxtəlif reytinqləndirmə üsullarının nəticələrini müqayisə etməyə kömək edir.*/

--2)2012-ci ildə hər işçinin idarə etdiyi sifarişləri gəlirə görə sıralayıb hər sifariş üçün əvvəlki sifarişin gəlirini,işçinin orta sifariş gəlirini hesablamaq və yalnız orta gəlirdən yüksək olan sifarişləri göstərmək.
WITH Order_Revenue as (
select e.EmployeeID,
       e.FirstName || ' ' || e.LastName as EmployeeName,
	   o.OrderID,
	   o.OrderDate,
	   round(sum(od.Quantity * od.UnitPrice*(1-od.Discount)),2) as OrderRevenue
from Employees e
join Orders o
  on e.EmployeeID=o.EmployeeID
join "Order details" od
  on o.OrderID=od.OrderID
where o.OrderDate between '2012-01-01' and '2012-12-31'
group by e.EmployeeID,
         e.FirstName,
		 e.LastName,
		 o.OrderID,
		 o.OrderDate
),
Analysis as(
select EmployeeID,
       EmployeeName,
       OrderID,
	   OrderDate,
	   OrderRevenue,
	   rank() over(partition by EmployeeID order by OrderRevenue  desc) as RankNum,
	   lag(OrderRevenue) over (partition by EmployeeID order by OrderRevenue desc) as PreviousRevenue,
	   round(avg(OrderRevenue) over(partition by EmployeeID),2) as AverageRevenue
from  Order_Revenue)

select EmployeeID,
       EmployeeName,
       OrderID,
	   OrderDate,
	   OrderRevenue,
	   RankNum,
	   PreviousRevenue,
	   AverageRevenue
from Analysis
where OrderRevenue > AverageRevenue
order by EmployeeID, RankNum;

/*Bu analiz hər işçinin orta göstəricidən yüksək performans göstərən sifarişlərini müəyyən etməyə kömək edir. */

--checkpoint6
/*Index verilənlər bazasında məlumatların daha sürətli tapılmasını təmin edən xüsusi məlumat strukturudur. O, xüsusilə WHERE, JOIN, ORDER BY və GROUP BY 
əməliyyatlarının performansını artırır. Index olmadıqda DBMS uyğun məlumatı tapmaq üçün cədvəlin bütün sətirlərini oxuyur.
Index yaradıldıqda isə DBMS lazım olan,uygun sətirləri birbaşa tapır, bu da böyük cədvəllərdə sorğunun icra vaxtını azaldır.
Lakin indekslərin mənfi tərəfi də var. INSERT, UPDATE və DELETE əməliyyatlarında indekslər də yenilənməli
 olduğu üçün yazma əməliyyatlarının sürəti bir qədər azalır.
*/
-- Index olmadan bu sorğu bütün Customers cədvəlini skan edir
select * from Customers
where Country = 'Germany';

-- Index yaratmaqla sürətləndiririk:
CREATE INDEX idx_customers_country ON Customers(Country);

select
    c.CompanyName,
    o.OrderDate
from Customers c
join Orders o
    on c.CustomerID = o.CustomerID
where o.OrderDate >= '1998-01-01'
order by o.OrderDate;

Bu sorğu ucun:
CREATE INDEX idx_orders_date_customer ON Orders (OrderDate, CustomerID);

--Correlated Subquery xarici sorğunun hər sətri üçün ayrıca icra olunan alt sorğudur.
-- Bu səbəbdən böyük verilənlər bazalarında performansı zəiflədə bilər. Eyni nəticəni JOIN ilə əldə etmək mümkündür və bu yanaşma adətən daha səmərəli, oxunaqlı və optimallaşdırılmış hesab olunur.
--Hər məhsulun neçə fərqli sifarişdə satıldığını və ümumi satış miqdarını tapmaq ucun:
select 
    p.ProductID,
    p.ProductName,

    (
        select count(distinct od.OrderID)
        from "Order Details" od
        where od.ProductID = p.ProductID
    ) as TotalOrders,

    (
        select sum(od.Quantity)
        from "Order Details" od
        where od.ProductID = p.ProductID
    ) AS TotalQuantity

FROM Products p;

SELECT
    p.ProductID,
    p.ProductName,
    COUNT(DISTINCT od.OrderID) AS TotalOrders,
    SUM(od.Quantity) AS TotalQuantity

FROM Products p
LEFT JOIN "Order Details" od
    ON p.ProductID = od.ProductID

GROUP BY
    p.ProductID,
    p.ProductName;

JOIN ilə yazılmış sorğuda isə cədvəllər bir dəfə əlaqələndirilir və GROUP BY vasitəsilə nəticələr hesablanır. Buna görə JOIN yanaşması adətən daha səmərəli və daha oxunaqlıdır.

