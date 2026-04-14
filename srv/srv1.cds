using btp.cap as bd from '../db/db' ;

service srv1 {
    @odata.draft.enabled
    entity Employee as select from bd.Employee;
    entity Department as select from bd.Department;
}

annotate srv1.Employee with @(
    UI: {

        LineItem : [
            {
                $Type : 'UI.DataField',
                Value : Name
            },
            {
                $Type : 'UI.DataField',
                Value : EMAIL_ID
            },
            {
                $Type : 'UI.DataField',
                Value : Department
            }
        ],
        FieldGroup #BasicData : {
            $Type : 'UI.FieldGroupType',
            Data : [
                {
                    $Type : 'UI.DataField',
                    Value : Name,
                    Label : 'Name'
                },
                {
                    $Type : 'UI.DataField',
                    Value : Email_ID,
                    Label : 'Email ID'
                },
                {
                    $Type : 'UI.DataField',
                    Value : Department,
                    Label : 'Department'
                }
            ]
        },
        FieldGroup #AdditionalInfo : {
  $Type : 'UI.FieldGroupType',
  Data : [
    { $Type : 'UI.DataField', Value : createdBy,  Label : 'Created By' },
    { $Type : 'UI.DataField', Value : createdAt,  Label : 'Created On' },
    { $Type : 'UI.DataField', Value : modifiedBy, Label : 'Modified By' },
    { $Type : 'UI.DataField', Value : modifiedAt, Label : 'Modified On' }
  ]
},

        Facets : [
            {
                $Type : 'UI.ReferenceFacet',
                Label : 'Basic Data',
                Target: '@UI.FieldGroup#BasicData',
               ID    : 'BasicDataFacet',
            },
            {
                $Type : 'UI.ReferenceFacet',
                Target : '@UI.FieldGroup#AdditionalInfo',
                Label : 'Additional Info',
                ID : 'idAdditionalData'
            }
        ]

    }
);
    