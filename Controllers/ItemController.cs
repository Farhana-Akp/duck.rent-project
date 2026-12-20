using duck.rent_Services.Modal.Request;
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

        /// <summary>
        /// Retrieves an item type by its identifier.
        /// </summary>
        /// <param name="id">The item type identifier.</param>
        /// <returns>200 OK with the matching <see cref="ItemTypeResponseEntity"/>, 400 Bad Request, or 404 Not Found.</returns>
        [HttpGet("GetItemTypeById/{id:int}")]
        [ProducesResponseType(typeof(ItemTypeResponseEntity), StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        [ProducesResponseType(StatusCodes.Status404NotFound)]
        public async Task<IActionResult> GetItemTypeById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Id must be greater than zero.");
            }

            var response = await _itemService.GetItemTypeById(id);
            if (response is null)
            {
                return NotFound();
            }

            return Ok(response);
        }

        /// <summary>
        /// Inserts one or more item types.
        /// </summary>
        /// <param name="items">The list of item types to insert.</param>
        /// <returns>200 OK with the inserted <see cref="ItemTypeResponseEntity"/> records, or 400 Bad Request.</returns>
        [HttpPost("InsertItemType")]
        [ProducesResponseType(typeof(IEnumerable<ItemTypeResponseEntity>), StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        public async Task<IActionResult> InsertItemType([FromBody] List<ItemTypeInsertRequestEntity>? items)
        {
            if (items is null || items.Count == 0)
            {
                return BadRequest("At least one item type is required.");
            }

            var response = await _itemService.InsertItemType(items);
            return Ok(response);
        }

        /// <summary>
        /// Deletes an item type by its identifier.
        /// </summary>
        /// <param name="id">The item type identifier.</param>
        /// <returns>200 OK if deleted, 400 Bad Request, or 404 Not Found.</returns>
        [HttpDelete("DeleteItemType/{id:int}")]
        [ProducesResponseType(typeof(bool), StatusCodes.Status200OK)]
        [ProducesResponseType(StatusCodes.Status400BadRequest)]
        [ProducesResponseType(StatusCodes.Status404NotFound)]
        public async Task<IActionResult> DeleteItemType(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Id must be greater than zero.");
            }

            var deleted = await _itemService.DeleteItemType(id);
            if (!deleted)
            {
                return NotFound();
            }

            return Ok(deleted);
        }
    }
}
