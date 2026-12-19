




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


