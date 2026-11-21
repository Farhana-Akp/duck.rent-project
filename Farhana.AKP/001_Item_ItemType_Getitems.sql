
--==========================================
-- CONTENT    : A Stored Procedure is a precompiled collection of SQL statements that is stored in a  database and can be executed whenever needed.
-- CREATED BY : Farhana AKP
-- DATE	      :31-10-2026
-------------------------------------



 CREATE PROCEDURE [Itm].[Getitemtype]

		AS
		BEGIN

			SELECT
			
			Id,
			Name,
			Code,
			Description,
			IsActive,
			CreatedAt,
			ModifiedAt

			FROM Itm.ItemType;
 END;


 EXEC   [Itm].[Getitemtype];



 
