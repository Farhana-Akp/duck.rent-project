




CREATE PROCEDURE [Itm].[Getbyidunitofmessure]

 @units [Itm].[UnitofmessureTableType]   READONLY



AS


BEGIN

  SELECT 

  


     T.Id,
	 T.Name,
	 T.Code,
	 T.IsActive,
	 T.IsDeleted,
	 T.CreatedById,
	 T.ModifiedById,
	 T.CreatedOn,
     T.ModifiedOn

	

	FROM [Itm].[Unitofmessure]  T

	INNER JOIN @units U ON T.Id=U.Id;

END;




