
CREATE TABLE Itm.Item
(
	Id          INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
	Name		NVARCHAR(200) NOT NULL,
	Code		NVARCHAR(50) NOT NULL,
	Description NVARCHAR(MAX) NULL,
	IsActive    BIT NOT NULL,
	IsDeleted   BIT NOT NULL,
    CreatedAt   DATETIME2 NOT NULL,
    ModifiedAt  DATETIME2 NOT NULL
);
GO

CREATE UNIQUE INDEX UX_Item_Code ON Itm.Item(Code);
GO


drop table itm.item