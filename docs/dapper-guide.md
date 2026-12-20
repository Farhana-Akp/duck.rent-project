# Dapper & Endpoint Development Guide

Use this guide when adding a new API feature, stored-procedure query, or TVP-backed command in `duck.rent-Services`.

## Step 1: Check `duck.rent-db` First

Inspect `C:\Shafeeque\Golden Duck\Projects\duck.rent\applications\duck.rent-db` (see [database.md](./database.md)) to verify:
- Target schema & table columns
- Stored procedure name & parameters
- UDTT name, column order, and nullability (if passing a Table-Valued Parameter)

## Step 2: Create Entity, Request, and Response Models

Place database result entities in `Modal/Entity/` and API DTOs directly in `Modal/Request/` and `Modal/Response/`, then register mappings in [MappingProfile.cs](../Mapping/MappingProfile.cs):

```csharp
// Modal/Request/ItemTypeRequestEntity.cs
namespace duck.rent_Services.Modal.Request
{
    public class ItemTypeRequestEntity
    {
        public string Name { get; set; } = string.Empty;
        public string Code { get; set; } = string.Empty;
        public string? Description { get; set; }
        public bool IsActive { get; set; }
        public DateTime CreatedAt { get; set; }
        public DateTime ModifiedAt { get; set; }
    }
}
```

> [!WARNING]
> For TVP models passed to `TvpHelper.ToDataTable<T>`, property **order** and **types** must match the SQL Server `CREATE TYPE ... AS TABLE` definition column-for-column, because SQL Server binds TVP `DataTable` columns positionally.

## Step 3: Register Stored Procedure & UDTT Names

Add constants in [SqlNamedQueries.cs](../Repository/SqlNamedQueries.cs):

```csharp
// Repository/SqlNamedQueries.cs
namespace duck.rent_Services.Repository
{
    internal static class SqlNamedQueries
    {
        #region - Procedures
        public static string STORED_PROC_USP_GETITEMTYPE => "[Itm].[Getitemtype]";
        #endregion - Procedures

        #region - Table value parameters
        public static string UDTT_ITEMTYPE => "[Itm].[ItemTypeTableType]";
        #endregion - Table value parameters
    }
}
```

## Step 4: Implement Repository Methods

Add the contract in `Repository/Interface/I<Feature>Repository.cs` and implement it in `Repository/<Feature>Repository.cs` using `AdoDbContext`, `Dapper`, and `TvpHelper`:

### A. Read Query (No TVP)

```csharp
public async Task<IEnumerable<ItemTypeEntity>> GetItemType()
{
    using var connection = _dbContext.CreateConnection();
    return await connection.QueryAsync<ItemTypeEntity>(
        SqlNamedQueries.STORED_PROC_USP_GETITEMTYPE,
        commandType: CommandType.StoredProcedure);
}
```

### B. Read Query with Scalar Parameters

```csharp
public async Task<ItemTypeResponseEntity?> GetItemTypeById(int id)
{
    using var connection = _dbContext.CreateConnection();
    var sqlParams = new { Id = id };

    return await connection.QueryFirstOrDefaultAsync<ItemTypeResponseEntity>(
        SqlNamedQueries.STORED_PROC_USP_GETITEMTYPEBYID,
        sqlParams,
        commandType: CommandType.StoredProcedure);
}
```

### C. Write / Batch Command with TVP

```csharp
public async Task<IEnumerable<ItemTypeResponseEntity>> InsertItemTypes(List<ItemTypeRequestEntity> items)
{
    using var connection = _dbContext.CreateConnection();
    var tableMapper = TvpHelper.ToDataTable(items);
    var sqlParams = new DynamicParameters();
    sqlParams.Add("@ItemType", tableMapper.AsTableValuedParameter(SqlNamedQueries.UDTT_ITEMTYPE));

    return await connection.QueryAsync<ItemTypeResponseEntity>(
        SqlNamedQueries.STORED_PROC_USP_INSERTITEMTYPE,
        sqlParams,
        commandType: CommandType.StoredProcedure);
}
```

For `UPDATE` / `DELETE` stored procedures that return rows affected instead of a result set, use `await connection.ExecuteAsync(...) > 0`.

### D. Multi-Step SQL Transaction

```csharp
using var connection = _dbContext.CreateConnection();
connection.Open();
using var transaction = connection.BeginTransaction();

try
{
    // Pass transaction: transaction to each Dapper QueryAsync / ExecuteAsync call
    transaction.Commit();
}
catch
{
    transaction.Rollback();
    throw;
}
```

## Step 5: Wire Service, Controller, and DI

1. **AutoMapper Profile** (`Mapping/MappingProfile.cs`): Add `CreateMap<FeatureEntity, FeatureResponseEntity>();` (and request mappings if needed).
2. **Service Interface** (`Service/Interface/I<Feature>Service.cs`) and **Service** (`Service/<Feature>Service.cs`, injecting `I<Feature>Repository` and `IMapper`).
2. **Controller** (`Controllers/<Feature>Controller.cs`):
   ```csharp
   [ApiController]
   [Route("api/v1/[controller]")]
   public class ItemController : ControllerBase
   ```
3. **Register in [Program.cs](../Program.cs)** (if introducing a new service/repository pair):
   ```csharp
   builder.Services.AddScoped<IFeatureService, FeatureService>();
   builder.Services.AddScoped<IFeatureRepository, FeatureRepository>();
   ```
4. **Verify Build**:
   ```powershell
   dotnet build
   ```
