using duck.rent_Services.Modal.Response;
using duck.rent_Services.Service.Interface;
using Microsoft.AspNetCore.Mvc;

namespace duck.rent_Services.Controllers
{
    [ApiController]
    [Route("api/v1/[controller]")]
    public class ItemController : ControllerBase
    {
        private readonly IItemService _itemService;

        public ItemController(IItemService itemService)
        {
            _itemService = itemService;
        }

        /// <summary>
        /// Retrieves all item types.
        /// </summary>
        /// <returns>200 OK with the list of <see cref="ItemTypeResponseEntity"/>.</returns>
        [HttpGet("GetItemType")]
        [ProducesResponseType(typeof(IEnumerable<ItemTypeResponseEntity>), StatusCodes.Status200OK)]
        public async Task<IActionResult> GetItemType()
        {
            var response = await _itemService.GetItemType();
            return Ok(response);
        }
    }
}
