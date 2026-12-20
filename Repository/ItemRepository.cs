using Dapper;
using duck.rent_Services.Modal.Entity;
using duck.rent_Services.Modal.Request;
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

        public async Task<ItemTypeEntity?> GetItemTypeById(int id)
        {
            using var connection = _dbContext.CreateConnection();
            var tableMapper = TvpHelper.ToDataTable(new[]
            {
                new ItemTypeIdRequestEntity { Id = id }
            });

            var sqlParams = new DynamicParameters();
            sqlParams.Add("@items", tableMapper.AsTableValuedParameter(SqlNamedQueries.UDTT_ITEMTYPEID));

            return await connection.QueryFirstOrDefaultAsync<ItemTypeEntity>(
                SqlNamedQueries.STORED_PROC_USP_GETITEMTYPEBYID,
                sqlParams,
                commandType: CommandType.StoredProcedure);
        }

        public async Task<IEnumerable<ItemTypeEntity>> InsertItemType(IEnumerable<ItemTypeRequestEntity> items)
        {
            var itemList = items.ToList();
            using var connection = _dbContext.CreateConnection();

            var tableMapper = TvpHelper.ToDataTable(itemList);
            var sqlParams = new DynamicParameters();
            sqlParams.Add("@items", tableMapper.AsTableValuedParameter(SqlNamedQueries.UDTT_ITEMTYPE));

            await connection.ExecuteAsync(
                SqlNamedQueries.STORED_PROC_USP_INSERTITEMTYPE,
                sqlParams,
                commandType: CommandType.StoredProcedure);

            var insertedCodes = itemList
                .Where(x => !string.IsNullOrWhiteSpace(x.Code))
                .Select(x => x.Code!)
                .ToHashSet(StringComparer.OrdinalIgnoreCase);

            var allItemTypes = await connection.QueryAsync<ItemTypeEntity>(
                SqlNamedQueries.STORED_PROC_USP_GETITEMTYPE,
                commandType: CommandType.StoredProcedure);

            return allItemTypes.Where(x => insertedCodes.Contains(x.Code));
        }

        public async Task<bool> DeleteItemType(int id)
        {
            using var connection = _dbContext.CreateConnection();
            var tableMapper = TvpHelper.ToDataTable(new[]
            {
                new ItemTypeRequestEntity { Id = id }
            });

            var sqlParams = new DynamicParameters();
            sqlParams.Add("@ids", tableMapper.AsTableValuedParameter(SqlNamedQueries.UDTT_ITEMTYPE));

            var rowsAffected = await connection.ExecuteAsync(
                SqlNamedQueries.STORED_PROC_USP_DELETEITEMTYPE,
                sqlParams,
                commandType: CommandType.StoredProcedure);

            return rowsAffected > 0;
        }
    }
}
