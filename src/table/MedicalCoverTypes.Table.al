table 52203629 "Medical Cover Types"
{
    DrillDownPageID = "Medical Types Setup";
    LookupPageID = "Medical Types Setup";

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
        field(6; Gender; Option)
        {
            OptionCaption = 'Both,Male,Female';
            OptionMembers = Both,Male,Female;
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
        field(20; "Annual Amount"; Decimal)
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
            OptionCaption = ' ,Compasionate,Sick,Partenity,Martenity';
            OptionMembers = " ",Compasionate,Sick,Partenity,Martenity;
        }
        field(25; "Max Applicable Days"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(26; Type; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Inpatient,OutPatient';
            OptionMembers = " ",Inpatient,OutPatient;
        }
        field(27; "Notify on Balance"; Decimal)
        {
            DataClassification = CustomerContent;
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

