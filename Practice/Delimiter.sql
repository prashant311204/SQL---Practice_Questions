use world;
Delimiter //
CREATE PROCEDURE all_data()
BEGIN
    select * from city;
END//

Delimiter ;
call all_data;


