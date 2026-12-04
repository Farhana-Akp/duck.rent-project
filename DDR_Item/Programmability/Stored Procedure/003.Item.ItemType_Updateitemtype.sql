



CREATE PROCEDURE [Itm].[Updateitemtype]

   @items [Itm].[ItemTypeTableType] READONLY

AS
BEGIN

  UPDATE T

   SET

     T.Name=I.Name,
     T.Code=I.Code,
     T.Description=I.Description,
     T.IsActive=I.IsActive,
     T.CreatedAt=I.CreatedAt,
     T.ModifiedAt=I.ModifiedAt

FROM [Itm].[ItemType] T

	INNER JOIN @items I ON

	  T.Id=I.Id;

END;




DECLARE @items  [Itm].[ItemTypeTableType];

  INSERT INTO @items
     (
   
        Id,
        Name,
        Code,
        Description,
        IsActive,
		CreatedAt,
        ModifiedAt
     )
  VALUES

   (8,'LAPTOP','LAP','LENOVO',1,GETDATE(),GETDATE()),
   (9,'COMPUTER','COM','APPLE',1,GETDATE(),GETDATE());


   EXEC  [Itm].[Updateitemtype] @items=@items;