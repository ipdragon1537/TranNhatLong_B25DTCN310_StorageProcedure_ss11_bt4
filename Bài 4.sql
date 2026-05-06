-- Cách sửa 
DELIMITER $$ 
CREATE PROCEDURE GetPatientDebt(
    IN p_patient_id INT, IN p_phone VARCHAR(20),
    OUT p_total_debt DECIMAL(15,2), OUT p_status_msg VARCHAR(255)
)
BEGIN
    SET p_total_debt = NULL;
    IF p_patient_id IS NULL AND p_phone IS NULL THEN
        SET p_total_debt = 0;
        SET p_status_msg = 'Lỗi: Vui lòng nhập ID hoặc Số điện thoại!';
    ELSE
        IF p_patient_id IS NOT NULL THEN
            SELECT debt INTO p_total_debt 
            FROM Patients 
            WHERE patient_id = p_patient_id;
        ELSE
            SELECT debt INTO p_total_debt 
            FROM Patients 
            WHERE phone = p_phone;
        END IF;
        IF p_total_debt IS NULL THEN
            SET p_total_debt = 0;
            SET p_status_msg = 'Không tìm thấy thông tin bệnh nhân.';
        ELSE
            SET p_status_msg = 'Tra cứu thành công.';
        END IF;
    END IF;
END $$ 
call GetPatientDebt();
CALL GetPatientDebt(5, NULL, @debt, @msg); SELECT @debt, @msg;
CALL GetPatientDebt(NULL, '0987654321', @debt, @msg); SELECT @debt, @msg;
CALL GetPatientDebt(NULL, NULL, @debt, @msg); SELECT @debt, @msg;
CALL GetPatientDebt(9999, NULL, @debt, @msg); SELECT @debt, @msg;
