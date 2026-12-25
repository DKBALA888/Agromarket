use agromarketdb;
select * from farm;
INSERT INTO Farm
(FarmID, FarmName, Region, OwnerName)
VALUES (11, 'Test Farm', 'Coimbatore', 'Bala');
-- primarykey valid
INSERT INTO Produce
(FarmID, CropName, QuantityKg, PricePerKg,
HarvestDate, BestBeforeDate)
VALUES (101, 'Tomato', 100, 30,
'2026-12-25', '2026-12-30');
-- primarykey invalid
INSERT INTO Farm
(FarmID, FarmName, Region, OwnerName)
VALUES (1, 'Test Farm', 'Coimbatore', 'Bala');

-- Produce table — QuantityKg >= 0
-- Valid insertion:
INSERT INTO Produce
(FarmID, CropName, QuantityKg, PricePerKg,
HarvestDate, BestBeforeDate)
VALUES (1, 'Tomato', 100, 30,
'2026-12-25', '2026-12-30');
-- Invalid Insertion
INSERT INTO Produce
(FarmID, CropName, QuantityKg, PricePerKg,
HarvestDate, BestBeforeDate)
VALUES (101, 'Tomato', -100, 30,
'2026-12-25', '2026-12-30');

-- Assuming OrderID 1 and ProduceID 1 exist:
-- Valid insertion:
INSERT INTO OrderItem
(OrderID, ProduceID, QuantityKg)
VALUES (1, 1, 10);

-- Invalid insertion:
INSERT INTO OrderItem
(OrderID, ProduceID, QuantityKg)
VALUES (1, 1, 0);


-- DEFAULT constraint
-- The Order table has a default status of Placed.

-- Valid insertion:
INSERT INTO `Order`
(BuyerID, OrderDate, TotalAmount)
VALUES (1, CURDATE(), 1500);

SELECT * FROM `Order`
WHERE OrderID = LAST_INSERT_ID();

-- Invalid insertion:
INSERT INTO `Order`
(BuyerID, OrderDate, Status, TotalAmount)
VALUES (1, CURDATE(), NULL, 1500);


-- FOREIGN KEY constraint
-- Valid insertion:
INSERT INTO DeliveryRoute
(FarmID, BuyerID, DistanceKm, EstimatedHours)
VALUES (1, 1, 50, 2);


-- Invalid insertion:
INSERT INTO DeliveryRoute
(FarmID, BuyerID, DistanceKm, EstimatedHours)
VALUES (99999, 1, 50, 2);
