GRANT pg_read_server_files TO admin; -- для чтения файлов конфига 

--Копирование в сессионную переменную ключей
SELECT set_config('app.pub_key', pg_read_file('/etc/postgresql/ssl/pub.key'), false);
SELECT set_config('app.priv_key', pg_read_file('/etc/postgresql/ssl/priv.key'), false);