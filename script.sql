

--Создайте пользователя jhon с паролем «qwerty»

create user if not exists jhon identified with plaintext_password by 'qwerty'

show users

--default
--jhon


--Создайте роль devs

create role if not exists devs

show roles

--devs


--Выдайте роли devs права на SELECT на любую таблицу


create table table1 (
	f1 UInt16
)
engine = MergeTree()

grant select on default.table1 to devs with grant option


select role_name
	,database
	,table
	,*
from system.grants
where role_name = 'devs'

--devs	default	table1


--Выдайте роль devs пользователю jhon

grant devs to jhon


select user_name
	,granted_role_name
	,*
from system.role_grants
where user_name = 'jhon'

--jhon	devs


--Предоставьте результаты SELECT из system-таблиц, соответствующих созданным сущностям


