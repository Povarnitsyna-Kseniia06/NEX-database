ЧАСТЬ 3. Процедурные расширения SQL
Создать несколько хранимых процедур (PROCEDURE) для расчета описательной статистики и внесения новой строки с текущей датой в новую таблицу
Расчет средней цены тарифа
CREATE PROCEDURE avg_price ( )
select AVG(price) AS avg_tariff_price
FROM tariffs;

call avg_price( );
Создание таблицы с id и датой
create table data_nex(
   id int AUTO_INCREMENT  primary key,
created_date Date
);
Добавление записи с текущей датой
CREATE PROCEDURE add_date ()
INSERT into data_nex( created_date )
VALUES (curdate() );

call add_date();
select *from data_nex;
Расчет суммы цен
CREATE PROCEDURE sum_price()
select SUM(price ) AS total_price
FROM  tariffs;

CALL sum_price();

 Функции (FUNCTION)
Создать несколько функций для расчета количества позиций по условию, записать результат в локальную переменную и вернуть
Подсчет количества нейросетей с бесплатной версией с использованием локальной переменной
DELIMITER  //
CREATE FUNCTION count_free_ai()
RETURNS INT
begin
DECLARE amount INT DEFAULT 0;
   SELECT COUNT(*) INTO amount
FROM ai_tools
where free_version = 1;
RETURN amount;
END //
DELIMITER ;
select count_free_ai();

Создание функции для проверки наличия бесплатной версии с локальной переменной
DELIMITER //
CREATE FUNCTION check_free_ai(ai_name VARCHAR(100))
RETURNS VARCHAR(10)
begin
DECLARE result VARCHAR(10);
   SELECT IF(free_version =1,'ДА', 'НЕТ')
INTO result
FROM ai_tools
where ai_tool_name = ai_name;
RETURN result;
END //
DELIMITER ;
select check_free_ai('ChatGPT');



 ЧАСТЬ 3,5. Триггеры и курсоры
Создать несколько триггеров (TRIGGER) для автоматического подсчета количества при добавлении и удалении записей
Создание и заполнение таблицы ai_count
CREATE TABLE ai_count (
   id int PRIMARY key,
amount INT
);
INSERT INTO ai_count (id,amount)
select 1, count(*)\
from ai_tools;
select * from ai_count;
Триггер на добавление нейросети
DELIMITER //
CREATE TRIGGER add_ai_1
After insert on ai_tools
FOR EACH ROW
begin
DECLARE total_ai int DEFAULT 0;
SELECT COUNT(*)  INTO total_ai
from ai_tools;
update ai_count
set amount= total_ai
where id=1;
END //
DELIMITER ;

Триггер на удаление нейросети

DELIMITER //
CREATE TRIGGER delete_ai
AFTER DELETE ON ai_tools
FOR EACH ROW
begin
DECLARE total_ai int DEFAULT 0;
SELECT COUNT(*) INTO total_ai
 from ai_tools;
update ai_count
set amount= total_ai
where id=1;
END //
DELIMITER ;

 Курсоры (CURSOR)
Создать несколько курсоров (DECLARE … CURSOR) для резервного копирования содержимого таблицы8
Резервное копирование таблицы developers
CREATE TABLE developers2(
developer_name VARCHAR(100) primary key,
  country VARCHAR( 50),
website VARCHAR( 255 )
);
DELIMITER //
CREATE PROCEDURE copy_developers()
begin
declare cur CURSOR FOR
select * from developers;
FOR rec IN cur DO
   insert into developers2
values (rec.developer_name, rec.country,rec.website);
end for;
END //
DELIMITER ;
call copy_developers();
select * from developers2;
Резервное копирование таблицы tariffs
create table tariffs2(
tariff_name VARCHAR(100) primary key,
  price decimal(10,2) ,
currency VARCHAR(10),
tariff_description text,
 ai_tool_name varchar(100)
);
DELIMITER //
create procedure copy_tariffs()
begin
DECLARE cur CURSOR FOR
select * from tariffs;
FOR rec IN cur DO
  insert into tariffs2
values (rec.tariff_name, rec.price,rec.currency,
 rec.tariff_description, rec.ai_tool_name);
end for;
END //
DELIMITER ;
call copy_tariffs();
select * from tariffs2;
 
