




CREATE PROCEDURE [Itm[.[Allitemdeatilsgetbyid]

@ids [Itm].[GetAllDetailsTableTypeById] READONLY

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
    T.ModifiedAt,
	R.AmountPerHour,  
    R.AmountPerDay,  
    R.MinDays,       
    R.MaxDays,
	RT.Amount

	FROM [Itm].[Item] T 

	INNER JOIN [Itm].[ItemRental] R ON T.Id=R.ItemId

	INNER JOIN [Itm].[ItemRetail] RT ON T.Id=RT.ItemId
	
	INNER JOIN @ids I ON  T.Id=I.Id;

END;



DECLARE @ids [Itm].[GetAllDetailsTableTypeById] 

 INSERT INTO @ids (Id)

  VALUES

    (4);

EXEC [Itm[.[Allitemdeatilsgetbyid] @ids=@ids;