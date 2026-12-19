





CREATE PROCEDURE [Itm].[Updateretailitems]

  @items  [Itm].[ItemRetailTableType] READONLY

AS

BEGIN

  UPDATE T

  SET

    T.ItemId=I.ItemId,
	T.Amount=I.Amount

	FROM [Itm].[ItemRetail] T

	INNER JOIN @items I ON

	T.Id=I.Id;

END;



DECLARE @items [Itm].[ItemRetailTableType] 

  INSERT INTO @items

   (
     Id,
     ItemId,
	 Amount

   )

  VALUES

	(1,3,60000);

EXEC [Itm].[Updateretailitems] @items=@items;

