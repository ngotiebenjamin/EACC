table 52203555 "Imprest CBS"
{

    fields
    {
        field(1; "Imprest No"; Code[20])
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
        field(7; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Pending,Completed,Failed';
            OptionMembers = Pending,Completed,Failed;
        }
        field(8; Received; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(9; "Date Sent"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(10; Comments; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(11; "Global Dimension 1 Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(12; "Global Dimesnion 2 Code"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(13; "GL Account"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(14; "Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(15; "Bosa Account"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(16; "Transaction Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Imprest,Petty,Board,Bankers';
            OptionMembers = " ",Imprest,Petty,Board,Bankers;
        }
        field(17; "Member Id"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(18; "Posting Desricption"; Text[50])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Line No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        //"Line No":=+Rec.COUNT+1;
    end;
}

