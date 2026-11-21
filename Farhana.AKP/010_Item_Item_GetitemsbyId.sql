





CREATE PROCEDURE [Itm].[GetitemsbyId]

	 @items [Itm].[ItemTableType] READONLY


 AS  

 BEGIN

   SELECT

	 T.Id,
	 T.Name,
	 T.Code,
	 T.Description,
	 T.ItemType,
	 T.IsActive,
	 T.IsDeleted,
     T.CreatedAt,
     T.ModifiedAt

	 FROM [Itm].[Item] T

	 INNER JOIN @items I ON

	 T.Id=I.Id;

END;

DECLARE @items [Itm].[ItemTableType]

 INSERT INTO @items(Id)

   VALUES

    (1);

EXEC [Itm].[GetitemsbyId] @items=@items;