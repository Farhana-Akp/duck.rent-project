using AutoMapper;
using duck.rent_Services.Modal.Entity;
using duck.rent_Services.Modal.Request;
using duck.rent_Services.Modal.Response;

namespace duck.rent_Services.Mapping
{
    public class MappingProfile : Profile
    {
        public MappingProfile()
        {
            CreateMap<ItemTypeEntity, ItemTypeResponseEntity>();
            CreateMap<ItemTypeInsertRequestEntity, ItemTypeRequestEntity>()
                .ForMember(dest => dest.Id, opt => opt.Ignore());
        }
    }
}
