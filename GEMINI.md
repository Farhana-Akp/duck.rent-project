---
description: Workspace rules, architecture conventions, Dapper patterns, and database repository location for duck.rent-Services.
---

# duck.rent-Services Workspace Knowledge & Rules

`duck.rent-Services` is a .NET 8 ASP.NET Core Web API (`RootNamespace: duck.rent_Services`) using **Dapper** (`2.1.79`), **Microsoft.Data.SqlClient** (`7.0.2`), and **AutoMapper** (`13.0.1`) to execute SQL Server stored procedures and Table-Valued Parameters (TVPs).

## Database Repository Location

The SQL Server database scripts, schemas, tables, User-Defined Table Types (UDTTs), and stored procedures live outside this service repository at:

- **Absolute Path**: `C:\Shafeeque\Golden Duck\Projects\duck.rent\applications\duck.rent-db`
- **Workspace-Relative Path**: `..\..\duck.rent-db`

**Rule**: Before creating or modifying `Modal/` entities, `Repository/SqlNamedQueries.cs`, or repository methods, inspect the corresponding SQL files in `C:\Shafeeque\Golden Duck\Projects\duck.rent\applications\duck.rent-db` for authoritative column names, SQL data types, nullability, UDTT column order, and stored procedure names. See [docs/database.md](./docs/database.md) for the current schema inventory.

## Folder Structure & Layering

Keep folders **flat inside each layer** (do **not** create feature subfolders such as `Controllers/Item/` or `Modal/Request/Item/`):

```text
duck.rent-Services/
├── Controllers/               # API controllers (<Feature>Controller.cs)
├── Mapping/
│   └── MappingProfile.cs      # AutoMapper Profile (Entity <-> Request/Response DTOs)
├── Modal/
│   ├── Entity/                # Dapper/DB result entities (<Feature>Entity.cs)
│   ├── Request/               # Request entities (<Feature>RequestEntity.cs)
│   └── Response/              # Response entities (<Feature>ResponseEntity.cs; keep "Response" spelling)
├── Repository/
│   ├── DBContext/
│   │   ├── AdoDbContext.cs    # SqlConnection factory via ConnectionStrings:DefaultConnection
│   │   └── TvpHelper.cs       # TvpHelper.ToDataTable<T>(IEnumerable<T>) for SQL TVPs
│   ├── Interface/             # Repository interfaces (I<Feature>Repository.cs)
│   ├── SqlNamedQueries.cs     # Central stored procedure & UDTT name constants
│   └── <Feature>Repository.cs # Dapper implementations injecting AdoDbContext
└── Service/
    ├── Interface/             # Service interfaces (I<Feature>Service.cs)
    └── <Feature>Service.cs    # Business/orchestration layer injecting I<Feature>Repository & IMapper
```

## Architecture & Coding Conventions

1. **Controllers**:
   - Place in `Controllers/` under namespace `duck.rent_Services.Controllers`.
   - Inherit `ControllerBase` and decorate with `[ApiController]` and `[Route("api/v1/[controller]")]`.
   - Inject `I<Feature>Service` (never inject repositories or `AdoDbContext` directly).
   - Validate null/invalid inputs and return `BadRequest(...)` or `Ok(...)`.
2. **Services & AutoMapper**:
   - Interfaces go in `Service/Interface/` (`duck.rent_Services.Service.Interface`).
   - Implementations go in `Service/` (`duck.rent_Services.Service`) and inject `I<Feature>Repository` and `IMapper`.
   - Repositories return `Modal/Entity/` models; services map them to `Modal/Response/` DTOs using `Mapping/MappingProfile.cs`.
3. **Repositories & Dapper**:
   - Interfaces go in `Repository/Interface/` (`duck.rent_Services.Repository.Interface`).
   - Implementations go in `Repository/` (`duck.rent_Services.Repository`) and inject `AdoDbContext`.
   - Register all stored procedure and UDTT names as `internal static` properties in `Repository/SqlNamedQueries.cs` (`#region - Procedures` and `#region - Table value parameters`).
   - Execute stored procedures with `commandType: CommandType.StoredProcedure`.
   - Wrap connections from `_dbContext.CreateConnection()` in `using` so connections are always disposed.
   - Use `TvpHelper.ToDataTable(...)` with `DynamicParameters.Add("@Param", table.AsTableValuedParameter(...))` for list/batch TVP parameters; ensure entity property names and types match the target UDTT in `duck.rent-db`.
4. **Startup & Configuration**:
   - Register `AddAutoMapper(typeof(MappingProfile))`, `AdoDbContext`, `I<Feature>Service`/`<Feature>Service`, and `I<Feature>Repository`/`<Feature>Repository` with `AddScoped` in `Program.cs`.
   - Configure SQL Server connection in `appsettings.json` under `ConnectionStrings:DefaultConnection`.
   - Keep the `AllowAngularApp` CORS policy (`http://localhost:4200`, `http://localhost:4500`) registered in `Program.cs`.

## Knowledge Base Documentation

- [README.md](./README.md) — Quick start, tech stack, and setup
- [docs/architecture.md](./docs/architecture.md) — Request lifecycle, layer responsibilities, and conventions
- [docs/database.md](./docs/database.md) — `duck.rent-db` path, databases, schemas, tables, UDTTs, SPs, and C# type mapping
- [docs/dapper-guide.md](./docs/dapper-guide.md) — End-to-end guide for adding Dapper + TVP endpoints
