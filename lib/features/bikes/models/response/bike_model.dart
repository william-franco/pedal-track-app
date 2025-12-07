class BikeModel {
  final int? id;
  final int? userId;
  final dynamic user;
  final String? brand;
  final String? model;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<dynamic>? usageRecords;
  final List<dynamic>? maintenanceAlerts;
  final List<dynamic>? maintenanceChecklist;

  BikeModel({
    this.id,
    this.userId,
    this.user,
    this.brand,
    this.model,
    this.createdAt,
    this.updatedAt,
    this.usageRecords,
    this.maintenanceAlerts,
    this.maintenanceChecklist,
  });

  BikeModel copyWith({
    int? id,
    int? userId,
    dynamic user,
    String? brand,
    String? model,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<dynamic>? usageRecords,
    List<dynamic>? maintenanceAlerts,
    List<dynamic>? maintenanceChecklist,
  }) => BikeModel(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    user: user ?? this.user,
    brand: brand ?? this.brand,
    model: model ?? this.model,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    usageRecords: usageRecords ?? this.usageRecords,
    maintenanceAlerts: maintenanceAlerts ?? this.maintenanceAlerts,
    maintenanceChecklist: maintenanceChecklist ?? this.maintenanceChecklist,
  );

  factory BikeModel.fromJson(Map<String, dynamic> json) => BikeModel(
    id: json['id'],
    userId: json['userId'],
    user: json['user'],
    brand: json['brand'],
    model: json['model'],
    createdAt: json['createdAt'] == null
        ? null
        : DateTime.parse(json['createdAt']),
    updatedAt: json['updatedAt'] == null
        ? null
        : DateTime.parse(json['updatedAt']),
    usageRecords: json['usageRecords'] == null
        ? []
        : List<dynamic>.from(json['usageRecords']!.map((x) => x)),
    maintenanceAlerts: json['maintenanceAlerts'] == null
        ? []
        : List<dynamic>.from(json['maintenanceAlerts']!.map((x) => x)),
    maintenanceChecklist: json['maintenanceChecklist'] == null
        ? []
        : List<dynamic>.from(json['maintenanceChecklist']!.map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'user': user,
    'brand': brand,
    'model': model,
    'createdAt': createdAt?.toIso8601String(),
    'updatedAt': updatedAt?.toIso8601String(),
    'usageRecords': usageRecords == null
        ? []
        : List<dynamic>.from(usageRecords!.map((x) => x)),
    'maintenanceAlerts': maintenanceAlerts == null
        ? []
        : List<dynamic>.from(maintenanceAlerts!.map((x) => x)),
    'maintenanceChecklist': maintenanceChecklist == null
        ? []
        : List<dynamic>.from(maintenanceChecklist!.map((x) => x)),
  };
}
