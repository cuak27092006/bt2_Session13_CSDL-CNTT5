/*
Phần A
UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;
Giải thích

Phải dùng OLD.status vì đây là trạng thái cũ của lịch khám trước khi update.
Nếu OLD.status = 'Completed' thì mới chặn cập nhật để tránh sửa dữ liệu đã đóng sổ.
*/
-- Phần B
USE RikkeiClinicDB;
-- DROP Trigger cũ
DROP TRIGGER IF EXISTS PreventStatusRevert;
-- CREATE Trigger mới
DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE
ON Appointments
FOR EACH ROW
BEGIN

    IF OLD.status = 'Completed' THEN
    
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Không được sửa lịch khám đã Completed';

    END IF;

END //

DELIMITER ;