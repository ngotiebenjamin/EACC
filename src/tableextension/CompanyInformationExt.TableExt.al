tableextension 52203425 "Company Information Ext" extends "Company Information"
{
    fields
    {
        field(70000; "NITA No."; Code[50])
        {
        }
        field(70001; Location; Text[250])
        {
        }
        field(70002; "Company Watermark"; Blob)
        {

        }
        field(70003; Motto; Text[200])
        {
            
        }
        field(70004;Abbreviation; Text[50])
        {
           
        }
        field(7005;Mission; Text[200])
        {
            
        }
        field(7006;Vision; Text[200])
        {
            
        }
        field(7007;"Telephone No."; Text[50])
        {
            ExtendedDatatype = PhoneNo;
        }


    }
}