table 52203478 "Email Entries"
{

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(2; Recepient; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(3; Subject; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(4; Body; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Date to Send"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(6; Regards; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(7; CC; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(8; Sent; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(9; "Sender Name"; Text[230])
        {
            DataClassification = CustomerContent;
        }
        field(10; "Sender Address"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(11; "Date Sent"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(12; "Time Sent"; Time)
        {
            DataClassification = CustomerContent;
        }
        field(13; "Email Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ',PV,Budget,Imprest,Approval,Medical Balance Notice,Appraisal';
            OptionMembers = ,PV,Budget,Imprest,Approval,"Medical Balance Notice",Appraisal;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
        }
    }

    fieldgroups
    {
    }
}

