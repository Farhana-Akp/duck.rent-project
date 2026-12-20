using duck.rent_Services.Modal.Entity;

namespace duck.rent_Services.Repository.Interface
{
    public interface IItemRepository
    {
        Task<IEnumerable<ItemTypeEntity>> GetItemType();
    }
}
