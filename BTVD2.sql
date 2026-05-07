USE RikkeiClinicDB;

DELIMITER //
CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    UPDATE Inventory
    SET stock_quantity = stock_quantity + p_quantity
    WHERE item_id = p_item_id;
END //
DELIMITER ;

CALL AddInventory(10, -50);

DROP PROCEDURE  AddInventory;

DELIMITER //
CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    DECLARE v_count INT;
    SELECT COUNT(*) INTO v_count
    FROM Inventory
    WHERE item_id = p_item_id;

    IF v_count = 0 THEN
        SELECT 'Item không tồn tại' AS 'thông báo';
    ELSEIF p_quantity <= 0 THEN
        SELECT 'Số lượng phải lớn hơn  0' AS 'thông báo';
    ELSE
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
    END IF;
END //
DELIMITER ;
Call AddInventory(11,20);