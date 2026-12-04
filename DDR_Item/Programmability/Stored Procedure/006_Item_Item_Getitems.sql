





CREATE PROCEDURE [Itm].[Getitems]

  AS  

  BEGIN

  SELECT


    Id,
	Name,
	Code,
	Description,
	ItemType,
	IsActive,
	IsDeleted,
    CreatedAt,
    ModifiedAt

FROM  [Itm].[item];

END;



EXEC  [Itm].[Getitems];


