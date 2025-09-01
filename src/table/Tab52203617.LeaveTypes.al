table 52203617 "Leave Types"
{
    DrillDownPageID = "Leave Types Setup";
    LookupPageID = "Leave Types Setup";

    fields
    {
        field(1; "Code"; Code[40])
        {
            NotBlank = true;
        }
        field(2; Description; Text[200])
        {
        }
        field(3; Days; Decimal)
        {
        }
        field(4; "Acrue Days"; Boolean)
        {
        }
        field(5; "Unlimited Days"; Boolean)
        {
        }
        field(6; Gender; Enum "Employee Gender")
        {
        }
        field(7; Balance; Option)
        {
            OptionMembers = Ignore,"Carry Forward","Convert to Cash";
        }
        field(8; "Inclusive of Holidays"; Boolean)
        {
        }
        field(9; "Inclusive of Saturday"; Boolean)
        {
        }
        field(10; "Inclusive of Sunday"; Boolean)
        {
        }
        field(11; "Off/Holidays Days Leave"; Boolean)
        {
        }
        field(12; "Max Carry Forward Days"; Decimal)
        {
        }
        field(13; "Inclusive of Non Working Days"; Boolean)
        {
            trigger OnValidate()
            begin
                if "Inclusive of Non Working Days" then begin
                    "Inclusive of Saturday" := true;
                    "Inclusive of Sunday" := true;
                    "Inclusive of Holidays" := true;
                end else begin
                    "Inclusive of Saturday" := false;
                    "Inclusive of Sunday" := false;
                    "Inclusive of Holidays" := false;
                end;
            end;
        }
        field(14; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(15; "Carry Forward Allowed"; Boolean)
        {
        }
        field(16; "Fixed Days"; Boolean)
        {
        }
        field(17; "Minimum Months"; DateFormula)
        {
            Caption = 'Minimum Months of Service (e.g. 3M)';
        }
        field(18; "Is Annual Leave"; Boolean)
        {

            trigger OnValidate()
            begin
                LeaveTypes.Reset();
                LeaveTypes.SetRange("Is Annual Leave", true);
                if LeaveTypes.FindFirst() then
                    Error('Leave type %1 has already been marked as annual');
            end;
        }
        field(19; Disabled; Boolean)
        {
        }
        field(20; "Days To Accrue"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(21; "Period Length"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(22; "Leave Day Worth($$)"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(23; "Leave Balance Notification"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(24; "Special Categorization"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Compasionate,Sick,Partenity,Martenity,Unpaid,Study,CPD,Compensatory';
            OptionMembers = " ",Compasionate,Sick,Partenity,Martenity,Unpaid,Study,CPD,Compensatory;
        }
        field(25; "Max Applicable Days"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(26; "Requires Attachment"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(27; "Check Leave Balance"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(28; "Is Sick Leave"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(29; "Back Date"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(30; "Days to back date"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(31; "Minimum Applicable Days"; Decimal)
        {
            DataClassification = CustomerContent;
        }
         field(32;"Requires Notice"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(33; "Notice Days"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0;
        }
        field(34;"Days to Require Notice"; Decimal)
        {
            DataClassification = ToBeClassified;
            DecimalPlaces = 0;
        }
    }

    keys
    {
        key(Key1; "Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        LeaveTypes: Record "Leave Types";
}

