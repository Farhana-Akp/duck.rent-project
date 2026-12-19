





CREATE PROCEDURE [Itm].[Deleteitems]

   @items  [Itm].[ItemTableType] READONLY

   AS

   BEGIN

     DELETE T 

     FROM [Itm].[Item]  T 

     INNER JOIN @items I ON

     T.Id=I.Id;

 END;



 