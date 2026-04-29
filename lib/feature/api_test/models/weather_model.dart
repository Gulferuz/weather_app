class WeatherModel {
  final String city;
  final double temp;
  final String description;
  final int humidity;
  final DateTime date;

  WeatherModel({
    required this.city,
    required this.temp,
    required this.description,
    required this.humidity,
    required this.date
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      city: json['name'],
      temp: (json['main']['temp'] as num).toDouble(),
      description: json['weather'][0]['description'],
      humidity: json['main']['humidity'],
      date: DateTime.fromMicrosecondsSinceEpoch(json['dt']*1000),
    );
  }
}