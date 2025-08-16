DELIMITER $$

CREATE PROCEDURE PrintAllWatchHistories() 
BEGIN
    DECLARE current_sub_id INT;
    DECLARE flag INT DEFAULT 0;

    DECLARE cur CURSOR FOR SELECT SubscriberID FROM Subscribers;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET flag = 1;

    OPEN cur;

    history_loop: LOOP
        FETCH cur INTO current_sub_id;

        IF flag THEN
            LEAVE history_loop;
        END IF;

        CALL GetWatchHistoryBySubscriber(current_sub_id);

    END LOOP;

    CLOSE cur;

END$$

DELIMITER ;