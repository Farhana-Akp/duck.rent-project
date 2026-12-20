using duck.rent_Services.Modal.Entity;
using duck.rent_Services.Modal.Request;

namespace duck.rent_Services.Repository.Interface
{
    public interface IItemRepository
    {
        Task<IEnumerable<ItemTypeEntity>> GetItemType();
        Task<ItemTypeEntity?> GetItemTypeById(int id);
        Task<IEnumerable<ItemTypeEntity>> InsertItemType(IEnumerable<ItemTypeRequestEntity> items);
        Task<bool> DeleteItemType(int id);
    }
}
