table 52203469 "Detailed Payroll Variance"
{

    fields
    {
        field(1; "Entry No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(2; "Transaction Code"; Code[30])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Transaction Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Employee No."; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Current Period"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Previous Period"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(8; "Previous Amount"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(9; "Current Amount"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(10; Variance; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(11; Percentage; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(12; Nature; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Detailed,Existence';
            OptionMembers = Detailed,Existence;
        }
        field(13; IsInPrevious; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(14; IsnInCurrent; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Entry No")
        {
        }
    }

    fieldgroups
    {
    }
}

