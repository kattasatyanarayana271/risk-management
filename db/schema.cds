namespace riskmanagement;
using { managed,cuid } from '@sap/cds/common';
 entity Risks : managed,cuid {
    key ID : UUID @(Core.Computed : true);
    title : String(100);
    owner : String;
    prio_code  : String(5);
    descr : String;
    miti : Association to Mitigations;
     impact : Integer;
     criticality : Integer;
//bp : Association to BusinessPartners;
// You will need this definition in a later step criticality : Integer;
}
 
entity Mitigations : managed,cuid {
    key ID : UUID @(Core.Computed : true);
    descr : String;
     owner : String;
     timeline : String;
     risks : Association to many Risks on risks.miti = $self;
     }
 