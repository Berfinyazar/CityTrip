class Event {
  final String id;
  final String title;
  final String description;
  final String date;
  final String time;
  final String locationName;
  final String city;
  final String imageUrl;
  final double lat;
  final double lng;
  final String category; // 'Festival', 'Music', 'Theatre', 'Art'

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    required this.locationName,
    required this.city,
    required this.imageUrl,
    required this.lat,
    required this.lng,
    required this.category,
  });

  static List<Event> get mockEvents => [
    Event(
      id: "e1",
      title: "Cappadocia Hot Air Balloon Festival",
      description: "Experience the magic of Cappadocia's skies filled with hundreds of colorful hot air balloons. The festival features morning mass ascents, evening glow shows, and live music performances.",
      date: "July 10 - July 14, 2026",
      time: "05:00 AM - 10:00 PM",
      locationName: "Göreme Festival Arena",
      city: "Nevsehir",
      imageUrl: "https://loremflickr.com/800/600/cappadocia,balloon/all",
      lat: 38.6431,
      lng: 34.8289,
      category: "Festival",
    ),
    Event(
      id: "e2",
      title: "Istanbul International Film Festival",
      description: "Bringing together local and international filmmakers, the festival showcases the finest contemporary films, hosts panel discussions, workshops, and director Q&A sessions in historic venues.",
      date: "June 5 - June 15, 2026",
      time: "11:00 AM - 11:30 PM",
      locationName: "Galata & Beyoglu Cinemas",
      city: "Istanbul",
      imageUrl: "https://loremflickr.com/800/600/cinema,movie/all",
      lat: 41.0256,
      lng: 28.9741,
      category: "Art",
    ),
    Event(
      id: "e3",
      title: "Ephesus Opera & Ballet Festival",
      description: "A spectacular series of classical performances under the stars in the historic Ephesus Ancient Great Theater. Features world-renowned opera singers and national ballet troupes.",
      date: "July 20 - August 5, 2026",
      time: "09:00 PM - 11:30 PM",
      locationName: "Ephesus Great Theater",
      city: "Izmir",
      imageUrl: "https://loremflickr.com/800/600/ephesus,opera/all",
      lat: 37.9411,
      lng: 27.3415,
      category: "Theatre",
    ),
    Event(
      id: "e4",
      title: "Antalya Sand Sculpture Festival (Sandland)",
      description: "One of the largest sand sculpture events in the world, featuring massive, highly-detailed sculptures created by dozens of global artists. The theme this year is 'Legends and Emperors'.",
      date: "May 1 - November 30, 2026",
      time: "09:00 AM - 11:00 PM",
      locationName: "Lara Beach Park",
      city: "Antalya",
      imageUrl: "https://loremflickr.com/800/600/sandcastle,sculpture/all",
      lat: 36.9389,
      lng: 31.1724,
      category: "Art",
    ),
    Event(
      id: "e5",
      title: "Mevlana Spiritual Whirling Dervishes Sema",
      description: "Witness the mesmerizing spiritual Sema ceremony, a ritual of divine love and wisdom, performed by the Whirling Dervishes in Konya's cultural center near Rumi's tomb.",
      date: "Every Saturday (Year-round)",
      time: "07:30 PM - 09:00 PM",
      locationName: "Mevlana Cultural Center",
      city: "Konya",
      imageUrl: "https://loremflickr.com/800/600/dervish,rumi/all",
      lat: 37.8707,
      lng: 32.5050,
      category: "Music",
    ),
    Event(
      id: "e6",
      title: "Nemrut Sunrise Classical Concert",
      description: "An acoustic classical music performance at the summit of Mount Nemrut, synchronized with the breathtaking sunrise over the colossal stone heads.",
      date: "June 20 - June 22, 2026",
      time: "04:30 AM - 07:00 AM",
      locationName: "Nemrut Peak East Terrace",
      city: "Adiyaman",
      imageUrl: "https://loremflickr.com/800/600/nemrut,concert/all",
      lat: 38.0345,
      lng: 38.7621,
      category: "Music",
    ),
  ];
}
