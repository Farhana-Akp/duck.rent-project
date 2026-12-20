using AutoMapper;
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
    }
}
