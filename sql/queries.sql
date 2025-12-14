-- 1. Создание пользователя sys_temp
CREATE USER 'sys_temp'@'%' IDENTIFIED BY 'password';

-- 2. Выдача всех прав пользователю
GRANT ALL PRIVILEGES ON *.* TO 'sys_temp'@'%' WITH GRANT OPTION;
FLUSH PRIVILEGES;

-- 3. Проверка прав
SHOW GRANTS FOR 'sys_temp'@'%';

-- 4. Смена типа аутентификации
ALTER USER 'sys_temp'@'%' IDENTIFIED WITH mysql_native_password BY 'password';

-- 5. Проверка таблиц
USE sakila;
SHOW TABLES;
