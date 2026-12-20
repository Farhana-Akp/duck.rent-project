using duck.rent_Services.Modal.Response;

namespace duck.rent_Services.Service.Interface
{
    public interface IItemService
    {
        Task<IEnumerable<ItemTypeResponseEntity>> GetItemType();
    }
}
