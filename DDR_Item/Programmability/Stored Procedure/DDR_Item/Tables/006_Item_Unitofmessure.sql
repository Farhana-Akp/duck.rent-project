






CREATE TABLE [Itm].[Unitofmessure]

  (
    Id            BIGINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
	Name		  NVARCHAR(200) NOT NULL,
	Code		  NVARCHAR(50) NOT NULL,
	IsActive      BIT NOT NULL,
	IsDeleted     BIT NOT NULL,
	CreatedById   BIGINT NOT NULL,
	ModifiedById  BIGINT NOT NULL,
    CreatedOn     DATETIME2 NOT NULL,
    ModifiedOn    DATETIME2 NOT  NULL
  );
GO



