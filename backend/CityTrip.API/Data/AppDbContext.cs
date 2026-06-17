using Microsoft.EntityFrameworkCore;
using CityTrip.API.Models;

namespace CityTrip.API.Data
{
    public class AppDbContext : DbContext
    {
        public AppDbContext(DbContextOptions<AppDbContext> options) : base(options)
        {
        }

        public DbSet<Place> Places { get; set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            modelBuilder.Entity<Place>().HasData(
                new Place
                {
                    Id = "1", Name = "Ephesus Ancient City", City = "Izmir", Category = "History", Rating = 4.8,
                    ImageUrl = "https://loremflickr.com/800/600/ephesus,ruins/all",
                    Description = "Ephesus is one of the most important ancient cities in Turkey. It is famous for the Library of Celsus, its grand theater, and well-preserved Roman ruins.",
                    Lat = 37.9411, Lng = 27.3415
                },
                new Place
                {
                    Id = "2", Name = "Pamukkale Travertines", City = "Denizli", Category = "Nature", Rating = 4.7,
                    ImageUrl = "https://loremflickr.com/800/600/pamukkale,travertine/all",
                    Description = "Pamukkale, meaning 'cotton castle' in Turkish, is known for its stunning white travertine terraces formed by mineral-rich thermal waters.",
                    Lat = 37.9224, Lng = 29.1171
                },
                new Place
                {
                    Id = "3", Name = "Cappadocia", City = "Nevsehir", Category = "Nature", Rating = 4.9,
                    ImageUrl = "https://loremflickr.com/800/600/cappadocia,balloons/all",
                    Description = "A magical region in central Turkey famous for its unique fairy chimneys, ancient underground cities, and sunrise hot air balloon flights.",
                    Lat = 38.6431, Lng = 34.8289
                },
                new Place
                {
                    Id = "4", Name = "Galata Tower", City = "Istanbul", Category = "History", Rating = 4.6,
                    ImageUrl = "https://loremflickr.com/800/600/galata,tower/all",
                    Description = "A medieval stone tower in the Galata/Karakoy quarter of Istanbul. It offers a spectacular panoramic 360-degree view of the city and the Bosphorus.",
                    Lat = 41.0256, Lng = 28.9741
                },
                new Place
                {
                    Id = "5", Name = "Gobeklitepe", City = "Sanliurfa", Category = "History", Rating = 4.9,
                    ImageUrl = "https://loremflickr.com/800/600/gobeklitepe,ruins/all",
                    Description = "Known as the world's oldest temple, Gobeklitepe is a massive archaeological site dating back over 10,000 years, altering our understanding of human history.",
                    Lat = 37.2231, Lng = 38.9225
                },
                new Place
                {
                    Id = "6", Name = "Mevlana Museum", City = "Konya", Category = "Museum", Rating = 4.7,
                    ImageUrl = "https://loremflickr.com/800/600/mevlana,konya/all",
                    Description = "The mausoleum of Jalal ad-Din Muhammad Rumi, a Persian Sufi mystic. It is the lodge of the whirling dervishes and a beautiful cultural landmark.",
                    Lat = 37.8707, Lng = 32.5050
                },
                new Place
                {
                    Id = "7", Name = "Topkapi Palace", City = "Istanbul", Category = "Museum", Rating = 4.8,
                    ImageUrl = "https://loremflickr.com/800/600/topkapi,palace/all",
                    Description = "The magnificent main residence and administrative headquarters of the Ottoman sultans for centuries, now a major museum filled with historical treasures.",
                    Lat = 41.0115, Lng = 28.9833
                },
                new Place
                {
                    Id = "8", Name = "Mount Nemrut", City = "Adiyaman", Category = "Statues", Rating = 4.8,
                    ImageUrl = "https://loremflickr.com/800/600/nemrut,statue/all",
                    Description = "Famous for the massive ancient stone heads erected by King Antiochus I Theos of Commagene around a royal tomb on the mountain peak.",
                    Lat = 38.0345, Lng = 38.7621
                },
                new Place
                {
                    Id = "9", Name = "Sumela Monastery", City = "Trabzon", Category = "History", Rating = 4.7,
                    ImageUrl = "https://loremflickr.com/800/600/sumela,monastery/all",
                    Description = "A stunning Greek Orthodox monastery dedicated to the Virgin Mary, built onto a steep cliff face facing the Altindere valley.",
                    Lat = 40.6908, Lng = 39.6586
                },
                new Place
                {
                    Id = "10", Name = "Anitkabir", City = "Ankara", Category = "Monument", Rating = 4.9,
                    ImageUrl = "https://loremflickr.com/800/600/anitkabir/all",
                    Description = "The majestic mausoleum of Mustafa Kemal Atatürk, the leader of the Turkish War of Independence and the founder of the Republic of Turkey.",
                    Lat = 39.9250, Lng = 32.8369
                },
                new Place
                {
                    Id = "11", Name = "Kaz Mountains (Mount Ida)", City = "Balikesir", Category = "Nature", Rating = 4.6,
                    ImageUrl = "https://loremflickr.com/800/600/kazdaglari,mountain/all",
                    Description = "A mountain range located in the Biga Peninsula. It is famous for its lush green forests, waterfalls, rich mythology, and fresh air.",
                    Lat = 39.7042, Lng = 26.8522
                },
                new Place
                {
                    Id = "12", Name = "Bodrum Castle", City = "Mugla", Category = "Museum", Rating = 4.2,
                    ImageUrl = "https://loremflickr.com/800/600/bodrum,castle/all",
                    Description = "Built by the Knights Hospitaller in the 15th century, this castle overlooks the harbor and now houses the Museum of Underwater Archaeology.",
                    Lat = 37.0315, Lng = 27.4294
                },
                new Place
                {
                    Id = "13", Name = "Zeugma Mosaic Museum", City = "Gaziantep", Category = "Museum", Rating = 4.8,
                    ImageUrl = "https://loremflickr.com/800/600/zeugma,mosaic/all",
                    Description = "The largest mosaic museum in the world, containing spectacular mosaics recovered from the ancient Roman city of Zeugma.",
                    Lat = 37.0754, Lng = 37.3855
                },
                new Place
                {
                    Id = "14", Name = "Blue Mosque", City = "Istanbul", Category = "History", Rating = 4.7,
                    ImageUrl = "https://loremflickr.com/800/600/bluemosque/all",
                    Description = "Known officially as the Sultan Ahmed Mosque, it is a historic mosque famous for its beautiful blue Iznik tiles adorning the interior walls.",
                    Lat = 41.0054, Lng = 28.9768
                },
                new Place
                {
                    Id = "15", Name = "Aspendos Theater", City = "Antalya", Category = "History", Rating = 4.8,
                    ImageUrl = "https://loremflickr.com/800/600/aspendos,theater/all",
                    Description = "One of the best-preserved antique theaters in the world, built during the Greco-Roman period and still used for performances today.",
                    Lat = 36.9389, Lng = 31.1724
                },
                new Place
                {
                    Id = "16", Name = "Hagia Sophia", City = "Istanbul", Category = "History", Rating = 4.9,
                    ImageUrl = "https://loremflickr.com/800/600/hagiasophia/all",
                    Description = "A magnificent architectural marvel serving as a prominent symbol of both the Byzantine and Ottoman Empires.",
                    Lat = 41.0086, Lng = 28.9802
                },
                new Place
                {
                    Id = "17", Name = "Uludag National Park", City = "Bursa", Category = "Nature", Rating = 4.5,
                    ImageUrl = "https://loremflickr.com/800/600/uludag,snow/all",
                    Description = "A popular destination for winter sports such as skiing, and a national park rich in flora and fauna for summer camping.",
                    Lat = 40.0656, Lng = 29.2227
                },
                new Place
                {
                    Id = "18", Name = "Grand Bazaar", City = "Istanbul", Category = "History", Rating = 3.9,
                    ImageUrl = "https://loremflickr.com/800/600/grandbazaar,istanbul/all",
                    Description = "One of the largest and oldest covered markets in the world, featuring 61 covered streets and over 4,000 shops.",
                    Lat = 41.0106, Lng = 28.9680
                },
                new Place
                {
                    Id = "19", Name = "Mount Ararat", City = "Agri", Category = "Nature", Rating = 4.6,
                    ImageUrl = "https://loremflickr.com/800/600/mountararat/all",
                    Description = "A snow-capped and dormant compound volcano, and the highest peak in Turkey. Associated with the landing place of Noah's Ark.",
                    Lat = 39.7020, Lng = 44.2985
                },
                new Place
                {
                    Id = "20", Name = "Ishak Pasha Palace", City = "Agri", Category = "History", Rating = 4.7,
                    ImageUrl = "https://loremflickr.com/800/600/ishakpasha,palace/all",
                    Description = "A magnificent semi-ruined palace and administrative complex located in the Dogubeyazit district.",
                    Lat = 39.5204, Lng = 44.1293
                },
                new Place
                {
                    Id = "21", Name = "Lake Van", City = "Van", Category = "Nature", Rating = 4.5,
                    ImageUrl = "https://loremflickr.com/800/600/lakevan/all",
                    Description = "The largest lake in Turkey. A saline soda lake, surrounded by historical sites like the Akdamar Church.",
                    Lat = 38.6366, Lng = 42.8427
                },
                new Place
                {
                    Id = "22", Name = "Patara Beach", City = "Antalya", Category = "Nature", Rating = 4.8,
                    ImageUrl = "https://loremflickr.com/800/600/patara,beach/all",
                    Description = "One of the longest sandy beaches in the Mediterranean, located near the ancient Lycian city of Patara.",
                    Lat = 36.2573, Lng = 29.3135
                },
                new Place
                {
                    Id = "23", Name = "Trojan Horse", City = "Canakkale", Category = "Monument", Rating = 3.8,
                    ImageUrl = "https://loremflickr.com/800/600/trojanhorse,troy/all",
                    Description = "A large wooden horse built at the archaeological site of Troy, representing the legendary tale from the Trojan War.",
                    Lat = 39.9575, Lng = 26.2389
                },
                new Place
                {
                    Id = "24", Name = "Salda Lake", City = "Burdur", Category = "Nature", Rating = 4.7,
                    ImageUrl = "https://loremflickr.com/800/600/saldalake/all",
                    Description = "Often referred to as the 'Maldives of Turkey' due to its white sandy beaches and extraordinarily clear blue waters.",
                    Lat = 37.5517, Lng = 29.6806
                },
                new Place
                {
                    Id = "25", Name = "Alanya Castle", City = "Antalya", Category = "History", Rating = 4.6,
                    ImageUrl = "https://loremflickr.com/800/600/alanyacastle/all",
                    Description = "A medieval castle in the southern city of Alanya, offering incredible views of the Mediterranean coastline.",
                    Lat = 36.5338, Lng = 31.9904
                },
                new Place
                {
                    Id = "26", Name = "Ani Ruins", City = "Kars", Category = "History", Rating = 4.3,
                    ImageUrl = "https://loremflickr.com/800/600/aniruins/all",
                    Description = "Once a powerful medieval Armenian city, now an impressive ruined site situated on the border with Armenia.",
                    Lat = 40.5075, Lng = 43.5728
                },
                new Place
                {
                    Id = "27", Name = "Koprulu Canyon", City = "Antalya", Category = "Nature", Rating = 4.5,
                    ImageUrl = "https://loremflickr.com/800/600/koprulucanyon/all",
                    Description = "A breathtaking national park and canyon, highly popular for white-water rafting and nature hikes.",
                    Lat = 37.1950, Lng = 31.1831
                },
                new Place
                {
                    Id = "28", Name = "Goreme Open Air Museum", City = "Nevsehir", Category = "Museum", Rating = 4.7,
                    ImageUrl = "https://loremflickr.com/800/600/goreme,cappadocia/all",
                    Description = "A vast monastic complex composed of numerous refectory monasteries placed side-by-side, each with its own beautiful church.",
                    Lat = 38.6401, Lng = 34.8453
                },
                new Place
                {
                    Id = "29", Name = "Shirince Village", City = "Izmir", Category = "History", Rating = 4.5,
                    ImageUrl = "https://loremflickr.com/800/600/sirince,village/all",
                    Description = "A charming aesthetic village with historical white houses and cobblestone streets, famous for its fruit wines.",
                    Lat = 37.9427, Lng = 27.4338
                },
                new Place
                {
                    Id = "30", Name = "Lycian Rock Tombs", City = "Mugla", Category = "Monument", Rating = 4.4,
                    ImageUrl = "https://loremflickr.com/800/600/lyciantombs,dalyan/all",
                    Description = "Magnificent ancient tombs carved directly into the sheer rock cliffs by the Lycians over two millennia ago.",
                    Lat = 36.8364, Lng = 28.6481
                }
            );
        }
    }
}
