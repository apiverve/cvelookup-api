/// CVE Lookup API client for Dart/Flutter
///
/// CVE Lookup returns a vulnerability by its CVE id: description, status, dates, severity, CVSS score, CWE weaknesses and whether it is known to be exploited (CISA KEV). Search by product or vendor, filtered by severity or year. Paid plans add every CVSS vector (4.0, 3.1, 3.0, 2.0), affected products with version ranges, references, KEV due dates and ransomware use, and the EPSS exploit probability. Data is refreshed weekly, so a CVE can be up to a week behind NVD.
///
/// For more information, visit: https://apiverve.com/marketplace/cvelookup?utm_source=dart&utm_medium=referral&utm_content=readme
library apiverve_cvelookup;

export 'src/client.dart';
export 'src/models.dart';
