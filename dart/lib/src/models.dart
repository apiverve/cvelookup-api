/// Response models for the CVE Lookup API.

/// API Response wrapper.
class CvelookupResponse {
  final String status;
  final dynamic error;
  final CvelookupData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  CvelookupResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory CvelookupResponse.fromJson(Map<String, dynamic> json) => CvelookupResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? CvelookupData.fromJson(json['data']) : null,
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

/// Response data for the CVE Lookup API.

class CvelookupData {
  String? cveId;
  String? status;
  String? published;
  String? lastModified;
  String? description;
  String? severity;
  num? cvssScore;
  String? cvssVersion;
  List<String>? cwes;
  bool? exploited;
  CvelookupDataCvss? cvss;
  CvelookupDataKev? kev;
  CvelookupDataEpss? epss;
  List<CvelookupDataProductsItem>? products;
  num? productCount;
  List<CvelookupDataAffectedItem>? affected;
  List<CvelookupDataReferencesItem>? references;
  num? referenceCount;
  String? assigner;
  CvelookupDataDataasof? dataAsOf;

  CvelookupData({
    this.cveId,
    this.status,
    this.published,
    this.lastModified,
    this.description,
    this.severity,
    this.cvssScore,
    this.cvssVersion,
    this.cwes,
    this.exploited,
    this.cvss,
    this.kev,
    this.epss,
    this.products,
    this.productCount,
    this.affected,
    this.references,
    this.referenceCount,
    this.assigner,
    this.dataAsOf,
  });

  factory CvelookupData.fromJson(Map<String, dynamic> json) => CvelookupData(
      cveId: json['cveId'],
      status: json['status'],
      published: json['published'],
      lastModified: json['lastModified'],
      description: json['description'],
      severity: json['severity'],
      cvssScore: json['cvssScore'],
      cvssVersion: json['cvssVersion'],
      cwes: (json['cwes'] as List?)?.cast<String>(),
      exploited: json['exploited'],
      cvss: json['cvss'] != null ? CvelookupDataCvss.fromJson(json['cvss']) : null,
      kev: json['kev'] != null ? CvelookupDataKev.fromJson(json['kev']) : null,
      epss: json['epss'] != null ? CvelookupDataEpss.fromJson(json['epss']) : null,
      products: (json['products'] as List?)?.map((e) => CvelookupDataProductsItem.fromJson(e)).toList(),
      productCount: json['productCount'],
      affected: (json['affected'] as List?)?.map((e) => CvelookupDataAffectedItem.fromJson(e)).toList(),
      references: (json['references'] as List?)?.map((e) => CvelookupDataReferencesItem.fromJson(e)).toList(),
      referenceCount: json['referenceCount'],
      assigner: json['assigner'],
      dataAsOf: json['dataAsOf'] != null ? CvelookupDataDataasof.fromJson(json['dataAsOf']) : null,
    );
}

class CvelookupDataCvss {
  CvelookupDataCvssV31? v31;
  CvelookupDataCvssV2? v2;

  CvelookupDataCvss({
    this.v31,
    this.v2,
  });

  factory CvelookupDataCvss.fromJson(Map<String, dynamic> json) => CvelookupDataCvss(
      v31: json['v31'] != null ? CvelookupDataCvssV31.fromJson(json['v31']) : null,
      v2: json['v2'] != null ? CvelookupDataCvssV2.fromJson(json['v2']) : null,
    );
}

class CvelookupDataCvssV31 {
  num? score;
  String? severity;
  String? vector;
  String? source;
  num? exploitabilityScore;
  num? impactScore;

  CvelookupDataCvssV31({
    this.score,
    this.severity,
    this.vector,
    this.source,
    this.exploitabilityScore,
    this.impactScore,
  });

  factory CvelookupDataCvssV31.fromJson(Map<String, dynamic> json) => CvelookupDataCvssV31(
      score: json['score'],
      severity: json['severity'],
      vector: json['vector'],
      source: json['source'],
      exploitabilityScore: json['exploitabilityScore'],
      impactScore: json['impactScore'],
    );
}

class CvelookupDataCvssV2 {
  num? score;
  String? severity;
  String? vector;
  String? source;
  num? exploitabilityScore;
  num? impactScore;

  CvelookupDataCvssV2({
    this.score,
    this.severity,
    this.vector,
    this.source,
    this.exploitabilityScore,
    this.impactScore,
  });

  factory CvelookupDataCvssV2.fromJson(Map<String, dynamic> json) => CvelookupDataCvssV2(
      score: json['score'],
      severity: json['severity'],
      vector: json['vector'],
      source: json['source'],
      exploitabilityScore: json['exploitabilityScore'],
      impactScore: json['impactScore'],
    );
}

class CvelookupDataKev {
  String? name;
  String? dateAdded;
  String? dueDate;
  String? requiredAction;
  bool? knownRansomwareUse;

  CvelookupDataKev({
    this.name,
    this.dateAdded,
    this.dueDate,
    this.requiredAction,
    this.knownRansomwareUse,
  });

  factory CvelookupDataKev.fromJson(Map<String, dynamic> json) => CvelookupDataKev(
      name: json['name'],
      dateAdded: json['dateAdded'],
      dueDate: json['dueDate'],
      requiredAction: json['requiredAction'],
      knownRansomwareUse: json['knownRansomwareUse'],
    );
}

class CvelookupDataEpss {
  num? score;
  num? percentile;
  String? date;

  CvelookupDataEpss({
    this.score,
    this.percentile,
    this.date,
  });

  factory CvelookupDataEpss.fromJson(Map<String, dynamic> json) => CvelookupDataEpss(
      score: json['score'],
      percentile: json['percentile'],
      date: json['date'],
    );
}

class CvelookupDataProductsItem {
  String? vendor;
  String? product;
  String? type;
  List<CvelookupDataProductsItemVersionsItem>? versions;

  CvelookupDataProductsItem({
    this.vendor,
    this.product,
    this.type,
    this.versions,
  });

  factory CvelookupDataProductsItem.fromJson(Map<String, dynamic> json) => CvelookupDataProductsItem(
      vendor: json['vendor'],
      product: json['product'],
      type: json['type'],
      versions: (json['versions'] as List?)?.map((e) => CvelookupDataProductsItemVersionsItem.fromJson(e)).toList(),
    );
}

class CvelookupDataProductsItemVersionsItem {
  String? startIncluding;
  String? endExcluding;

  CvelookupDataProductsItemVersionsItem({
    this.startIncluding,
    this.endExcluding,
  });

  factory CvelookupDataProductsItemVersionsItem.fromJson(Map<String, dynamic> json) => CvelookupDataProductsItemVersionsItem(
      startIncluding: json['startIncluding'],
      endExcluding: json['endExcluding'],
    );
}

class CvelookupDataAffectedItem {
  String? vendor;
  String? product;
  List<CvelookupDataAffectedItemVersionsItem>? versions;

  CvelookupDataAffectedItem({
    this.vendor,
    this.product,
    this.versions,
  });

  factory CvelookupDataAffectedItem.fromJson(Map<String, dynamic> json) => CvelookupDataAffectedItem(
      vendor: json['vendor'],
      product: json['product'],
      versions: (json['versions'] as List?)?.map((e) => CvelookupDataAffectedItemVersionsItem.fromJson(e)).toList(),
    );
}

class CvelookupDataAffectedItemVersionsItem {
  String? version;
  String? lessThan;

  CvelookupDataAffectedItemVersionsItem({
    this.version,
    this.lessThan,
  });

  factory CvelookupDataAffectedItemVersionsItem.fromJson(Map<String, dynamic> json) => CvelookupDataAffectedItemVersionsItem(
      version: json['version'],
      lessThan: json['lessThan'],
    );
}

class CvelookupDataReferencesItem {
  String? url;
  List<String>? tags;

  CvelookupDataReferencesItem({
    this.url,
    this.tags,
  });

  factory CvelookupDataReferencesItem.fromJson(Map<String, dynamic> json) => CvelookupDataReferencesItem(
      url: json['url'],
      tags: (json['tags'] as List?)?.cast<String>(),
    );
}

class CvelookupDataDataasof {
  String? nvd;
  String? kev;
  String? epss;

  CvelookupDataDataasof({
    this.nvd,
    this.kev,
    this.epss,
  });

  factory CvelookupDataDataasof.fromJson(Map<String, dynamic> json) => CvelookupDataDataasof(
      nvd: json['nvd'],
      kev: json['kev'],
      epss: json['epss'],
    );
}

class CvelookupRequest {
  String? cve;
  String? product;
  String? vendor;
  String? severity;
  int? year;
  bool? exploited;
  int? limit;
  int? page;

  CvelookupRequest({
    this.cve,
    this.product,
    this.vendor,
    this.severity,
    this.year,
    this.exploited,
    this.limit,
    this.page,
  });

  Map<String, dynamic> toJson() => {
      if (cve != null) 'cve': cve,
      if (product != null) 'product': product,
      if (vendor != null) 'vendor': vendor,
      if (severity != null) 'severity': severity,
      if (year != null) 'year': year,
      if (exploited != null) 'exploited': exploited,
      if (limit != null) 'limit': limit,
      if (page != null) 'page': page,
    };
}
