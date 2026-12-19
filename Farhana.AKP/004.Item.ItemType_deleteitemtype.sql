



CREATE PROCEDURE [Itm].[Deleteitemtype]

   @ids [Itm].[ItemTypeTableType]  READONLY

 AS

 BEGIN


   DELETE T

   FROM [Itm].[ItemType] T
   
   INNER JOIN  @ids I ON

   T.Id=I.Id;

 END;


