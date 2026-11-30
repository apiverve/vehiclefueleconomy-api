/// Response models for the Vehicle Fuel Economy API.

/// API Response wrapper.
class VehiclefueleconomyResponse {
  final String status;
  final dynamic error;
  final VehiclefueleconomyData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  VehiclefueleconomyResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory VehiclefueleconomyResponse.fromJson(Map<String, dynamic> json) => VehiclefueleconomyResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? VehiclefueleconomyData.fromJson(json['data']) : null,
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

/// Response data for the Vehicle Fuel Economy API.

class VehiclefueleconomyData {
  num? count;
  num? page;
  num? pages;
  num? returned;
  List<VehiclefueleconomyDataVehiclesItem>? vehicles;

  VehiclefueleconomyData({
    this.count,
    this.page,
    this.pages,
    this.returned,
    this.vehicles,
  });

  factory VehiclefueleconomyData.fromJson(Map<String, dynamic> json) => VehiclefueleconomyData(
      count: json['count'],
      page: json['page'],
      pages: json['pages'],
      returned: json['returned'],
      vehicles: (json['vehicles'] as List?)?.map((e) => VehiclefueleconomyDataVehiclesItem.fromJson(e)).toList(),
    );
}

class VehiclefueleconomyDataVehiclesItem {
  num? epaId;
  num? year;
  String? make;
  String? model;
  String? baseModel;
  String? vehicleClass;
  String? powertrain;
  String? fuelType;
  String? drive;
  String? transmission;
  VehiclefueleconomyDataVehiclesItemEngine? engine;
  bool? startStop;
  VehiclefueleconomyDataVehiclesItemMpg? mpg;
  dynamic mpgAlternateFuel;
  VehiclefueleconomyDataVehiclesItemElectric? electric;
  num? annualFuelCostUsd;
  num? fiveYearSavingsUsd;
  num? co2GramsPerMile;
  VehiclefueleconomyDataVehiclesItemScores? scores;
  bool? gasGuzzler;

  VehiclefueleconomyDataVehiclesItem({
    this.epaId,
    this.year,
    this.make,
    this.model,
    this.baseModel,
    this.vehicleClass,
    this.powertrain,
    this.fuelType,
    this.drive,
    this.transmission,
    this.engine,
    this.startStop,
    this.mpg,
    this.mpgAlternateFuel,
    this.electric,
    this.annualFuelCostUsd,
    this.fiveYearSavingsUsd,
    this.co2GramsPerMile,
    this.scores,
    this.gasGuzzler,
  });

  factory VehiclefueleconomyDataVehiclesItem.fromJson(Map<String, dynamic> json) => VehiclefueleconomyDataVehiclesItem(
      epaId: json['epaId'],
      year: json['year'],
      make: json['make'],
      model: json['model'],
      baseModel: json['baseModel'],
      vehicleClass: json['vehicleClass'],
      powertrain: json['powertrain'],
      fuelType: json['fuelType'],
      drive: json['drive'],
      transmission: json['transmission'],
      engine: json['engine'] != null ? VehiclefueleconomyDataVehiclesItemEngine.fromJson(json['engine']) : null,
      startStop: json['startStop'],
      mpg: json['mpg'] != null ? VehiclefueleconomyDataVehiclesItemMpg.fromJson(json['mpg']) : null,
      mpgAlternateFuel: json['mpgAlternateFuel'],
      electric: json['electric'] != null ? VehiclefueleconomyDataVehiclesItemElectric.fromJson(json['electric']) : null,
      annualFuelCostUsd: json['annualFuelCostUsd'],
      fiveYearSavingsUsd: json['fiveYearSavingsUsd'],
      co2GramsPerMile: json['co2GramsPerMile'],
      scores: json['scores'] != null ? VehiclefueleconomyDataVehiclesItemScores.fromJson(json['scores']) : null,
      gasGuzzler: json['gasGuzzler'],
    );
}

class VehiclefueleconomyDataVehiclesItemEngine {
  dynamic cylinders;
  dynamic displacementL;
  bool? turbocharged;
  bool? supercharged;
  dynamic description;
  String? electricMotor;

  VehiclefueleconomyDataVehiclesItemEngine({
    this.cylinders,
    this.displacementL,
    this.turbocharged,
    this.supercharged,
    this.description,
    this.electricMotor,
  });

  factory VehiclefueleconomyDataVehiclesItemEngine.fromJson(Map<String, dynamic> json) => VehiclefueleconomyDataVehiclesItemEngine(
      cylinders: json['cylinders'],
      displacementL: json['displacementL'],
      turbocharged: json['turbocharged'],
      supercharged: json['supercharged'],
      description: json['description'],
      electricMotor: json['electricMotor'],
    );
}

class VehiclefueleconomyDataVehiclesItemMpg {
  String? unit;
  num? city;
  num? highway;
  num? combined;

  VehiclefueleconomyDataVehiclesItemMpg({
    this.unit,
    this.city,
    this.highway,
    this.combined,
  });

  factory VehiclefueleconomyDataVehiclesItemMpg.fromJson(Map<String, dynamic> json) => VehiclefueleconomyDataVehiclesItemMpg(
      unit: json['unit'],
      city: json['city'],
      highway: json['highway'],
      combined: json['combined'],
    );
}

class VehiclefueleconomyDataVehiclesItemElectric {
  num? rangeMiles;
  num? rangeCityMiles;
  num? rangeHighwayMiles;
  num? rangeKm;
  VehiclefueleconomyDataVehiclesItemElectricKwhper100miles? kwhPer100Miles;
  num? chargeTime240vHours;
  dynamic chargeTime120vHours;
  dynamic onboardCharger;

  VehiclefueleconomyDataVehiclesItemElectric({
    this.rangeMiles,
    this.rangeCityMiles,
    this.rangeHighwayMiles,
    this.rangeKm,
    this.kwhPer100Miles,
    this.chargeTime240vHours,
    this.chargeTime120vHours,
    this.onboardCharger,
  });

  factory VehiclefueleconomyDataVehiclesItemElectric.fromJson(Map<String, dynamic> json) => VehiclefueleconomyDataVehiclesItemElectric(
      rangeMiles: json['rangeMiles'],
      rangeCityMiles: json['rangeCityMiles'],
      rangeHighwayMiles: json['rangeHighwayMiles'],
      rangeKm: json['rangeKm'],
      kwhPer100Miles: json['kwhPer100Miles'] != null ? VehiclefueleconomyDataVehiclesItemElectricKwhper100miles.fromJson(json['kwhPer100Miles']) : null,
      chargeTime240vHours: json['chargeTime240vHours'],
      chargeTime120vHours: json['chargeTime120vHours'],
      onboardCharger: json['onboardCharger'],
    );
}

class VehiclefueleconomyDataVehiclesItemElectricKwhper100miles {
  num? city;
  num? highway;
  num? combined;

  VehiclefueleconomyDataVehiclesItemElectricKwhper100miles({
    this.city,
    this.highway,
    this.combined,
  });

  factory VehiclefueleconomyDataVehiclesItemElectricKwhper100miles.fromJson(Map<String, dynamic> json) => VehiclefueleconomyDataVehiclesItemElectricKwhper100miles(
      city: json['city'],
      highway: json['highway'],
      combined: json['combined'],
    );
}

class VehiclefueleconomyDataVehiclesItemScores {
  num? fuelEconomy;
  num? greenhouseGas;
  num? smog;

  VehiclefueleconomyDataVehiclesItemScores({
    this.fuelEconomy,
    this.greenhouseGas,
    this.smog,
  });

  factory VehiclefueleconomyDataVehiclesItemScores.fromJson(Map<String, dynamic> json) => VehiclefueleconomyDataVehiclesItemScores(
      fuelEconomy: json['fuelEconomy'],
      greenhouseGas: json['greenhouseGas'],
      smog: json['smog'],
    );
}

class VehiclefueleconomyRequest {
  String? make;
  String? model;
  int? year;
  String? fuelType;
  int? limit;
  int? page;

  VehiclefueleconomyRequest({
    this.make,
    this.model,
    this.year,
    this.fuelType,
    this.limit,
    this.page,
  });

  Map<String, dynamic> toJson() => {
      if (make != null) 'make': make,
      if (model != null) 'model': model,
      if (year != null) 'year': year,
      if (fuelType != null) 'fuelType': fuelType,
      if (limit != null) 'limit': limit,
      if (page != null) 'page': page,
    };
}
