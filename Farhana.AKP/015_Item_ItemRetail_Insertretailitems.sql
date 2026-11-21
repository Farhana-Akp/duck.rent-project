




CREATE PROCEDURE [Itm].[Insertretailitems]

 @items [Itm].[ItemRetailTableType] READONLY
 
 AS

 BEGIN
 
 INSERT INTO [Itm].[ItemRetail]

     (

       ItemId,
	   Amount

	 )

 SELECT
    
	 ItemId,
	 Amount

 FROM @items;

END;


DECLARE @items [Itm].[ItemRetailTableType]

  INSERT INTO @items 

     (

       ItemId,
	   Amount

	 )

	VALUES

	  (4,80000);

EXEC  [Itm].[Insertretailitems] @items=@items;


