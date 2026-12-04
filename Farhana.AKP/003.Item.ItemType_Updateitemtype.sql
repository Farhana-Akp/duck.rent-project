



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




