






CREATE PROCEDURE [Itm].[Getunitofmessure]

AS


BEGIN


 SELECT
    
	Id,
    Name,
	Code,
	IsActive,
	IsDeleted,
	CreatedById,
	ModifiedById,
    CreatedOn,
    ModifiedOn

  FROM [Itm].[Unitofmessure];


END;


EXEC  [Itm].[Getunitofmessure];



