# Architecture Overview

`duck.rent-Services` follows a clean **Controller → Service → Repository → SQL Server (Dapper)** layered architecture aligned with the `duck-gptService` service template.

## Request Lifecycle

```mermaid
sequenceDiagram
    participant Client as Angular / API Client
    participant Ctrl as Controller (api/v1/[controller])
    participant Svc as Service (I*Service)
    participant Repo as Repository (I*Repository)
    participant Ctx as AdoDbContext & TvpHelper
    participant DB as SQL Server (duck.rent-db)

    Client->>Ctrl: HTTP Request (JSON)
    Ctrl->>Svc: Call Service Method(RequestEntity)
    Svc->>Repo: Call Repository Method(RequestEntity)
    Repo->>Ctx: CreateConnection() / ToDataTable()
    Repo->>DB: Dapper QueryAsync / ExecuteAsync (StoredProcedure)
    DB-->>Repo: Result Set / Rows Affected
    Repo-->>Svc: Entity
    Svc->>Svc: AutoMapper (Entity -> ResponseEntity)
    Svc-->>Ctrl: ResponseEntity / bool
    Ctrl-->>Client: 200 OK / 400 BadRequest
```

## Layer Responsibilities

| Layer | Folder & Namespace | Responsibility |
| :--- | :--- | :--- |
| **API / Controllers** | `Controllers/` (`duck.rent_Services.Controllers`) | HTTP routing (`api/v1/[controller]`), request null/input validation, HTTP status codes (`Ok`, `BadRequest`). Inherits `ControllerBase` with `[ApiController]`. |
| **Models (Entities & DTOs)** | `Modal/Entity/`, `Modal/Request/`, `Modal/Response/` (`duck.rent_Services.Modal.*`) | Database result entities (`*Entity`) and API request/response DTOs mapped to SQL Server stored procedures, TVPs, and API responses. |
| **Object Mapping** | `Mapping/MappingProfile.cs` (`duck.rent_Services.Mapping`) | AutoMapper `Profile` defining mappings between `Modal/Entity/` and `Modal/Request/` / `Modal/Response/` models. |
| **Service Layer** | `Service/Interface/` & `Service/` (`duck.rent_Services.Service*`) | Business orchestration and AutoMapper DTO projection (`IMapper`) between controllers and repositories. Controllers depend only on `I<Feature>Service`. |
| **Repository Layer** | `Repository/Interface/` & `Repository/` (`duck.rent_Services.Repository*`) | Dapper data-access methods executing stored procedures defined in `SqlNamedQueries`. |
| **DB Context & Helpers** | `Repository/DBContext/` (`duck.rent_Services.Repository.DBContext`) | `AdoDbContext` creates `SqlConnection` instances from `DefaultConnection`; `TvpHelper.ToDataTable<T>` converts `IEnumerable<T>` into a `DataTable` for SQL Server Table-Valued Parameters. |

## Startup, DI, and CORS (`Program.cs`)

- **Scoped & Mapper DI Registrations**:
  - `builder.Services.AddAutoMapper(typeof(MappingProfile));`
  - `AdoDbContext` (`AddScoped<AdoDbContext>()`)
  - `I<Feature>Service` → `<Feature>Service` (`AddScoped`)
  - `I<Feature>Repository` → `<Feature>Repository` (`AddScoped`)
- **CORS Policy (`AllowAngularApp`)**:
  - Allows `http://localhost:4200` and `http://localhost:4500` with `.AllowAnyHeader()` and `.AllowAnyMethod()`.
  - Applied via `app.UseCors("AllowAngularApp");` before Swagger / Authorization / Controller mapping.
- **OpenAPI / Swagger**:
  - Enabled in `Development` via `app.UseSwagger()` and `app.UseSwaggerUI()`.

## Conventions & Guardrails

- **Flat Feature Placement**: Keep controllers, models, services, and repositories directly under their layer directories (e.g., `Controllers/ItemController.cs`, not `Controllers/Item/ItemController.cs`).
- **Spelling**: Keep `Modal/Response/` (not `Responce`).
- **Interfaces vs. Implementations**: Place `I<Feature>Service` in `Service/Interface/` (`duck.rent_Services.Service.Interface`) and `I<Feature>Repository` in `Repository/Interface/` (`duck.rent_Services.Repository.Interface`) as `public interface`.
- **Centralized SQL Identifiers**: Never hardcode stored procedure or UDTT strings inside repository methods—add them to `Repository/SqlNamedQueries.cs`.
- **Connection Disposal**: Always wrap `using var connection = _dbContext.CreateConnection();` in repository methods so pooled SQL connections are cleanly released.
