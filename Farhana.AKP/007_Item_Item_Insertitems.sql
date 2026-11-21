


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



DECLARE @items [Itm].[ItemTableType] 

INSERT INTO @items

(    Name,
	 Code,
	 Description,
	 ItemType,
	 IsActive,
	 IsDeleted,
     CreatedAt,
     ModifiedAt

	 )

	 VALUES

	 ('iPhone 16','MOB002','Apple smartphone','Mobile',1,0,GETDATE(),GETDATE());

	 EXEC  [Itm].[Insertitems] @items=@items;


	