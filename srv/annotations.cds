using { RiskService } from './risk-service';
 
annotate RiskService.Risks with @(
 
  UI.LineItem: [
    { Value: title },
    { Value: owner },
    { Value: prio_code, Criticality: criticality },
    { Value: impact }
  ],
 
  UI.HeaderInfo: {
    TypeName: 'Risk',
    TypeNamePlural: 'Risks',
    Title: { Value: title },
    Description: { Value: descr }
  },
 
  UI.Identification: [
    { Value: title },
    { Value: owner },
    { Value: prio_code },
    { Value: impact }
  ],
 
  UI.FieldGroup #General: {
    Data: [
      { Value: title },
      { Value: descr },
      { Value: owner },
      { Value: impact }
    ]
  },
 
  UI.Facets: [
    {
      $Type: 'UI.ReferenceFacet',
      Label: 'General Information',
      Target: '@UI.FieldGroup#General'
    },
    {
      $Type: 'UI.ReferenceFacet',
      Label: 'Mitigation Details',
      Target: 'miti/@UI.LineItem'
    }
  ]
 
);
 
annotate RiskService.Mitigations with @(
 
  UI.LineItem: [
    { Value: descr },
    { Value: owner },
    { Value: timeline },
    { Value: createdAt },
 
  ]
 
);
 
 