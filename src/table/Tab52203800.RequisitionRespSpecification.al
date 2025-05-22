table 52203800 "Requisition Resp Specification"
{
    Caption = 'Requisition Resp Specification';
    
    
    fields
    {
        field(1;"Requisition No";Code[20])
        {
            
        }
        field(2; "Job Id"; Code[50])
        {
            
        }
        field(3; "Responsibility Line No"; Integer)
        {
            
        }
        field(4; Specification; Text[250])
        {
            
        }
        field(5; "Line No."; Integer)
        {
            AutoIncrement = true;
            
        }
    }

    keys
    {
        key(Key1; "Requisition No", "Responsibility Line No", "Line No.")
        {
        }
    }

    fieldgroups
    {
    }
}

