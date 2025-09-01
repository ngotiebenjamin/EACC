table 52203456 "Competence Behaviour"
{

    fields
    {
        field(1; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(2; Category; Text[100])
        {

            trigger OnLookup()
            begin
                CompetenceCategories.Reset();
                if PAGE.RunModal(PAGE::"Competence Categories", CompetenceCategories) = ACTION::LookupOK then begin
                    Category := CompetenceCategories.Category;
                    "Staff Category" := CompetenceCategories."Staff Category";
                end;
            end;
        }
        field(3; Behaviour; Text[100])
        {
        }
        field(4; "Behaviour Description"; Text[250])
        {
        }
        field(5; Weigths; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Staff Category"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Both,Staff,Managers';
            OptionMembers = Both,Staff,Managers;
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

    var
        CompetenceCategories: Record "Competence Categories";
}

