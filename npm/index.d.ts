declare module '@apiverve/cvelookup' {
  export interface cvelookupOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface cvelookupResponse {
    status: string;
    error: string | null;
    data: CVELookupData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface CVELookupData {
      cveID:          null | string;
      status:         null | string;
      published:      Date | null;
      lastModified:   Date | null;
      description:    null | string;
      severity:       null | string;
      cvssScore:      number | null;
      cvssVersion:    null | string;
      cwes:           (null | string)[];
      exploited:      boolean | null;
      cvss:           Cvss;
      kev:            Kev;
      epss:           Epss;
      products:       Product[];
      productCount:   number | null;
      affected:       Affected[];
      references:     Reference[];
      referenceCount: number | null;
      assigner:       null | string;
      dataAsOf:       { [key: string]: Date | null };
  }
  
  interface Affected {
      vendor:   null | string;
      product:  null | string;
      versions: AffectedVersion[];
  }
  
  interface AffectedVersion {
      version:  null | string;
      lessThan: null | string;
  }
  
  interface Cvss {
      v31: V2;
      v2:  V2;
  }
  
  interface V2 {
      score:               number | null;
      severity:            null | string;
      vector:              null | string;
      source:              null | string;
      exploitabilityScore: number | null;
      impactScore:         number | null;
  }
  
  interface Epss {
      score:      number | null;
      percentile: number | null;
      date:       Date | null;
  }
  
  interface Kev {
      name:               null | string;
      dateAdded:          Date | null;
      dueDate:            Date | null;
      requiredAction:     null | string;
      knownRansomwareUse: boolean | null;
  }
  
  interface Product {
      vendor:   null | string;
      product:  null | string;
      type:     null | string;
      versions: ProductVersion[];
  }
  
  interface ProductVersion {
      startIncluding?: null | string;
      endExcluding?:   null | string;
      version?:        null | string;
      update?:         null | string;
  }
  
  interface Reference {
      url:  null | string;
      tags: (null | string)[];
  }

  export default class cvelookupWrapper {
    constructor(options: cvelookupOptions);

    execute(callback: (error: any, data: cvelookupResponse | null) => void): Promise<cvelookupResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: cvelookupResponse | null) => void): Promise<cvelookupResponse>;
    execute(query?: Record<string, any>): Promise<cvelookupResponse>;
  }
}
