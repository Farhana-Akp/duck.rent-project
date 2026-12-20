using Dapper;
using duck.rent_Services.Modal.Entity;
using duck.rent_Services.Repository.DBContext;
using duck.rent_Services.Repository.Interface;
using System.Data;

namespace duck.rent_Services.Repository
{
    public class ItemRepository : IItemRepository
    {
        private readonly AdoDbContext _dbContext;

        public ItemRepository(AdoDbContext adoDbContext)
        {
            _dbContext = adoDbContext;
        }

        public async Task<IEnumerable<ItemTypeEntity>> GetItemType()
        {
            using var connection = _dbContext.CreateConnection();
            return await connection.QueryAsync<ItemTypeEntity>(
                SqlNamedQueries.STORED_PROC_USP_GETITEMTYPE,
                commandType: CommandType.StoredProcedure);
        }
    }
}
