-- code cũ
DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    -- Kiểm tra ngày khám mới có nhỏ hơn thời gian hiện tại không
    IF old.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loi: Khong the doi lich kham ve thoi diem trong qua khu!';
    END IF;
END //

DELIMITER ;

-- lời giải
UPDATE Appointments
SET appointment_date = '2025-01-01 08:00:00'
WHERE appointment_id = 104;
/*Trigger cũ lại kiểm tra OLD.appointment_date < NOW() nên chỉ xét lịch cũ có ở quá khứ hay không, thay vì kiểm tra ngày mới được nhập.
Vì vậy khi người dùng cập nhật lịch sang một thời điểm quá khứ, hệ thống vẫn cho phép thực hiện và không chặn được lỗi.
*/

DELIMITER //
drop trigger PrePreventPastAppointments;

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    -- Kiểm tra ngày khám mới có nhỏ hơn thời gian hiện tại không
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loi: Khong the doi lich kham ve thoi diem trong qua khu!';
    END IF;
END //

DELIMITER ;

