table 52203488 "Employee Beneficiaries Change"
{

    fields
    {
        field(1; "No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(2; "Employee No."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee;
        }
        field(3; "Full Names"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(6; "ID/Birth Certificate No."; Code[25])
        {
            DataClassification = CustomerContent;
        }
        field(7; "Date of Birth"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Date of Birth" = 0D then begin
                    Age := '';
                    exit;
                end;

                Age := HRDates.DetermineAge("Date of Birth", Today);

            end;
        }
        field(8; "Phone No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(9; "Email Address"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(10; Entitlement; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(11; Relationship; Code[40])
        {
            DataClassification = CustomerContent;
            TableRelation = Relative;
        }
        field(12; Gender; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Male,Female,Unknown';
            OptionMembers = " ",Male,Female,Unknown;
        }
        field(13; Beneficiary; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(14; Percentage; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(15; Comments; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(16; Age; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(17; Type; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Adult,Minor';
            OptionMembers = Adult,Minor;
        }
        field(70000; "Change No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(70001; "Action"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Retain,Remove,New Addition,Modify Allocation';
            OptionMembers = Retain,Remove,"New Addition","Modify Allocation";
        }
        field(70002; "New Allocation"; Decimal)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "No.", "Employee No.", "Change No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        HRDates: Codeunit "HR Dates";
}

