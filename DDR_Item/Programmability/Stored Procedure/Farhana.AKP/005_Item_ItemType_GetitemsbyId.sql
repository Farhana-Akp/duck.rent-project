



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



