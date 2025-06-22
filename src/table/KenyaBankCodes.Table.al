table 52203591 "Kenya Bank Codes"
{
    DrillDownPageID = "Kenya Bank Codes";
    LookupPageID = "Kenya Bank Codes";

    fields
    {
        field(1;"Bank Code";Code[10])
        {

            // trigger OnValidate()
            // begin
            //       if StrLen("Bank Code")<2 then
            //       "Bank Code":='0'+''+"Bank Code";
            // end;
        }
        field(2;"Bank Name";Text[130])
        {
        }
        field(3;Location;Text[30])
        {
        }
    }

    keys
    {
        key(Key1;"Bank Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown;"Bank Code","Bank Name")
        {
        }
    }

    var
        KBABankNames: Record "Kenya Bank Codes";
}

