using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using CityTrip.API.Models;
using CityTrip.API.Data;

namespace CityTrip.API.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class PlacesController : ControllerBase
    {
        private readonly AppDbContext _context;

        public PlacesController(AppDbContext context)
        {
            _context = context;
        }

        // GET: api/Places
        [HttpGet]
        public async Task<ActionResult<IEnumerable<Place>>> GetPlaces()
        {
            try
            {
                var places = await _context.Places.ToListAsync();
                
                if (places == null || !places.Any())
                {
                    return NotFound("No places found in the database.");
                }

                return Ok(places);
            }
            catch (Exception ex)
            {
                return StatusCode(500, "Internal server error: " + ex.Message);
            }
        }
    }
}
