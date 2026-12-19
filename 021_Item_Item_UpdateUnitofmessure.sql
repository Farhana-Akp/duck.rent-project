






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



DECLARE   @units [Itm].[UnitofmessureTableType] 

 INSERT INTO @units

  (
	Id,
	Name,
	Code,
	IsActive,
	IsDeleted,
	CreatedById,
	ModifiedById,
    ModifiedOn


  )



   VALUES

	 (1,'iPhone 16','MOB002',1,0,2,1,GETDATE());

EXEC [Itm].[Updateunitofmessure] @units=@units;


