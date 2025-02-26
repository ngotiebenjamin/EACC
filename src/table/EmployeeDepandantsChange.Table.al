table 52203495 "Employee Depandants Change"
{

    fields
    {
        field(1; "Line No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(2; "Employee No."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee;
        }
        field(3; "Full Name"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(5; "ID/Birth Certificate No."; Code[25])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Date of Birth"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Date of Birth" = 0D then begin
                    Age := '';
                end;
                Age := HRDates.DetermineAge("Date of Birth", Today);
                IsSpouse := false;
                Relative.Get(Relationship);
                if Relative.Spouse then
                    IsSpouse := true;
                if "Is Student" or IsSpouse then
                    exit;
                //Error('Age %1 Is Spouse %2', Age, IsSpouse);
                HumanResourcesSetup.Get;
                HumanResourcesSetup.TestField("Dependant Age Limit");
                if CalcDate(HumanResourcesSetup."Dependant Age Limit", "Date of Birth") < Today then
                    Error('This individual is past the dependant age limit');
            end;
        }
        field(7; Age; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(8; Relationship; Code[40])
        {
            DataClassification = CustomerContent;
            TableRelation = Relative.Code;
        }
        field(9; Gender; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Male,Female,Unknown';
            OptionMembers = " ",Male,Female,Unknown;
        }
        field(10; "Is Student"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70000; "Change No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(70001; "Action"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Retain,Remove,New Addition';
            OptionMembers = Retain,Remove,"New Addition";

            trigger OnValidate()
            begin
                if (xRec.Action in [xRec.Action::Retain]) and (not (Rec.Action in [Rec.Action::Remove])) then
                    Error('This change is not permited');
            end;
        }
    }

    keys
    {
        key(Key1; "Line No.", "Employee No.", "Change No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        HRDates: Codeunit "HR Dates";
        HumanResourcesSetup: Record "Human Resources Setup";
        Relative: Record Relative;
        IsSpouse: Boolean;
}

