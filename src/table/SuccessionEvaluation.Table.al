table 52203706 "Succession Evaluation"
{

    fields
    {
        field(1; "Evaluation No"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Succession No"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Employee No"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Employee Name"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(5; Question; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(6; Answer; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(7; "Preferred Answer"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(8; Comment; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(9; Recomendation; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Recomend,Decline';
            OptionMembers = " ",Recomend,Decline;
        }
        field(10; "Candidate Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'In Progress,Submited';
            OptionMembers = "In Progress",Submited;
        }
        field(11; "Evaluator Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'In Progress,Submited';
            OptionMembers = "In progress",Submited;
        }
        field(12; "Maximum Score"; Decimal)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Evaluation No")
        {
        }
    }

    fieldgroups
    {
    }
}

