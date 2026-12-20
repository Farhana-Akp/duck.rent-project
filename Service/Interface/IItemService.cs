using duck.rent_Services.Modal.Request;
using duck.rent_Services.Modal.Response;

namespace duck.rent_Services.Service.Interface
{
    public interface IItemService
    {
        Task<IEnumerable<ItemTypeResponseEntity>> GetItemType();
        Task<ItemTypeResponseEntity?> GetItemTypeById(int id);
        Task<IEnumerable<ItemTypeResponseEntity>> InsertItemType(List<ItemTypeInsertRequestEntity> items);
        Task<bool> DeleteItemType(int id);
    }
}
