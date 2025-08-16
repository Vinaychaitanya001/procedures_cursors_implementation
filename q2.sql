DELIMITER $$

CREATE PROCEDURE GetWatchHistoryBySubscriber(IN sub_id INT)
BEGIN
    SELECT s.Title, w.WatchTime
    FROM WatchHistory AS w
    INNER JOIN Shows AS s ON w.ShowID = s.ShowID
    WHERE w.SubscriberID = sub_id;
END$$

DELIMITER ;