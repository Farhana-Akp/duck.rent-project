




CREATE TYPE [Itm].[UnitofmessureTableType]  AS TABLE

(

    [Id]            BIGINT          NULL,
	[Name]		    NVARCHAR(200)   NULL,
	[Code]		    NVARCHAR(50)    NULL,
	[IsActive]      BIT             NULL,
	[IsDeleted]     BIT             NULL,
	[CreatedById]   BIGINT          NULL,
	[ModifiedById]  BIGINT          NULL,
    [CreatedOn]     DATETIME2       NULL,
    [ModifiedOn]    DATETIME2       NULL

  );



 