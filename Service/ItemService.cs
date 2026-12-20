using AutoMapper;
using duck.rent_Services.Modal.Request;
using duck.rent_Services.Modal.Response;
using duck.rent_Services.Repository.Interface;
using duck.rent_Services.Service.Interface;

namespace duck.rent_Services.Service
{
    public class ItemService : IItemService
    {
        private readonly IItemRepository _itemRepository;
        private readonly IMapper _mapper;

        public ItemService(IItemRepository itemRepository, IMapper mapper)
        {
            _itemRepository = itemRepository;
            _mapper = mapper;
        }

        public async Task<IEnumerable<ItemTypeResponseEntity>> GetItemType()
        {
            var itemTypes = await _itemRepository.GetItemType();
            return _mapper.Map<IEnumerable<ItemTypeResponseEntity>>(itemTypes);
        }

        public async Task<ItemTypeResponseEntity?> GetItemTypeById(int id)
        {
            var itemType = await _itemRepository.GetItemTypeById(id);
            return itemType is null ? null : _mapper.Map<ItemTypeResponseEntity>(itemType);
        }

        public async Task<IEnumerable<ItemTypeResponseEntity>> InsertItemType(List<ItemTypeInsertRequestEntity> items)
        {
            var now = DateTime.UtcNow;
            var tvpItems = _mapper.Map<List<ItemTypeRequestEntity>>(items);
            foreach (var item in tvpItems)
            {
                item.CreatedAt = now;
                item.ModifiedAt = now;
            }

            var inserted = await _itemRepository.InsertItemType(tvpItems);
            return _mapper.Map<IEnumerable<ItemTypeResponseEntity>>(inserted);
        }

        public async Task<bool> DeleteItemType(int id)
        {
            return await _itemRepository.DeleteItemType(id);
        }
    }
}
