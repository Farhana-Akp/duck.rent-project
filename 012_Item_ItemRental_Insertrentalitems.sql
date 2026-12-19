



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




DECLARE  @items [Itm].[ItemRentalTableType]

INSERT INTO @items

   (

             
    ItemId,        
    AmountPerHour,  
    AmountPerDay,  
    MinDays,       
    MaxDays  

	)

	VALUES

	(4,300,2400,20,25);
	

	EXEC [Itm].[Insertitemrental]@items=@items;


	