using Microsoft.Data.SqlClient;
using System.Data;

namespace duck.rent_Services.Repository.DBContext
{
    public class AdoDbContext
    {
        private readonly string _connectionString;

        public AdoDbContext(IConfiguration configuration)
        {
            _connectionString = configuration.GetConnectionString("DefaultConnection")
                ?? throw new InvalidOperationException("Connection string 'DefaultConnection' is not configured.");
        }

        /// <summary>
        /// Creates and returns a new database connection.
        /// Caller is responsible for disposing the connection.
        /// </summary>
        public IDbConnection CreateConnection()
        {
            return new SqlConnection(_connectionString);
        }
    }
}
