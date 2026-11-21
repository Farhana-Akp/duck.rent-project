




CREATE PROCEDURE [Itm].[Getitemrental]

AS

BEGIN

SELECT
    Id,         
    ItemId,        
    AmountPerHour,  
    AmountPerDay,  
    MinDays,       
    MaxDays  

	FROM [Itm].[ItemRental];
END;


EXEC  [Itm].[Getitemrental];