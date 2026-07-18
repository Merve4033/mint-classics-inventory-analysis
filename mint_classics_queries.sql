USE mintclassics;
SHOW TABLES;
DESCRIBE warehouses;
DESCRIBE products;
DESCRIBE orders;
DESCRIBE orderdetails;

SELECT 
    warehouseCode,
    COUNT(productCode) AS urun_sayisi,
    SUM(quantityInStock) AS toplam_stok
FROM products
GROUP BY warehouseCode;


SELECT 
    w.warehouseCode,
    w.warehouseName,
    w.warehousePctCap,
    COUNT(p.productCode) AS urun_sayisi,
    SUM(p.quantityInStock) AS toplam_stok
FROM warehouses w
LEFT JOIN products p ON w.warehouseCode = p.warehouseCode
GROUP BY w.warehouseCode, w.warehouseName, w.warehousePctCap;



SELECT 
    p.productCode,
    p.productName,
    p.warehouseCode,
    p.quantityInStock,
    SUM(od.quantityOrdered) AS toplam_satilan,
    p.quantityInStock - IFNULL(SUM(od.quantityOrdered), 0) AS fark
FROM products p
LEFT JOIN orderdetails od ON p.productCode = od.productCode
GROUP BY p.productCode, p.productName, p.warehouseCode, p.quantityInStock
ORDER BY toplam_satilan ASC
LIMIT 15;

SELECT 
    p.productCode,
    p.productName,
    p.warehouseCode,
    p.quantityInStock
FROM products p
LEFT JOIN orderdetails od ON p.productCode = od.productCode
WHERE od.productCode IS NULL;

SELECT 
    p.warehouseCode,
    SUM(p.quantityInStock) AS toplam_stok,
    SUM(od.quantityOrdered) AS toplam_satilan,
    ROUND(SUM(od.quantityOrdered) / SUM(p.quantityInStock) * 100, 2) AS satis_devir_orani
FROM products p
LEFT JOIN orderdetails od ON p.productCode = od.productCode
GROUP BY p.warehouseCode
ORDER BY satis_devir_orani ASC;

SELECT 
    COUNT(*) AS toplam_urun,
    COUNT(DISTINCT warehouseCode) AS depo_sayisi,
    COUNT(DISTINCT productLine) AS urun_hatti_sayisi,
    AVG(quantityInStock) AS ortalama_stok,
    MIN(quantityInStock) AS min_stok,
    MAX(quantityInStock) AS max_stok
FROM products;

