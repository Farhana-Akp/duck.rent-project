


CREATE TYPE [Itm].[ItemTypeTableType] AS TABLE
(
    [Id]           int            NULL,
    [Name]         nvarchar(100)  NULL,
    [Code]         nvarchar(50)   NULL,
    [Description]  nvarchar(400)  NULL,
    [IsActive]     bit            NULL,
    [CreatedAt]    datetime2(7)   NULL,
    [ModifiedAt]   datetime2(7)   NULL
);
GO



