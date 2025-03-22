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
            DataClassification = ToBeClassified;
        }

    }
}