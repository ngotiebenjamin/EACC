table 52203648 "Payroll CBS"
{

    fields
    {
        field(1; "Entry No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(2; Amount; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(3; "Fosa Account"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(4; Currency; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(7; "Loan No"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Deposit Type"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(9; "Transaction Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Loan,Deposit,Share Capital,Net Pay,Loan Interest';
            OptionMembers = " ",Loan,Deposit,"Share Capital","Net Pay","Loan Interest";
        }
        field(10; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Pending,Completed,Failed';
            OptionMembers = Pending,Completed,Failed;
        }
        field(11; Received; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(12; "Date Sent"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(13; Comments; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(14; "Global Dimension 1 Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(15; "Global Dimesnion 2 Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(16; "Bosa Number"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(17; "Gl Account"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(18; "Payroll Period"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(19; "Transaction Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee No", "Transaction Code", "Payroll Period")
        {
        }
    }

    fieldgroups
    {
    }
}

