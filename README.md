# duck.rent-Services

ASP.NET Core (.NET 8) Web API service for the **duck.rent** platform, built with a layered Controller → Service → Repository architecture using **Dapper** and SQL Server stored procedures / Table-Valued Parameters (TVPs).

## Tech Stack

- **Runtime**: .NET 8 (`net8.0`, `Nullable` & `ImplicitUsings` enabled)
- **Data Access**: `Dapper` (`2.1.79`) + `Microsoft.Data.SqlClient` (`7.0.2`)
- **Object Mapping**: `AutoMapper` (`13.0.1`)
- **API Docs**: `Swashbuckle.AspNetCore` (`6.6.2`)

## Database Repository Path

The SQL Server database scripts (databases, schemas, tables, UDTTs, and stored procedures) are maintained separately at:

- **Absolute Path**: `C:\Shafeeque\Golden Duck\Projects\duck.rent\applications\duck.rent-db`
- **Relative Path**: `..\..\duck.rent-db`

See [docs/database.md](./docs/database.md) for the full schema inventory and C# type mappings.

## Project Structure

```text
duck.rent-Services/
├── GEMINI.md                     # Antigravity workspace rules
├── README.md                     # Project overview & setup
├── Program.cs                    # DI registrations, CORS, Swagger, middleware pipeline
├── appsettings.json              # Logging & ConnectionStrings:DefaultConnection
├── Controllers/                  # REST API controllers (api/v1/[controller])
├── Mapping/
│   └── MappingProfile.cs         # AutoMapper Profile mappings
├── Modal/
│   ├── Entity/                   # Database / Dapper result entities
│   ├── Request/                  # Request DTOs / entities
│   └── Response/                 # Response DTOs / entities
├── Repository/
│   ├── DBContext/
│   │   ├── AdoDbContext.cs       # SqlConnection factory
│   │   └── TvpHelper.cs          # IEnumerable<T> -> DataTable helper for TVPs
│   ├── Interface/                # I*Repository interfaces
│   ├── SqlNamedQueries.cs        # Stored procedure & UDTT constants
│   └── *Repository.cs            # Dapper repository implementations
├── Service/
│   ├── Interface/                # I*Service interfaces
│   └── *Service.cs               # Service implementations
├── docs/                         # Project knowledge base
│   ├── architecture.md
│   ├── database.md
│   └── dapper-guide.md
└── .agents/
    └── skills/
        └── add-dapper-endpoint/  # Antigravity scaffolding skill
```

## Getting Started

1. **Configure Database Connection** in [appsettings.json](./appsettings.json):
   ```json
   "ConnectionStrings": {
     "DefaultConnection": "Server=<YOUR_SERVER>;Database=<YOUR_DATABASE>;Integrated Security=True;TrustServerCertificate=True;"
   }
   ```
2. **Restore & Build**:
   ```powershell
   dotnet restore
   dotnet build
   ```
3. **Run Locally**:
   ```powershell
   dotnet run
   ```
   In `Development`, Swagger UI is served at:
   - `https://localhost:7063/swagger`
   - `http://localhost:5071/swagger`

## Documentation

- [Architecture Overview](./docs/architecture.md)
- [Database Reference (`duck.rent-db`)](./docs/database.md)
- [Dapper & Endpoint Development Guide](./docs/dapper-guide.md)
