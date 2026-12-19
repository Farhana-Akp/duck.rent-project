






CREATE PROCEDURE [Itm].[Insertunitofmessure]

 @units  [Itm].[UnitofmessureTableType]   READONLY

AS

BEGIN

 INSERT INTO [Itm].[Unitofmessure]

  (

   
	Name,
	Code,
	IsActive,
	IsDeleted,
	CreatedById,
	ModifiedById,
    CreatedOn,
    ModifiedOn

  ) 


  SELECT


	Name,
	Code,
	IsActive,
	IsDeleted,
	CreatedById,
	ModifiedById,
    CreatedOn,
    ModifiedOn

  FROM @units;

END;








  