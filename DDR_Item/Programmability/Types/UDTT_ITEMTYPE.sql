
CREATE TYPE [Itm].[ItemTypeTableType] AS TABLE
(
    [Name]         nvarchar(100)  NOT NULL,
    [Code]         nvarchar(50)   NOT NULL,
    [Description]  nvarchar(400)  NULL,
    [IsActive]     bit            NOT NULL,
    [CreatedAt]    datetime2(7)   NOT NULL,
    [ModifiedAt]   datetime2(7)   NOT NULL
);
GO