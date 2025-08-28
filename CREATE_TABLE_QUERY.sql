CREATE TABLE IF NOT EXISTS supply_chain_data (
    ProductType VARCHAR(100),
    SKU VARCHAR(50) PRIMARY KEY,
    Price NUMERIC(12,2),
    Availability VARCHAR(50),
    NumberOfProductsSold INT,
    RevenueGenerated NUMERIC(14,2),
    CustomerDemographics VARCHAR(255),
    StockLevels INT,
    LeadTimes INT,
    OrderQuantities INT,
    ShippingTimes INT,
    ShippingCarriers VARCHAR(100),
    ShippingCosts NUMERIC(12,2),
    SupplierName VARCHAR(150),
    Location VARCHAR(150),
    SupplierLeadTime INT,
    ProductionVolumes INT,
    ManufacturingLeadTime INT,
    ManufacturingCosts NUMERIC(14,2),
    InspectionResults VARCHAR(100),
    DefectRates NUMERIC(5,2),
    TransportationModes VARCHAR(100),
    Routes VARCHAR(255),
    TransportationCosts NUMERIC(14,2)
);


-- DROP TABLE public.procurement_data;

-- Total Products sold by producttype
-- select 
-- producttype, location,
-- SUM(numberofproductssold) as total_products_sold,
-- SUM(revenuegenerated) as total_revenue

-- from supply_chain_data
-- group by producttype, location
-- order by producttype, location

-- Top suppliers by spend, volume and reliabiltiy
SELECT 
	   SupplierName,
	   AVG(productionvolumes) as AvgProductionVolumes,
	   AVG(DefectRates) AS AvgDefectRate
FROM supply_chain_data
GROUP BY SupplierName
LIMIT 10;
	   


-- Supplier performance
SELECT 
	   SupplierName,
       SUM(RevenueGenerated) AS TotalRevenue,
       AVG(SupplierLeadTime) AS AvgLeadTime,
       SUM(TransportationCosts + ManufacturingCosts + shippingcosts) AS TotalCosts
FROM supply_chain_data
GROUP BY SupplierName
ORDER BY TotalRevenue DESC
LIMIT 10;

-- Product wise revenue
SELECT 
		producttype,
		SUM(numberofproductssold) AS totalProductsSold,
		SUM(RevenueGenerated) AS TotalRevenue
FROM supply_chain_data
GROUP BY producttype

-- Region wise revenue
SELECT 
		location,
		SUM(numberofproductssold) AS totalProductsSold,
		SUM(RevenueGenerated) AS TotalRevenue
FROM supply_chain_data
GROUP BY location

-- Operational efficiency 1: Lead time of all products
SELECT 
		producttype,
		AVG(leadtimes) as AvgLeadtime,
		AVG(SupplierLeadTime) as AvgSupplierLeadTime
FROM supply_chain_data
GROUP BY producttype
		
-- Operational efficiency 2: Shipping Carriers
SELECT
		shippingcarriers,
		ROUND(AVG(shippingtimes), 2) as Avgshippingleadtimes,
		ROUND(AVG(shippingcosts), 2) as Avgshippingcosts,
		ROUND(AVG(defectrates), 2) as Avgdefectrates,
		ROUND(AVG(transportationcosts), 2) as Avgtransportationcosts
FROM supply_chain_data
GROUP BY shippingcarriers
		
		


select * from supply_chain_data
limit 10



