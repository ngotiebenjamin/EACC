table 52203681 "Requisition Questions"
{
    LookupPageId = "Requisition Questions";
    DrillDownPageId = "Requisition Questions";
    fields
    {
        field(1; "Requisition No"; Code[20])
        {
            
        }
        field(2; "Line No"; Integer)
        {
            AutoIncrement = true;
            
        }
        field(3; Question; Text[250])
        {
            
        }
        field(4; Weight; Decimal)
        {
            
        }
        field(5;Category; Text[50])
        {
            Caption = 'Category';
            TableRelation = "Interview Question Category";
        }
    }

    keys
    {
        key(Key1; "Requisition No", "Line No")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(Brick; "Requisition No",  Question, Weight, Category)
        {
            Caption = 'Brick';
        }
        fieldgroup(Dropdown; "Requisition No", Question, Weight, Category)
        {
            Caption = 'Dropdown';
        }
    }
}

