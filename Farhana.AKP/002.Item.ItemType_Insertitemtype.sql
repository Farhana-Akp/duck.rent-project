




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



 DECLARE  @items [Itm].[ItemTypeTableType];

     INSERT INTO @items
	  
	  (
	    Name,
	    Code,
	    Description,
	    IsActive,
	    CreatedAt,
	    ModifiedAt
	)
	    
    VALUES

	 ('MOBILE','MOB','SAMSUNG',1,GETDATE(),GETDATE()),
	 ('WATCH','WAT','SAMSUNG',1,GETDATE(),GETDATE());

 EXEC [Itm].[Insertitemtype] @items=@items;



