class Airport {
  final int id;
  String? ident;
  String? type;
  final String name;
  String? elevationFt;
  String? continent;
  String? isoCountry;
  String? isoRegion;
  String? municipality;
  String? gpsCode;
  String? localCode;
  double? latitude;
  double? longitude;

  Airport({
        required this.id,
        this.ident,
        this.type,
        required this.name,
        this.elevationFt,
        this.continent,
        this.isoCountry,
        this.isoRegion,
        this.municipality,
        this.gpsCode,
        this.localCode,
        this.latitude,
        this.longitude});

  factory Airport.fromJson(Map<String, dynamic> json) {
    return Airport(
      id: json['id'],
      ident: json['ident'],
      type: json['type'],
      name: json['name'],
      elevationFt: json['elevation_ft'],
      continent: json['continent'],
      isoCountry: json['iso_country'],
      isoRegion: json['iso_region'],
      municipality: json['municipality'],
      gpsCode: json['gps_code'],
      localCode: json['local_code'],
      latitude: json['latitude'],
      longitude: json['longitude'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ident': ident,
      'type': type,
      'name': name,
      'elevation_ft': elevationFt,
      'continent': continent,
      'iso_country': isoCountry,
      'iso_region': isoRegion,
      'municipality': municipality,
      'gps_code': gpsCode,
      'local_code': localCode,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}