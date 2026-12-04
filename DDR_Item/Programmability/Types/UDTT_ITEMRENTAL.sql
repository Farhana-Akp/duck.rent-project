


CREATE TYPE [Itm].[ItemRentalTableType] AS TABLE
(

    [Id]              bigint          NULL,
    [ItemId]          bigint             NULL,
    [AmountPerHour]   decimal(18,2)   NULL,
    [AmountPerDay]    decimal(18,2)   NULL,
    [MinDays]         int             NULL,
    [MaxDays]         int             NULL
);
GO