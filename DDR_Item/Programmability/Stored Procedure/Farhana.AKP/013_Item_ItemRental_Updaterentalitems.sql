



CREATE PROCEDURE [Itm].[Updateitemrental]

	@items [Itm].[ItemRentalTableType] READONLY


	 AS

	 BEGIN

	 UPDATE T 

	 SET

	 T.ItemId=I.ItemId,        
     T.AmountPerHour=I.AmountPerHour,  
     T.AmountPerDay=I.AmountPerDay,  
     T.MinDays=I.MinDays,       
     T.MaxDays=I.MaxDays 
	 
	 FROM [Itm].[ItemRental] T

	 INNER JOIN @items I ON

	 T.Id=I.Id;

END;


