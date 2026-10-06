

CREATE TABLE Itm.ItemType
(
    Id           INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Name         NVARCHAR(100) NOT NULL,
    Code         NVARCHAR(50) NOT NULL,
    Description  NVARCHAR(400) NULL,
    IsActive     BIT NOT NULL,
    CreatedAt    DATETIME2 NOT NULL,
    ModifiedAt   DATETIME2 NOT NULL
);
GO

CREATE UNIQUE INDEX UX_ItemType_Name ON Itm.ItemType(Name);
CREATE UNIQUE INDEX UX_ItemType_Code ON Itm.ItemType(Code);
GO



