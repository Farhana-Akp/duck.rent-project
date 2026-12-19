


CREATE PROCEDURE [Itm].[Insertitems]

 @items [Itm].[ItemTableType] READONLY


AS

BEGIN

 INSERT INTO [Itm].[Item]

  (

     Name,
	 Code,
	 Description,
	 ItemType,
	 IsActive,
	 IsDeleted,
     CreatedAt,
     ModifiedAt

   )

SELECT

	 Name,
	 Code,
	 Description,
	 ItemType,
	 IsActive,
	 IsDeleted,
     CreatedAt,
     ModifiedAt

FROM @items;

END;




	