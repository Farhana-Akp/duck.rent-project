# Database Reference (`duck.rent-db`)

## Database Repository Location

All SQL Server database scripts, schemas, tables, User-Defined Table Types (UDTTs), and stored procedures for **duck.rent** live in:

- **Absolute Path**: `C:\Shafeeque\Golden Duck\Projects\duck.rent\applications\duck.rent-db`
- **Relative from `duck.rent-Services`**: `..\..\duck.rent-db`

> [!IMPORTANT]
> Always inspect the SQL scripts in `C:\Shafeeque\Golden Duck\Projects\duck.rent\applications\duck.rent-db` before creating Request/Response models, UDTT mappings, or stored procedure calls in `duck.rent-Services`.

---

## Database Creation Scripts (`001_DDR_Database/`)

| Script | Purpose | Databases Defined |
| :--- | :--- | :--- |
| `001_db_Creation_Script.sql` | Microservice / domain-split databases | `DDR_Item`, `DDR_User`, `DDR_Rental`, `DDR_Order`, `DDR_Inventory` |
| `002_db_Creation_Script_Monolith.sql` | Consolidated monolith database | `DUCK_RENT` |

Configure the active database target in [appsettings.json](../appsettings.json) under `ConnectionStrings:DefaultConnection`.

---

## Current Module Inventory in `duck.rent-db`

### 1. Item Module (`DDR_Item/`, Schema: `Itm`)

Defined in `DDR_Item/Tables/001_Item_Schema.sql` (`CREATE SCHEMA Itm AUTHORIZATION DBO;`).

#### Tables

1. **`Itm.Item`** (`DDR_Item/Tables/002_Item_Item.sql`)
   | Column | SQL Type | Nullable | Constraints / Notes |
   | :--- | :--- | :--- | :--- |
   | `Id` | `BIGINT` | `NO` | `IDENTITY(1,1) PRIMARY KEY` |
   | `Name` | `NVARCHAR(200)` | `NO` | |
   | `Code` | `NVARCHAR(50)` | `NO` | Unique index `UX_Item_Code` |
   | `Description` | `NVARCHAR(MAX)` | `YES` | |
   | `ItemType` | `NVARCHAR(MAX)` | `NO` | |
   | `IsActive` | `BIT` | `NO` | |
   | `IsDeleted` | `BIT` | `NO` | |
   | `CreatedAt` | `DATETIME2` | `NO` | |
   | `ModifiedAt` | `DATETIME2` | `NO` | |

2. **`Itm.ItemType`** (`DDR_Item/Tables/003_Item_ItemType.sql`)
   | Column | SQL Type | Nullable | Constraints / Notes |
   | :--- | :--- | :--- | :--- |
   | `Id` | `INT` | `NO` | `IDENTITY(1,1) PRIMARY KEY` |
   | `Name` | `NVARCHAR(100)` | `NO` | Unique index `UX_ItemType_Name` |
   | `Code` | `NVARCHAR(50)` | `NO` | Unique index `UX_ItemType_Code` |
   | `Description` | `NVARCHAR(400)` | `YES` | |
   | `IsActive` | `BIT` | `NO` | |
   | `CreatedAt` | `DATETIME2` | `NO` | |
   | `ModifiedAt` | `DATETIME2` | `NO` | |

3. **`Itm.ItemRetail`** (`DDR_Item/Tables/004_Item_ItemRetail.sql`)
   | Column | SQL Type | Nullable | Constraints / Notes |
   | :--- | :--- | :--- | :--- |
   | `Id` | `BIGINT` | `NO` | `IDENTITY(1,1) PRIMARY KEY` |
   | `ItemId` | `BIGINT` | `NO` | References `Itm.Item.Id` |
   | `Amount` | `DECIMAL(18, 2)` | `YES` | |

4. **`Itm.ItemRental`** (`DDR_Item/Tables/005_Item_ItemRental.sql`)
   | Column | SQL Type | Nullable | Constraints / Notes |
   | :--- | :--- | :--- | :--- |
   | `Id` | `BIGINT` | `NO` | `IDENTITY(1,1) PRIMARY KEY` |
   | `ItemId` | `BIGINT` | `NO` | References `Itm.Item.Id` |
   | `AmountPerHour` | `DECIMAL(18, 2)` | `YES` | |
   | `AmountPerDay` | `DECIMAL(18, 2)` | `YES` | |
   | `MinDays` | `INT` | `YES` | |
   | `MaxDays` | `INT` | `YES` | |

#### User-Defined Table Types (UDTTs)

- **`[Itm].[ItemTypeTableType]`** (`DDR_Item/Programmability/Types/UDTT_ITEMTYPE.sql`)
  | Column | SQL Type | Nullable |
  | :--- | :--- | :--- |
  | `Name` | `nvarchar(100)` | `NO` |
  | `Code` | `nvarchar(50)` | `NO` |
  | `Description` | `nvarchar(400)` | `YES` |
  | `IsActive` | `bit` | `NO` |
  | `CreatedAt` | `datetime2(7)` | `NO` |
  | `ModifiedAt` | `datetime2(7)` | `NO` |

#### Stored Procedures

- **`000_[ITM].[USP_GetItemType].sql`** (`DDR_Item/Programmability/Stored Procedure/000_[ITM].[USP_GetItemType].sql`)
  - Currently contains `select * from itm.ItemType` (not yet wrapped in `CREATE PROCEDURE [Itm].[USP_GetItemType]`; check/update the SQL script before deploying/executing as a stored procedure).

---

### 2. User Module (`DDR_User/`, Schema: `Usr`)

Defined in `DDR_User/Tables/001_User_Schema.sql` (`CREATE SCHEMA Usr AUTHORIZATION DBO;`).

#### Tables

1. **`Usr.COMPANY`** (`DDR_User/Tables/002_User_Company_Table.sql`)
   | Column | SQL Type | Nullable | Constraints / Notes |
   | :--- | :--- | :--- | :--- |
   | `ID` | `INT` | `NO` | `IDENTITY(1,1) PRIMARY KEY` |
   | `NAME` | `NVARCHAR(255)` | `NO` | |
   | `REGISTRATION_NUMBER` | `NVARCHAR(100)` | `YES` | `UNIQUE` |
   | `INDUSTRY` | `NVARCHAR(100)` | `YES` | |
   | `WEBSITE` | `NVARCHAR(255)` | `YES` | |
   | `EMAIL` | `NVARCHAR(255)` | `NO` | |
   | `PHONE` | `NVARCHAR(50)` | `NO` | |
   | `ADDRESS` | `NVARCHAR(MAX)` | `NO` | |
   | `CITY` | `NVARCHAR(100)` | `YES` | |
   | `STATE` | `NVARCHAR(100)` | `YES` | |
   | `COUNTRY` | `NVARCHAR(100)` | `YES` | |
   | `POSTAL_CODE` | `NVARCHAR(20)` | `YES` | |
   | `CREATED_AT` | `DATETIME` | `YES` | `DEFAULT GETDATE()` |
   | `UPDATED_AT` | `DATETIME` | `YES` | `DEFAULT GETDATE()` |

2. **`Usr.BRANCH`** (`DDR_User/Tables/003_User_Branch_Table.sql`)
   | Column | SQL Type | Nullable | Constraints / Notes |
   | :--- | :--- | :--- | :--- |
   | `ID` | `INT` | `NO` | `IDENTITY(1,1) PRIMARY KEY` |
   | `COMPANY_ID` | `INT` | `NO` | `FOREIGN KEY REFERENCES USR.COMPANY(ID) ON DELETE CASCADE` |
   | `NAME` | `NVARCHAR(255)` | `NO` | |
   | `ADDRESS` | `NVARCHAR(MAX)` | `YES` | |
   | `CITY` | `NVARCHAR(100)` | `YES` | |
   | `STATE` | `NVARCHAR(100)` | `YES` | |
   | `COUNTRY` | `NVARCHAR(100)` | `YES` | |
   | `POSTAL_CODE` | `NVARCHAR(20)` | `YES` | |
   | `PHONE` | `NVARCHAR(50)` | `YES` | |
   | `EMAIL` | `NVARCHAR(255)` | `YES` | |
   | `IS_ACTIVE` | `BIT` | `YES` | |
   | `IS_DELETE` | `BIT` | `YES` | |
   | `CREATED_AT` | `DATETIME` | `YES` | `DEFAULT GETDATE()` |
   | `UPDATED_AT` | `DATETIME` | `YES` | `DEFAULT GETDATE()` |

---

### 3. Pending Modules in `duck.rent-db`

The following module folders currently exist as placeholders in `C:\Shafeeque\Golden Duck\Projects\duck.rent\applications\duck.rent-db` with no SQL scripts yet:
- `DDR_Inventory/`
- `DDR_Order/`
- `DDR_Rental/`

---

## Live Hosted Database (`mshafeek437_DUCK_RENT` on `sql.bsite.net\MSSQL2016`)

During local development, `ConnectionStrings:DefaultConnection` is configured via `dotnet user-secrets` (not committed to `appsettings.json`).

- **Server**: `sql.bsite.net\MSSQL2016` (`Encrypt=True;TrustServerCertificate=True;`)
- **Database**: `mshafeek437_DUCK_RENT`
- **Schemas**: `Itm`, `Usr`
- **Tables**: `Itm.Item`, `Itm.ItemRental`, `Itm.ItemRetail`, `Itm.ItemType`, `Itm.Unitofmessure`
- **User-Defined Table Types**:
  - `Itm.GetAllDetailsTableTypeById`, `Itm.ItemRentalTableType`, `Itm.ItemRetailTableType`, `Itm.ItemTableType`, `Itm.ItemTypeTableType`, `Itm.ItemTypeTableTypeId`, `Itm.UnitofmessureTableType`
- **Stored Procedures (`Itm` schema)**:
  - `Itm.Getitemtype`, `Itm.Getitemtypebyid`, `Itm.Insertitemtype`, `Itm.Updateitemtype`, `Itm.Deleteitemtype`
  - `Itm.Getitems`, `Itm.GetitemsbyId`, `Itm.Insertitems`, `Itm.Updateitems`, `Itm.Deleteitems`
  - `Itm.Getitemrental`, `Itm.Insertitemrental`, `Itm.Updateitemrental`
  - `Itm.Getretailitems`, `Itm.Insertretailitems`, `Itm.Updateretailitems`
  - `Itm.Getunitofmessure`, `Itm.Getbyidunitofmessure`, `Itm.Insertunitofmessure`, `Itm.Updateunitofmessure`, `Itm.Deleteunitofmessure`
  - `Itm.Getallitemdetails` (and `dbo.[Itm[.[Allitemdeatilsgetbyid]`)

> [!NOTE]
> The live `Itm.Getitemtype` procedure returns `Id, Name, Code, Description, IsActive, CreatedAt, ModifiedAt` from `Itm.ItemType` (corresponding to `000_[ITM].[USP_GetItemType].sql` in `duck.rent-db`).

---

## SQL Server ↔ C# Type Mapping (for Dapper & `TvpHelper`)

| SQL Server Type | C# Type (`NOT NULL`) | C# Type (`NULL`) | Notes |
| :--- | :--- | :--- | :--- |
| `BIGINT` | `long` | `long?` | |
| `INT` | `int` | `int?` | |
| `BIT` | `bool` | `bool?` | |
| `NVARCHAR(...)` | `string` | `string?` | Set default `string.Empty` or `required` with `<Nullable>enable</Nullable>` |
| `DECIMAL(18, 2)` | `decimal` | `decimal?` | |
| `DATETIME` / `DATETIME2` | `DateTime` | `DateTime?` | |

> [!TIP]
> `TvpHelper.ToDataTable<T>` builds `DataTable` columns in the exact declaration order of public instance properties on `T` and unwraps `Nullable<T>`. When creating Request entities for a SQL Server UDTT, keep property names, order, and underlying types identical to the `CREATE TYPE ... AS TABLE` definition in `duck.rent-db`.
