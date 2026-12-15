/// Response models for the Zip Codes Lookup API.

/// API Response wrapper.
class ZipcodesResponse {
  final String status;
  final dynamic error;
  final ZipcodesData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  ZipcodesResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory ZipcodesResponse.fromJson(Map<String, dynamic> json) => ZipcodesResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? ZipcodesData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Zip Codes Lookup API.

class ZipcodesData {
  String? zipcode;
  String? stateAbbr;
  String? latitude;
  String? longitude;
  String? city;
  String? state;
  String? timezone;
  String? county;
  String? countyFips;
  String? stateFips;
  List<ZipcodesDataCountiesItem>? counties;
  String? zipType;
  ZipcodesDataDistance? distance;

  ZipcodesData({
    this.zipcode,
    this.stateAbbr,
    this.latitude,
    this.longitude,
    this.city,
    this.state,
    this.timezone,
    this.county,
    this.countyFips,
    this.stateFips,
    this.counties,
    this.zipType,
    this.distance,
  });

  factory ZipcodesData.fromJson(Map<String, dynamic> json) => ZipcodesData(
      zipcode: json['zipcode'],
      stateAbbr: json['state_abbr'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      city: json['city'],
      state: json['state'],
      timezone: json['timezone'],
      county: json['county'],
      countyFips: json['countyFips'],
      stateFips: json['stateFips'],
      counties: (json['counties'] as List?)?.map((e) => ZipcodesDataCountiesItem.fromJson(e)).toList(),
      zipType: json['zipType'],
      distance: json['distance'] != null ? ZipcodesDataDistance.fromJson(json['distance']) : null,
    );
}

class ZipcodesDataCountiesItem {
  String? name;
  String? fips;
  num? landShare;

  ZipcodesDataCountiesItem({
    this.name,
    this.fips,
    this.landShare,
  });

  factory ZipcodesDataCountiesItem.fromJson(Map<String, dynamic> json) => ZipcodesDataCountiesItem(
      name: json['name'],
      fips: json['fips'],
      landShare: json['landShare'],
    );
}

class ZipcodesDataDistance {
  String? zipcode;
  String? city;
  String? stateAbbr;
  num? miles;
  num? kilometers;

  ZipcodesDataDistance({
    this.zipcode,
    this.city,
    this.stateAbbr,
    this.miles,
    this.kilometers,
  });

  factory ZipcodesDataDistance.fromJson(Map<String, dynamic> json) => ZipcodesDataDistance(
      zipcode: json['zipcode'],
      city: json['city'],
      stateAbbr: json['state_abbr'],
      miles: json['miles'],
      kilometers: json['kilometers'],
    );
}

class ZipcodesRequest {
  String zip;
  String? country;
  String? distanceTo;

  ZipcodesRequest({
    required this.zip,
    this.country,
    this.distanceTo,
  });

  Map<String, dynamic> toJson() => {
      'zip': zip,
      if (country != null) 'country': country,
      if (distanceTo != null) 'distanceTo': distanceTo,
    };
}
