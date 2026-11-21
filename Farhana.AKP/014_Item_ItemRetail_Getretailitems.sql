





CREATE PROCEDURE [itm].[Getretailitems]

 @items [Itm].[ItemRetailTableType] READONLY

AS

BEGIN

	SELECT

	 Id ,
	 ItemId,
	 Amount

FROM [Itm].[ItemRetail];

END;

EXEC [itm].[Getretailitems];










