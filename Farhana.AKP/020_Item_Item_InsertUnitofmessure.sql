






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




DECLARE @units  [Itm].[UnitofmessureTableType] 

INSERT INTO @units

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


  VALUES


  ('iPhone 18','MOB003',1,1,2,2,GETDATE(),GETDATE());

  EXEC  [Itm].[Insertunitofmessure] @units=@units;




  