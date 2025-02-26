table 52203588 "Job Succession Lines"
{

    fields
    {
        field(1; "Succession No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Employee Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Has Grade"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(5; "Has Qualifications"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(6; "Reporting To Position"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(7; "Service Period Attained"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(8; "Perfomance Rating Attained"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(9; "Has Running Disciplinary"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(10; "Raised Resignation"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(11; "Evaluation Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,Initialized';
            OptionMembers = New,Initialized;
        }
        field(12; Marks; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(13; Recomendation; Text[30])
        {
            DataClassification = CustomerContent;

            trigger OnLookup()
            begin
                SuccessionRecomendations.Reset();
                if PAGE.RunModal(PAGE::"Succession Recomendation", SuccessionRecomendations) = ACTION::LookupOK then
                    Recomendation := SuccessionRecomendations.Recomendation;
            end;
        }
    }

    keys
    {
        key(Key1; "Succession No", "Employee No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        SuccessionRecomendations: Record "Succession Recomendations";
}

