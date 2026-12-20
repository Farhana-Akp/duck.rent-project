---
name: add-dapper-endpoint
description: >-
  Scaffolds or extends an API endpoint in duck.rent-Services across Request/Response
  models, SqlNamedQueries, Dapper Repository (with TVPs via TvpHelper), Service,
  Controller, and DI registration using schemas and stored procedures from duck.rent-db.
  Use when adding a new API endpoint, entity, repository, or stored-procedure integration.
---

# Add Dapper Endpoint in duck.rent-Services

Follow this workflow whenever adding a new endpoint, entity, or stored-procedure integration to `duck.rent-Services`.

## Prerequisites & Reference Docs

- **Database Scripts Path**: `C:\Shafeeque\Golden Duck\Projects\duck.rent\applications\duck.rent-db`
- [Database Inventory & Type Mapping](../../../docs/database.md)
- [Dapper & TVP Patterns](../../../docs/dapper-guide.md)

## Steps

1. **Inspect Database Scripts First**
   - Search and read the relevant table, UDTT, and stored procedure `.sql` files in `C:\Shafeeque\Golden Duck\Projects\duck.rent\applications\duck.rent-db`.
   - Note exact schema, stored procedure name, parameter names, UDTT column order, and nullability.

2. **Create Entity, Request, and Response Models (Flat in `Modal/`)**
   - Add `<Feature>Entity.cs` in `Modal/Entity/` (`namespace duck.rent_Services.Modal.Entity`) matching the SQL result columns.
   - Add `<Feature>RequestEntity.cs` in `Modal/Request/` (`namespace duck.rent_Services.Modal.Request`).
   - Add `<Feature>ResponseEntity.cs` in `Modal/Response/` (`namespace duck.rent_Services.Modal.Response`).
   - Register the AutoMapper mapping(s) in [MappingProfile.cs](../../../Mapping/MappingProfile.cs).
   - Keep TVP request property names, declaration order, and underlying types aligned with the target SQL Server UDTT for `TvpHelper.ToDataTable<T>`.

3. **Register SQL Identifiers**
   - Add stored procedure and UDTT constants in [SqlNamedQueries.cs](../../../Repository/SqlNamedQueries.cs) under `#region - Procedures` and `#region - Table value parameters`.

4. **Implement Repository Layer**
   - Declare method signatures in `Repository/Interface/I<Feature>Repository.cs`.
   - Implement in `Repository/<Feature>Repository.cs` injecting `AdoDbContext`:
     - Wrap `using var connection = _dbContext.CreateConnection();`
     - Execute stored procedures with `CommandType.StoredProcedure`.
     - For TVPs, pass `TvpHelper.ToDataTable(items).AsTableValuedParameter(...)` via `DynamicParameters`.

5. **Implement Service Layer**
   - Declare method signatures in `Service/Interface/I<Feature>Service.cs` returning Response DTOs.
   - Implement in `Service/<Feature>Service.cs` injecting `I<Feature>Repository` and `IMapper`, mapping `Entity` results to `ResponseEntity` DTOs.

6. **Implement Controller**
   - Create or update `Controllers/<Feature>Controller.cs` inheriting `ControllerBase` with `[ApiController]` and `[Route("api/v1/[controller]")]`.
   - Validate inputs (return `BadRequest(...)` on null/invalid input, `Ok(...)` on success).

7. **Register DI (New Services/Repositories Only)**
   - Add `builder.Services.AddScoped<I<Feature>Service, <Feature>Service>();` and `builder.Services.AddScoped<I<Feature>Repository, <Feature>Repository>();` in [Program.cs](../../../Program.cs).

8. **Verify**
   - Run `dotnet build` in the project directory and confirm 0 errors and 0 warnings.
