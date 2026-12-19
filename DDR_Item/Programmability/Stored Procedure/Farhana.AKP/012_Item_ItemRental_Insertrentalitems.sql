



CREATE PROCEDURE [Itm].[Insertitemrental]

@items [Itm].[ItemRentalTableType] READONLY

AS

BEGIN

   INSERT INTO [Itm].[ItemRental]

   (

             
    ItemId,        
    AmountPerHour,  
    AmountPerDay,  
    MinDays,       
    MaxDays  

	)

	SELECT

	         
    ItemId,        
    AmountPerHour,  
    AmountPerDay,  
    MinDays,       
    MaxDays  

	FROM @items;

END;



