




CREATE PROCEDURE [Itm].[Deleteunitofmessure]

 @units [Itm].[UnitofmessureTableType]   READONLY

AS

BEGIN

  DELETE T

  FROM  [Itm].[Unitofmessure]  T

	INNER JOIN @units U ON T.Id=U.Id;

END;


DECLARE  @units [Itm].[UnitofmessureTableType] 
  
  INSERT INTO @units(Id)

     VALUES (2);

EXEC [Itm].[Deleteunitofmessure] @units=@units;


