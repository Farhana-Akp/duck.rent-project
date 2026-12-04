



CREATE PROCEDURE [Itm].[Getitemtypebyid]

   @items [Itm].[ItemTypeTableTypeId] READONLY

 AS 
 BEGIN

   SELECT

      T.Id,
	  T.Name,
	  T.Code,
	  T.Description,
	  T.IsActive,
	  T.CreatedAt,
	  T.ModifiedAt

  FROM Itm.ItemType T INNER JOIN @items I ON

	T.Id=I.Id;
END;



DECLARE @items [Itm].[ItemTypeTableTypeId]

 INSERT INTO @items (Id)

  VALUES

    (8),
    (9);
EXEC [Itm].[Getitemtypebyid] @items=@items