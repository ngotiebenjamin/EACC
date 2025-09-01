table 52203468 "Dependants Work Permit"
{

    fields
    {
        field(1; "Dependant Name"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Dependant Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(3; "Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Employee No"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(5; Nationality; Code[30])
        {
            DataClassification = CustomerContent;
            TableRelation = "Country/Region";
        }
        field(6; "Permit No"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(7; "File No"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Effective Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(9; "Expiry Date"; Date)
        {
            CalcFormula = lookup("Work Permits"."Expiry Date" WHERE("Employee No" = FIELD("Employee No"),
                                                                  "Permit Status" = CONST(Active)));
            FieldClass = FlowField;
        }
        field(10; "Renewal Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(11; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Active,Expired,Renewed';
            OptionMembers = Active,Expired,Renewed;
        }
        field(12; "Date of Issue"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                // IF ("Date of Issue"=0D) AND ("Expiry Date"=0D) THEN
                //  EXIT;

                // IF "Date of Issue">"Expiry Date" THEN
                //  ERROR('Date of issue cannot be higher than expiry date');
            end;
        }
        field(13; "Permit Type"; Text[70])
        {
            DataClassification = CustomerContent;
            TableRelation = "Work Permit Types";
        }
        field(14; "Passport Number"; Code[15])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Dependant Name", "Dependant Line No", "Line No", "Employee No")
        {
        }
    }

    fieldgroups
    {
    }
}

