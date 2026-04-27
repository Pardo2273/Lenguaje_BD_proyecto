drop schema mahonia ;
drop user admin;
/*Se crea la base de datos */
CREATE SCHEMA mahonia;
/*Se crea la tabla producto*/

create user 'admin'@'%' identified by 'admin';
/*Asignacion de privilegios a la base de datos mahonia */
grant all privileges on mahonia.* to 'admin'@'%';
flush privileges;


--TABLA CATEGORIA
CREATE TABLE CATEGORIA(
idCategoria number,
descripcion varchar2(30),
activo varchar2(1) check(activo in ('T','F')));--SI ES T ES TRUE Y SIN ES F ES FALSE
/*creamos la llave primaria de la tabla categoria*/
ALTER TABLE CATEGORIA ADD CONSTRAINT CAT_PK PRIMARY KEY(idCategoria); 

--TABLA ENCARGADO
CREATE TABLE ENCARGADO(
idEncargado number,
nombre varchar2(20),
primerApellido varchar2(20),
rol varchar2(30),
descripcion varchar2(100),
idCategoria number);
/*LLAVES PRIMARIA Y FOREANEA DE LA TABLA ENCARGADO*/
ALTER TABLE ENCARGADO ADD CONSTRAINT PK_ENCARG PRIMARY KEY(idEncargado);
ALTER TABLE ENCARGADO ADD CONSTRAINT FK_ENCARG FOREIGN KEY(idCategoria) REFERENCES CATEGORIA(idCategoria);

-- TABLA PRODUCTO 
CREATE TABLE PRODUCTO(
idProducto number,
descripcion varchar2(20),
precio decimal,
cantidad number,
activo varchar2(1) check(activo in ('T','F')),--SI ES T ES TRUE Y SIN ES F ES FALSE
imagen varchar2(2000),
idCategoria number);
/*declaramos las llaves segun corresponde de la tabla producto*/
ALTER TABLE PRODUCTO ADD CONSTRAINT PK_PRODUCT PRIMARY KEY(idProducto);
ALTER TABLE PRODUCTO ADD CONSTRAINT FK_PRODUCT FOREIGN KEY(idCategoria) REFERENCES CATEGORIA(idCategoria);
ALTER TABLE PRODUCTO MODIFY(descripcion varchar2(60));--ME TOCO CAMBIARLO DEBIDO A QUE ERA MUY PEQUENO

--TABLA INGRESO PRODUCTO
CREATE TABLE INGRESO_PRODUCTO(
idIngreso number,
fechaIngreso date,
subtotal number,
total number,
idProducto number);--EN ESTA TABLA HABIA UN ID VENDEDOR PERO ESA TABLA NO ESTA CREADA POR LO QUE NO LO ANADI
/*PROCEDO A HACER LAS LLAVES*/
ALTER TABLE INGRESO_PRODUCTO ADD CONSTRAINT PK_INPRODUCT PRIMARY KEY(idIngreso);
ALTER TABLE INGRESO_PRODUCTO ADD CONSTRAINT FK_INTPRODUCT FOREIGN KEY(idProducto) REFERENCES PRODUCTO(idProducto);

--TABLA CLIENTES
CREATE TABLE CLIENTE(
idCliente number,
nombre varchar2(20),
apellidos varchar2(30),
telefono varchar2(20),
idProducto number);
/*anadimos la llave de la tabla*/
ALTER TABLE CLIENTE ADD CONSTRAINT PK_CLIENTE PRIMARY KEY(idCliente);
ALTER TABLE CLIENTE ADD CONSTRAINT FK_CLIENTE FOREIGN KEY(idProducto) REFERENCES PRODUCTO(idProducto);/*esta ya no es necesaria, se quito*/
ALTER TABLE CLIENTE DROP COLUMN idProducto;--esto debido a que no tiene sentido esa relacion en esa tabla.


--TABLA PEDIDO
CREATE TABLE PEDIDO(
idPedido number,
idCliente number,
nombre varchar2(20),
direccion varchar2(30),
precio decimal,
cantidad number);
/*llaves*/
ALTER TABLE PEDIDO ADD CONSTRAINT PK_PEDI PRIMARY KEY(idPedido);
ALTER TABLE PEDIDO ADD CONSTRAINT FK_PEDI FOREIGN KEY(idCliente) REFERENCES CLIENTE(idCliente);

--TABLA DETALLE
CREATE TABLE DETALLE(
idDetalle number,
direccion varchar2(100),
idpedido number);
/*asignamos las llaves conforme a lo establecido*/
ALTER TABLE DETALLE ADD CONSTRAINT PK_DETALLE PRIMARY KEY(idDetalle);
ALTER TABLE DETALLE ADD CONSTRAINT FK_DETALLE FOREIGN KEY(idPedido) REFERENCES PEDIDO(idPedido);


/*PROCEDO A INSERTAR LOS DATOS A LAS TABLAS*/
INSERT INTO CATEGORIA(idCategoria, descripcion, activo)
VALUES(1,'Blusas','T');
INSERT INTO CATEGORIA(idCategoria, descripcion, activo)
VALUES(2,'Cardigan','T');
INSERT INTO CATEGORIA(idCategoria, descripcion, activo)
VALUES(3, 'Shorts','T');
INSERT INTO CATEGORIA(idCategoria, descripcion, activo)
VALUES(4,'Pantalones','T');
INSERT INTO CATEGORIA(idCategoria, descripcion, activo)
VALUES(5,'Deporte','T');
INSERT INTO CATEGORIA(idCategoria, descripcion, activo)
VALUES(6,'Accesorios','T');
INSERT INTO CATEGORIA(idCategoria, descripcion, activo)
VALUES(7,'Playa','T');
SELECT * FROM CATEGORIA;
/*TRATE DE INSERTARLO DE FORMA MULTIPLE PERO NO ME PERMITIA, POR ESO LO INSERTE DE ESTA MANERA*/


INSERT INTO ENCARGADO(idEncargado, nombre, primerApellido, rol, descripcion, idCategoria)
VALUES(1,'Carlos', 'Fernandez', 'Administrador' ,'Administrador general', 1);
INSERT INTO ENCARGADO(idEncargado, nombre, primerApellido, rol, descripcion, idCategoria)
VALUES(2,'Gabriela', 'Alvarez', 'Secretario' ,'Secretario a prendas superiores', 2);
INSERT INTO ENCARGADO(idEncargado, nombre, primerApellido, rol, descripcion, idCategoria)
VALUES(3,'Joseph', 'Hines', 'Vendedor' ,'Vendedor de Pantalones', 4);
INSERT INTO ENCARGADO(idEncargado, nombre, primerApellido, rol, descripcion, idCategoria)
VALUES(4,'Eduardo', 'Rodrigo', 'Vendedor' ,'Vendedor de Shorts', 3);
INSERT INTO ENCARGADO(idEncargado, nombre, primerApellido, rol, descripcion, idCategoria)
VALUES(5,'Rebeca', 'Fallas', 'Secretario' ,'Secretario productos playeros', 7);
INSERT INTO ENCARGADO(idEncargado, nombre, primerApellido, rol, descripcion, idCategoria)
VALUES(6,'Maria', 'Solano', 'Vendedor' ,'Vendedor de accesorios', 6);
INSERT INTO ENCARGADO(idEncargado, nombre, primerApellido, rol, descripcion, idCategoria)
VALUES(7,'Francella', 'Prado', 'Vendedor' ,'Vendedor de productos deportivos', 5);
SELECT * FROM ENCARGADO;


INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(1,'Blusa Naranja',5500,7,'T','',1);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(2,'Blusa Casual',1500,17,'T','',1);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(3,'Blusa Formal',54500,27,'T','',1);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(4,'Blusa Roja',4000,37,'T','',1);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(5,'Blusa Celeste',6000,45,'T','',1);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(6,'Blusa Verde',7050,10,'T','',1);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(7,'Blusa Morada',10000,55,'T','',1);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(8,'Blusa Turquesa',7850,2,'T','',1);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(9,'Blusa Amarilla',6300,4,'T','',1);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(10,'Blusa Contemporanea',6035,6,'T','',1);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(11,'Cardigan Tejido',14000,3,'T','',2);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(12,'Cardigan de Cuero',22000,17,'T','',2);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(13,'Cardigan Formal',15000,70,'T','',2);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(14,'Cardigan Casual',20000,8,'T','',2);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(15,'Cardigan Animado',21500,2,'T','',2);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(16,'Cardigan Personalizado',45000,60,'T','',2);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(17,'Cardigan Cafe Oscuro',30000,3,'T','',2);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(18,'Cardigan Cafe Claro',15000,60,'T','',2);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(19,'Cardigan Negro Casual',15500,14,'T','',2);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(20,'Cardigan Negro Formal',35500,21,'T','',3);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(21,'Short negro',5000,15,'T','',3);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(22,'Short blanco',4500,20,'T','',3);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(23,'Short playero',3000,12,'T','',3);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(24,'Short celeste',2000,21,'T','',3);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(25,'Short amarillo',6000,20,'T','',3);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(26,'Short nike',35500,60,'T','',3);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(27,'Short adidas',30000,21,'T','',3);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(28,'Short puma',50000,10,'T','',3);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(29,'Short new balance',15000,1,'T','',3);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(30,'Short under armony',10000,13,'T','',3);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(31,'Pantalon Negro Casual',10000,60,'T','',4);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(32,'Pantalon Blanco Formal',15000,13,'T','',4);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(33,'Pantalon Informal',22000,15,'T','',4);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(34,'Pantalon nike',25000,3,'T','',4);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(35,'Pantalon Adidas',30000,13,'T','',4);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(36,'Pantalon Under Armony',10000,130,'T','',4);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(37,'Pantalon de Ceda',1000,1,'T','',4);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(38,'Pantalon Colegial',10000,25,'T','',4);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(39,'Pantalon Oriental',50000,20,'T','',4);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(40,'Pantalon Azul Rey',6000,10,'T','',4);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(41,'Camisa Deportiva',10000,10,'T','',5);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(42,'Short nike deportivo',50000,30,'T','',5);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(43,'Camisa nike deportiva',25000,20,'T','',5);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(44,'Camisa adidas deportiva',40000,5,'T','',5);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(45,'Short deportivo adidas',30000,11,'T','',5);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(46,'Buzo deportivo negro',5000,5,'T','',5);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(47,'Enterizo bicibleta',35000,80,'T','',5);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(48,'Enterizo Patinaje',60000,70,'T','',5);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(49,'Medias deportivas',12350,50,'T','',5);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(50,'Guantes bicicleta',6000,90,'T','',5);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(51,'Reloj Formal',60000,9,'T','',6);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(52,'Anillo',30000,19,'T','',6);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(53,'Gorro',15000,50,'T','',6);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(54,'Pulsera Hawaiana',6000,20,'T','',6);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(55,'Pulsera Ojo de Buey',600,1,'T','',6);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(56,'Reloj Casual',6000,14,'T','',6);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(57,'Llavero Mario Kart',1200,5,'T','',6);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(58,'Llavero One Piece',2500,9,'T','',6);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(59,'Figura Naruto',5000,7,'T','',6);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(60,'Figura Dios Itachi',9000,60,'T','',6);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(61,'Sombrero Playero',45000,20,'T','',7);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(62,'Sandalias de playa',5000,10,'T','',7);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(63,'Camiseta tirantes playera',17000,60,'T','',7);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(64,'Camiseta manga corta playera',16000,40,'T','',7);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(65,'Crocs playeros',35000,70,'T','',7);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(66,'Sombrilla de playa',45000,20,'T','',7);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(67,'Pantaloneta playera',5000,12,'T','',7);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(68,'Bloqueador',20000,40,'T','',7);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(69,'Bronceador',45000,10,'T','',7);
INSERT INTO PRODUCTO(idProducto, descripcion, precio, cantidad, activo, imagen, idCategoria)
VALUES(70,'Sombrila de mano playera',30000,1,'T','',7);
select * from PRODUCTO;


INSERT INTO INGRESO_PRODUCTO(idIngreso, fechaIngreso, subtotal, total, idProducto)
VALUES(1, '20/01/2022',450000,500000,1);
INSERT INTO INGRESO_PRODUCTO(idIngreso, fechaIngreso, subtotal, total, idProducto)
VALUES(2, '10/02/2022',250000,350000,2);
INSERT INTO INGRESO_PRODUCTO(idIngreso, fechaIngreso, subtotal, total, idProducto)
VALUES(3, '19/02/2022',600000,800000,3);
INSERT INTO INGRESO_PRODUCTO(idIngreso, fechaIngreso, subtotal, total, idProducto)
VALUES(4, '01/03/2022',741000,1000000,4);
INSERT INTO INGRESO_PRODUCTO(idIngreso, fechaIngreso, subtotal, total, idProducto)
VALUES(5, '30/04/2022',600000,800000,5);
INSERT INTO INGRESO_PRODUCTO(idIngreso, fechaIngreso, subtotal, total, idProducto)
VALUES(6, '30/5/2022',260000,400000,6);
INSERT INTO INGRESO_PRODUCTO(idIngreso, fechaIngreso, subtotal, total, idProducto)
VALUES(7, '01/06/2022',405000,500000,7);
SELECT * FROM INGRESO_PRODUCTO;


INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(1,'Gabriel','Prado Lopez', '7898-5556');
INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(2,'Maria','Ramirez Zamora', '6232-2365');
INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(3,'Rubi','Perez Ramirez', '4125-5520');
INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(4,'Josue','Parral Cascante', '8745-2547');
INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(5,'Andrea','Castro Carazo', '6302-0214');
INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(6,'Ana','Solano Carmona', '7050-2030');
INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(7,'Keneth','Castro Fernandez', '8787-4010');
INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(8,'Andres','Solis Solis', '8525-2035');
INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(9,'Celeste','Madrigal Portilla', '4201-8789');
INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(10,'Karla','Hartley Hines', '6231-5478');
INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(11,'Adrian','Paniagua Paganella', '6996-3223');
INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(12,'Karen','Sanabria Perez', '85220-0258');
INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(13,'Ivonne','Ugalde Solano', '7845-5487');
INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(14,'Michael','Borges Uma�a', '8963-3698');
INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(15,'Valeria','Prado Parrales', '4215-5124');
INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(16,'Sebastian','Granados Kulkham', '7898-5556');
INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(17,'Sharline','Madrigal Solano', '7898-5556');
INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(18,'Ronald','Moreno Vargas', '7898-5556');
INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(19,'Pedro','Chavarria Cascante', '7898-5556');
INSERT INTO CLIENTE(idCliente, nombre, apellidos, telefono)
VALUES(20,'Jose','Alfaro Dalolio', '7898-5556');
/*se me olvido corregirle el numero de telefono.*/
update CLIENTE SET telefono='6259-9562' where idCliente=16;
update CLIENTE SET telefono='7410-8520' where idCliente=17;
update CLIENTE SET telefono='4105-8745' where idCliente=18;
update CLIENTE SET telefono='8965-5214' where idCliente=19;
update CLIENTE SET telefono='6478-5210' where idCliente=20;
SELECT * FROM CLIENTE;


INSERT INTO PEDIDO(idPedido, idCliente, nombre, direccion, precio, cantidad)
VALUES(1, 1, 'Gabriel', 'Calle Blancos' , 10500, 1);
INSERT INTO PEDIDO(idPedido, idCliente, nombre, direccion, precio, cantidad)
VALUES(2, 2, 'Maria', 'Acosta' , 20000, 3);
INSERT INTO PEDIDO(idPedido, idCliente, nombre, direccion, precio, cantidad)
VALUES(3, 15, 'Valeria', 'Escaz�' , 5000, 1);
INSERT INTO PEDIDO(idPedido, idCliente, nombre, direccion, precio, cantidad)
VALUES(4, 4, 'Josue', 'Barva' , 7500, 2);
INSERT INTO PEDIDO(idPedido, idCliente, nombre, direccion, precio, cantidad)
VALUES(5, 18, 'Ronald', 'Tres R�os' , 12500, 4);
INSERT INTO PEDIDO(idPedido, idCliente, nombre, direccion, precio, cantidad)
VALUES(6, 20, 'Jose', 'Sabanilla' , 15000, 2);
INSERT INTO PEDIDO(idPedido, idCliente, nombre, direccion, precio, cantidad)
VALUES(7, 14, 'Michael', 'Desamparados' , 16000, 1);
INSERT INTO PEDIDO(idPedido, idCliente, nombre, direccion, precio, cantidad)
VALUES(8, 12, 'Karen', 'Santo Domingo' , 4500, 1);
INSERT INTO PEDIDO(idPedido, idCliente, nombre, direccion, precio, cantidad)
VALUES(9, 10, 'Karla', 'Coronado' , 5000, 3);
INSERT INTO PEDIDO(idPedido, idCliente, nombre, direccion, precio, cantidad)
VALUES(10, 9, 'Celeste', 'Tierra Blanca' , 3500, 4);
INSERT INTO PEDIDO(idPedido, idCliente, nombre, direccion, precio, cantidad)
VALUES(11, 7, 'Keneth', 'Orotina' , 10000, 5);
INSERT INTO PEDIDO(idPedido, idCliente, nombre, direccion, precio, cantidad)
VALUES(12, 8, 'Andres', 'Santa Ana' , 7500, 1);


INSERT INTO DETALLE(idDetalle, direccion, idpedido)
VALUES(1, 'de la plaza de deportes 1 km al este',1);
INSERT INTO DETALLE(idDetalle, direccion, idpedido)
VALUES(2, 'San Ignacio de Acosta, frente al parque',2);
INSERT INTO DETALLE(idDetalle, direccion, idpedido)
VALUES(3, '3er piso Multiplaza de Escaz�',3);
INSERT INTO DETALLE(idDetalle, direccion, idpedido)
VALUES(4, 'San Pedro de Barva, frente a la plaza de deportes',4);
INSERT INTO DETALLE(idDetalle, direccion, idpedido)
VALUES(5, '25 mts este de la ferreter�a Novex',5);
INSERT INTO DETALLE(idDetalle, direccion, idpedido)
VALUES(6, 'costado norte del Megasuper',6);
INSERT INTO DETALLE(idDetalle, direccion, idpedido)
VALUES(7, 'frente a la Municipalidad',7);
INSERT INTO DETALLE(idDetalle, direccion, idpedido)
VALUES(8, 'al costado oeste de la Macdonalds',8);
INSERT INTO DETALLE(idDetalle, direccion, idpedido)
VALUES(9, 'al frente del Max� Pal�',9);
INSERT INTO DETALLE(idDetalle, direccion, idpedido)
VALUES(10, 'costado sur del parque',10);
INSERT INTO DETALLE(idDetalle, direccion, idpedido)
VALUES(11, '100 mts este de la estaci�n de bomberos',11);
INSERT INTO DETALLE(idDetalle, direccion, idpedido)
VALUES(12, '50 mts norte de la Cruz Roja',12);


/*9.	Por medio de funciones enviar una categoría por parámetro y mostrar el encargado de esa categoría*/

CREATE OR REPLACE FUNCTION FN_PRO12(CAT IN NUMBER)
RETURN SYS_REFCURSOR
AS
  DATOS SYS_REFCURSOR;
BEGIN
  OPEN DATOS FOR SELECT C.DESCRIPCION, P.DESCRIPCION
                 FROM CATEGORIA C, PRODUCTO P
                 WHERE C.IDCATEGORIA=P.IDCATEGORIA 
                 AND C.IDCATEGORIA=CAT;
  RETURN DATOS;
END;
CREATE OR REPLACE PROCEDURE SP_FN(CAT IN NUMBER)
AS
  CATEDATOS SYS_REFCURSOR;
  CADESC VARCHAR2(30);
  PRODESC VARCHAR2(60);
  DES VARCHAR2(60);
BEGIN
  SELECT DESCRIPCION
  INTO DES
  FROM CATEGORIA
  WHERE IDCATEGORIA=CAT;
  DBMS_OUTPUT.PUT_LINE('Categoria: '||DES);
  DBMS_OUTPUT.PUT_LINE('PRODUCTOS DE ESA CATEGORIA');
  CATEDATOS:=FN_PRO12(CAT);
  LOOP
    FETCH CATEDATOS INTO CADESC, PRODESC;
    EXIT WHEN CATEDATOS%NOTFOUND;
    DBMS_OUTPUT.PUT_LINE('-- '||PRODESC);
  END LOOP;
END;
EXEC SP_FN(1);

/*10.	Por medio de funciones mostrar cual es el salario del empleado que se envía por parámetro.*/
SELECT * FROM ENCARGADO;
--CREAR LA COLUMNA SALARIO EN LA TABLA ENCARGADO PARA QUE REALICEN ESTOS UPDATES...
SELECT 'UPDATE ENCARGADO SET SALARIO= WHERE IDENCARGADO=' ||IDENCARGADO FROM ENCARGADO;
UPDATE ENCARGADO SET SALARIO=5000 WHERE IDENCARGADO=1;
UPDATE ENCARGADO SET SALARIO=2000 WHERE IDENCARGADO=2;
UPDATE ENCARGADO SET SALARIO=1000 WHERE IDENCARGADO=3;
UPDATE ENCARGADO SET SALARIO=800 WHERE IDENCARGADO=4;
UPDATE ENCARGADO SET SALARIO=1500 WHERE IDENCARGADO=5;
UPDATE ENCARGADO SET SALARIO=3000 WHERE IDENCARGADO=6;
UPDATE ENCARGADO SET SALARIO=2550 WHERE IDENCARGADO=7;

CREATE OR REPLACE FUNCTION FN_PROYE2(IDEMP IN NUMBER)
RETURN SYS_REFCURSOR
AS
  DATOS SYS_REFCURSOR;
BEGIN
  OPEN DATOS FOR SELECT NOMBRE||' '||PRIMERAPELLIDO "NOMBRE", ROL, SALARIO
                 FROM ENCARGADO
                 WHERE IDENCARGADO=IDEMP;
  RETURN DATOS;
END; 

CREATE OR REPLACE PROCEDURE SP_FN2(IDEMP IN NUMBER)
AS
  DAT SYS_REFCURSOR;
  NOMBRE VARCHAR2(60);
  ROL VARCHAR2(45);
  SAL NUMBER;
BEGIN
  DAT:=FN_PROYE2(IDEMP);
  LOOP
    FETCH DAT INTO NOMBRE, ROL, SAL;
    EXIT WHEN DAT%NOTFOUND;
    DBMS_OUTPUT.PUT_LINE('NOMBRE DEL EMPLEADO: '||NOMBRE||' PUESTO: '||ROL||' SALARIO: '||SAL);
  END LOOP;
END;
EXEC SP_FN2(5);

/*11.	Por medio de funciones mostrar cual es el cliente que ha realizado más pedidos.*/
/*SELECT * FROM PEDIDO;
SELECT * FROM CLIENTE;
DESC PEDIDO
SELECT MAX(CANTIDAD) FROM PEDIDO;*/--PARTE DEL ANALISIS

CREATE OR REPLACE FUNCTION FN_PROYEC3
RETURN NUMBER
AS
  CANT NUMBER;
BEGIN
  SELECT MAX(CANTIDAD) 
  INTO CANT
  FROM PEDIDO;
  RETURN CANT;
END;
CREATE OR REPLACE PROCEDURE SP_FN3
AS
  MXI NUMBER;
  NOMBRE VARCHAR2(50);
BEGIN
  MXI:=FN_PROYEC3;
  DBMS_OUTPUT.PUT_LINE('Cantidad maxima de pedidos: '||MXI);
  SELECT C.NOMBRE||' '||C.APELLIDOS
  INTO NOMBRE
  FROM CLIENTE C, PEDIDO P
  WHERE C.IDCLIENTE=P.IDCLIENTE
  AND P.CANTIDAD=MXI;
  DBMS_OUTPUT.PUT_LINE('REALIZADA POR EL CLIENTE: '||NOMBRE);
END;
EXEC SP_FN3;

/*12.	Por medio de funciones mostrar la cantidad de un producto enviado por parámetro.*/
CREATE OR REPLACE FUNCTION FN_PROYE4(PROD IN VARCHAR2)
RETURN SYS_REFCURSOR
AS
  DAT SYS_REFCURSOR;
BEGIN
  OPEN DAT FOR SELECT DESCRIPCION, CANTIDAD, ACTIVO
               FROM PRODUCTO
               WHERE DESCRIPCION=PROD;
  RETURN DAT;
END;

CREATE OR REPLACE PROCEDURE SP_FN4(PROD IN VARCHAR2)
AS
  DAT2 SYS_REFCURSOR;
  NOM VARCHAR2(60);
  CANT NUMBER;
  AC VARCHAR2(2);
BEGIN 
  DAT2:=FN_PROYE4(PROD);
  LOOP
    FETCH DAT2 INTO NOM, CANT, AC;
    EXIT WHEN DAT2%NOTFOUND;
    DBMS_OUTPUT.PUT_LINE('--Producto: '||NOM||' CANTIDAD EN STOCK: '||CANT||' ACTIVO: '||AC);
  END LOOP;
END;
EXEC SP_FN4('Blusa Naranja');