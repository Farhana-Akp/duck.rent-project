




CREATE PROCEDURE [Itm].[Deleteunitofmessure]

 @units [Itm].[UnitofmessureTableType]   READONLY

AS

BEGIN

  DELETE T

  FROM  [Itm].[Unitofmessure]  T

	INNER JOIN @units U ON T.Id=U.Id;

END;



