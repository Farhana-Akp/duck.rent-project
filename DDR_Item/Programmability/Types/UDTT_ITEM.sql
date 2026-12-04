



CREATE TYPE [Itm].[ItemTableType] AS TABLE

(
    [Id]            BIGINT         NULL,
	[Name]		    NVARCHAR(200)  NULL,
	[Code]		    NVARCHAR(50)   NULL,
	[Description]   NVARCHAR(MAX)  NULL,
	[ItemType]      NVARCHAR(MAX)  NULL,
	[IsActive]      BIT            NULL,
	[IsDeleted]     BIT            NULL,
    [CreatedAt]     DATETIME2      NULL,
    [ModifiedAt]    DATETIME2      NULL
);






