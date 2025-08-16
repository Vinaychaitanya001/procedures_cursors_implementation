DELIMITER $$

CREATE PROCEDURE ListALLSubscribers()
BEGIN
    -- declaring the variable
    DECLARE sub_name VARCHAR(100);
    DECLARE flag INT DEFAULT 0;

    -- declaring the cursor
    DECLARE cur CURSOR FOR SELECT SubscriberName FROM Subscribers;

    -- 3. Declaring the flag for handling the last row
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET flag = 1;

    -- 4. Opening the cursor
    OPEN cur;

    -- 5. Creating loop to itterate the rows
    read_loop: LOOP
        -- Fetching the data in sub_name
        FETCH cur INTO sub_name;

        -- If flag==1 then stop the loop
        IF flag THEN
            LEAVE read_loop;
        END IF;

        -- Display the subscriber name
        SELECT sub_name;

    END LOOP;

    -- 6. Close the cursor to clean up.
    CLOSE cur;

END$$

DELIMITER ;