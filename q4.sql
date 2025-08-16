DELIMITER $$

CREATE PROCEDURE SendWatchTimeReport()
BEGIN
    DECLARE current_sub_id INT;
    DECLARE flag INT DEFAULT 0;

    DECLARE cur CURSOR FOR SELECT DISTINCT SubscriberID FROM WatchHistory;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET flag = 1;

    OPEN cur;

    report_loop: LOOP
        
        FETCH cur INTO current_sub_id;

        IF flag THEN
            LEAVE report_loop;
        END IF;

        CALL GetWatchHistoryBySubscriber(current_sub_id);

    END LOOP;

    CLOSE cur;

END$$

DELIMITER ;