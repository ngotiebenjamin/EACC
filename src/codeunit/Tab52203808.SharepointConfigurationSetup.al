table 52203808 "Sharepoint Configuration Setup"
{
    Caption = 'Sharepoint Configuration Setup';
    
    
   
    fields
    {
        field(1; "Document Type"; Enum "Attachment Document Type")
        {
            Caption = 'Document Type';
        }
        field(2; "Parent Folder Name"; Text[100])
        {
            Caption = 'Parent Folder Name';
        }
        field(3; "Subfolder Name"; Text[100])
        {
            Caption = 'Subfolder Name';
        }
        field(4;"Parent Folder Id";Text[100])
        {

        }
        field(5;"Subfolder Id";Text[100])
        {

        }
    }
    keys
    {
        key(PK; "Document Type")
        {
            Clustered = true;
        }
    }
}
