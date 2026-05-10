USE RikkeiClinicDB;

UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;
/*
Để kiểm tra xem một lịch khám trong quá khứ đã hoàn thành hay chưa, bạn phải dùng đối tượng OLD 
Vì OLD là trạng thái trước khi cập nhật, giúp xác định bản ghi đã ở trạng thái 'Completed' từ trước hay chưa
*/
DROP TRIGGER IF EXISTS PreventStatusRevert;
DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Lỗi: Không được phép thay đổi trạng thái của lịch khám đã Completed!';
    END IF;
END //

DELIMITER ;
