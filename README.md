# Занятие: MySQL DDL & DML  
**Студент:** Константин Морозов 

## Задание 1

### 1.1 – 1.3: Поднятие MySQL и создание пользователя
- Чистый инстанс MySQL 8.0+ поднят через Docker.  
- Создан пользователь `sys_temp`.  
- Список пользователей:  
![Скриншот пользователей](screenshots/sys_temp.png)



### 1.4 – 1.5: Выдача всех прав пользователю
- Выданы все права пользователю `sys_temp` с GRANT OPTION.  
- Проверка прав:  
![Скриншот прав пользователя](screenshots/sys_temp_grants.png)



### 1.6: Переподключение под sys_temp
- Подключение прошло успешно через Docker:  
```bash
docker exec -it mysql8 mysql -u sys_temp -p
```

### 1.7: Восстановление дампа базы Sakila

- Дамп базы sakila-db загружен и импортирован:

```bash
docker exec -i mysql8 mysql -u root -prootpass < sakila-schema.sql
docker exec -i mysql8 mysql -u root -prootpass < sakila-data.sql
```

### 1.8: Просмотр таблиц / ER-диаграмма

- Список таблиц базы sakila (скриншот):


![ER-диаграмма (если работа в IDE):](screenshots/sakila_er.png)


## Задание 2

- Составлена таблица с названиями таблиц и их первичными ключами базы данных sakila:

| Название таблицы | Название первичного ключа |
| ---------------- | ------------------------- |
| actor            | actor_id                  |
| address          | address_id                |
| category         | category_id               |
| city             | city_id                   |
| country          | country_id                |
| customer         | customer_id               |
| film             | film_id                   |
| film_actor       | actor_id, film_id         |
| film_category    | film_id, category_id      |
| inventory        | inventory_id              |
| language         | language_id               |
| payment          | payment_id                |
| rental           | rental_id                 |
| staff            | staff_id                  |
| store            | store_id                  |

