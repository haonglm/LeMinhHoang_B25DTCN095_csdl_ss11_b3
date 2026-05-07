
DELIMITER //
CREATE PROCEDURE cost_calculation(
    IN p_total_price DECIMAL(15,2),
    IN p_patient_face VARCHAR(10),
    OUT p_amount_collected DECIMAL(15,2),
    OUT p_Notification VARCHAR(100)
)
BEGIN
    IF p_total_price < 0 THEN
        SET p_amount_collected = 0;
        SET p_Notification = 'Lỗi: Chi phí không hợp lệ';
    
    ELSE
        CASE p_patient_face
            WHEN 'BHYT' THEN 
                SET p_amount_collected = p_total_price * 0.2;
            WHEN 'VIP' THEN 
                SET p_amount_collected = p_total_price * 0.9;
            WHEN 'THUONG' THEN 
                SET p_amount_collected = p_total_price;
            ELSE 
                SET p_amount_collected = p_total_price;
        END CASE;
        SET p_Notification = 'Đã tính toán xong';
    END IF;
END //
DELIMITER ;

CALL cost_calculation(1000000, 'BHYT', @p_amount_collected, @p_Notification);
SELECT @p_amount_collected AS 'Số tiền thu', @p_Notification AS 'Thông báo';

CALL cost_calculation(1000000, 'VIP', @p_amount_collected, @p_Notification);
SELECT @p_amount_collected AS 'Số tiền thu', @p_Notification AS 'Thông báo';

CALL cost_calculation(1000000, 'THUONG', @p_amount_collected, @p_Notification);
SELECT @p_amount_collected AS 'Số tiền thu', @p_Notification AS 'Thông báo';

CALL cost_calculation(-500000, 'VIP', @p_amount_collected, @p_Notification);
SELECT @p_amount_collected AS 'Số tiền thu', @p_Notification AS 'Thông báo';