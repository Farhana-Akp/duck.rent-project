







 CREATE PROCEDURE [Itm].[Updateitems]
	
	@items  [Itm].[ItemTableType] READONLY

  AS

  BEGIN

	UPDATE T

	SET

	  T.Name=I.Name,
	  T.Code=I.Code,
	  T.Description=I.Description,
	  T.ItemType=I.ItemType,
	  T.IsActive=I.IsActive,
	  T.IsDeleted=I.IsDeleted,
      T.ModifiedAt=I.ModifiedAt

	  FROM [Itm].[Item] T

	  INNER JOIN @items I ON

	  T.Id=I.Id;

END;


DECLARE @items [Itm].[ItemTableType]

INSERT INTO @items

 (   
     Id,
     Name,
	 Code,
	 Description,
	 ItemType,
	 IsActive,
	 IsDeleted,
     ModifiedAt

  )


  VALUES

	 (2,'iPhone 17','MOB002','Apple smartphone','Mobile',1,0,GETDATE());


EXEC [Itm].[Updateitems]@items=@items;



	