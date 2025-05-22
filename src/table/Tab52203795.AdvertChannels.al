table 52203795 "Advert Channels"
{
    Caption = 'Advert Channels';
    LookupPageId = "Advert Channels";
    DrillDownPageId = "Advert Channels";
    
    fields
    {
        field(1; "Advert No."; Text[50])
        {
            Caption = 'Advert No.';
        }
        field(2; Channel; Text[50])
        {
            Caption = 'Channel';
            TableRelation = Channel;
        }
        field(3;"Channel Name";Text[50])
        {
            Caption = 'Channel Name';
            TableRelation = Channel;
        }
      
        field(4; Amount; Decimal)
        {
            Caption = 'Amount';
        }
         field(5;"Total Cost";Decimal)
        {
            Editable = false;
            Caption = 'Total Cost';
            fieldclass = FlowField;
            CalcFormula = Sum("Advert Channels"."Amount" WHERE("Advert No." = FIELD("Advert No.")));
        }
    }
    keys
    {
        key(PK; "Advert No.",Channel)
        {
            Clustered = true;
        }
    }
}
