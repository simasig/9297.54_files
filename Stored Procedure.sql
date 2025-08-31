---Stored Procedures

select len('Text')


select len(lastname), LEN(FIRSTNAME)
from Employees

---CREATE NEW PROCEDURE
GO
CREATE PROCEDURE my_first_proc
AS
PRINT 'MY FIRST PROCEDURE'


--CALL PROCEDURE

EXECUTE my_first_proc

GO
EXEC my_first_proc

GO
my_first_proc


GO
ALTER PROCEDURE my_first_proc
AS
PRINT 'MY VERY FIRST PROCEDURE'


GO
EXEC my_first_proc


GO

DROP PROCEDURE my_first_proc

/*
CREATE|ALTER PROCEDURE procedurename
	@PARAMETERNAME1 DATATYPE,@PARAMETERNAME2 DATATYPE,...
AS
	DECLARE 
		SQL OR TSQL COMMANDS

*/

GO

CREATE PROCEDURE get_product_ifo
	@ID INT
AS
SELECT *
FROM products
WHERE PRODUCTID = @ID


GO
--Procedure or function 'get_product_ifo' expects parameter '@ID', which was not supplied.

EXEC get_product_ifo

GO
EXEC get_product_ifo 1



GO
EXEC get_product_ifo 12



GO
EXEC get_product_ifo @ID=12



SELECT * FROM new_pro


GO
exec get_product_ifo --@id=1



GO
exec get_product_ifo null
go

CREATE PROCEDURE up_product
@id INT
,@raise MONEY
AS
UPDATE new_pro
SET unitprice = unitprice*@raise
WHERE productid = @id

select *
from new_pro
WHERE productid = @id


go

EXEC up_product  35,1.3


EXEC up_product  2,1.5



SELECT *
FROM new_pro


EXEC up_product @raise =1.1 , @id = 1


DECLARE 
	@v_id INT = 1,@v_raise MONEY = 1.2

	EXEC up_product @id=@v_id,@raise=@v_raise





SELECT *
FROM new_pro



UPDATE new_pro
SET unitprice = UnitPrice
WHERE SupplierID = 16

GO
ALTER PROCEDURE up_product
@supplierid INT,
@raise MONEY
AS

UPDATE new_pro
SET unitprice = UnitPrice*@raise
WHERE SupplierID = @supplierid

PRINT 'OK'



GO

EXEC up_product 16,1.3


---Stored Procedures with output parameter
GO
ALTER PROCEDURE up_product
@supplierid INT,
@raise MONEY,
@Num_rows_up INT OUTPUT
AS

UPDATE new_pro
SET unitprice = UnitPrice*@raise
WHERE SupplierID = @supplierid

set @Num_rows_up = @@ROWCOUNT



---Call Procedure with output parameter


GO

EXEC up_product 16,1.3


GO

EXEC up_product 16,1.3,0


DECLARE 
	@v_num_rows INT

	EXEC up_product 16,1.3,@v_num_rows OUTPUT

	SELECT @v_num_rows



	go


SELECT LEN('Hello World')


GO

CREATE PROCEDURE get_emp_age
@p_id INT,
@p_name VARCHAR(40) OUTPUT,
@p_age INT OUTPUT
AS
select @p_name=lastname +' '+firstname, @p_age = DATEDIFF(YY,birthdate, GETDATE())
FROM Employees
WHERE employeeid =@p_id

GO

EXEC get_emp_age 1


GO
DECLARE
	@v_name VARCHAR(40),@v_age INT

	EXEC get_emp_age 1,@v_name OUTPUT,@v_age OUTPUT

	SELECT @v_name,@v_age




GO
DECLARE
	@V_ID int=7, @v_name VARCHAR(40),@v_age INT

	EXEC get_emp_age  @p_id=@v_id, @p_name=@v_name OUTPUT, @P_AGE=@v_age OUTPUT

	SELECT @V_ID,@v_name,@v_age