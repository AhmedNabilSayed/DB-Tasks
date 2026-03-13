sp_configure 'clr_enable' , 1
GO
reconfigure



EXEC sp_configure 'clr strict security', 0;
RECONFIGURE;


create table shapes
(
	_id int,
	_desc varchar(50),
	_coords Circle
)

select _desc from shapes
where _coords.x >= 7