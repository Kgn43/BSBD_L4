/*

#Задание 2

#Расшифровка симметричным клюяём
SELECT last_name, pgp_sym_decrypt(phone::bytea, 'ABOBA'), pgp_sym_decrypt(address::bytea, 'ABOBA') FROM app.clients LIMIT 100;

#Копирование в сессионную переменную ключей
SELECT set_config('app.pub_key', pg_read_file('/etc/postgresql/ssl/pub.key'), false);
SELECT set_config('app.priv_key', pg_read_file('/etc/postgresql/ssl/priv.key'), false);

#Изменение типа поля
ALTER TABLE app.employees ALTER COLUMN login TYPE bytea USING login::bytea;

#Получение без расшифровки
SELECT last_name, convert_from(login, 'utf8')FROM app.employees;

#Шифруем
UPDATE app.employees 
SET login = pgp_pub_encrypt(
    convert_from(login, 'utf8'), 
    dearmor(current_setting('app.pub_key'))
);

#Расшифровка
SELECT 
    last_name, 
    pgp_pub_decrypt(
        login, 
        dearmor(current_setting('app.priv_key')), 
        'aboba'
    ) AS decrypted_login
FROM app.employees;



SELECT datname, usename, ssl, cipher, client_addr
FROM pg_stat_ssl
JOIN pg_stat_activity ON pg_stat_ssl.pid = pg_stat_activity.pid
WHERE pg_stat_activity.pid = pg_backend_pid();





#Задание 5

#Расшифровка ассимметрии

EXPLAIN ANALYZE 
SELECT pgp_pub_decrypt(
    login::bytea, 
    dearmor(current_setting('app.priv_key')), 
    'aboba' 
) FROM app.employees;


root@7ab03c8c8622:/etc/postgresql/ssl# cp /etc/postgresql/ssl/pub.key /var/lib/postgresql/18/docker/
root@7ab03c8c8622:/etc/postgresql/ssl# cp /etc/postgresql/ssl/priv.key /var/lib/postgresql/18/docker/
root@7ab03c8c8622:/etc/postgresql/ssl# cp /etc/postgresql/ssl/pub.key /var/lib/postgresql/data/
cp /etc/postgresql/ssl/priv.key /var/lib/postgresql/data/
cp: cannot create regular file '/var/lib/postgresql/data/': Not a directory
cp: cannot create regular file '/var/lib/postgresql/data/': Not a directory
root@7ab03c8c8622:/etc/postgresql/ssl# chown postgres:postgres /var/lib/postgresql/18/docker/pub.key
root@7ab03c8c8622:/etc/postgresql/ssl# chown postgres:postgres /var/lib/postgresql/18/docker/priv.key
root@7ab03c8c8622:/etc/postgresql/ssl#


*/