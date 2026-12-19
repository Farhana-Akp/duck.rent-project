






CREATE PROCEDURE [Itm].[Updateunitofmessure]

@units [Itm].[UnitofmessureTableType]   READONLY

AS


BEGIN

   UPDATE T

   SET



    T.Name=U.Name,
	T.Code=U.Code,
	T.IsActive=U.IsActive,
	T.IsDeleted=U.IsDeleted,
	T.CreatedById=U.CreatedById,
	T.ModifiedById=U.ModifiedById,
    T.ModifiedOn=U.ModifiedOn

	FROM [Itm].[Unitofmessure]  T

	INNER JOIN @units U  ON 

	T.Id=U.Id;


	END;





