




CREATE PROCEDURE [Itm].[Insertitemtype]

   @items [Itm].[ItemTypeTableType] READONLY

 AS
 BEGIN 
	   
   INSERT INTO [Itm].[ItemType]

   (
     Name,
	 Code,
	 Description,
	 IsActive,
	 CreatedAt,
	 ModifiedAt
	)
    
   SELECT

	 Name,
	 Code,
	 Description,
	 IsActive,
	 CreatedAt,
	 ModifiedAt

   FROM @items;

END;



 


