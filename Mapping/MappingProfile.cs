using AutoMapper;
using duck.rent_Services.Modal.Entity;
using duck.rent_Services.Modal.Response;

namespace duck.rent_Services.Mapping
{
    public class MappingProfile : Profile
    {
        public MappingProfile()
        {
            CreateMap<ItemTypeEntity, ItemTypeResponseEntity>();
        }
    }
}
