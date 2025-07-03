table 52203820 "Active Directory Parameter"
{
    Caption = 'Active Directory Parameter';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(2; "Auth Token"; Text[100])
        {
            Caption = 'Auth Token';
        }
        field(3; "Domain Name"; Text[20])
        {
            Caption = 'Domain Name';
        }
        field(4; "Product Name"; Text[20])
        {
            Caption = 'Product Name';
        }
        field(5; "Base Url"; Text[80])
        {
            Caption = 'Base Url';
        }
        field(6;"Help Desk E-Mail";Text[100])
        {
            trigger OnValidate()
            var
            MailMgmt: Codeunit "Mail Management";
            begin
                MailMgmt.CheckValidEmailAddress("Help Desk E-Mail");
            end;
        }
    }
    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }
}
