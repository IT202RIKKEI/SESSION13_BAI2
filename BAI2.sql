DELIMITER //
CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON appointments
FOR EACH ROW
BEGIN
	IF OLD.status = 'Completed' THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'lỖI: Không được thao tác trên lịch khám đã đóng sổ';
	END IF;
END//
DELIMITER ;

UPDATE appointments
SET status = 'pending'
WHERE appointment_id = 104;