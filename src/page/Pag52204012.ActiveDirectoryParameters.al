page 52204012 "Active Directory Parameters"
{
    ApplicationArea = All;
    Caption = 'Active Directory Parameters';
    PageType = Card;
    SourceTable = "Active Directory Parameter";
    UsageCategory = Administration;
    
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                
                field("Auth Token"; Rec."Auth Token")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Auth Token field.', Comment = '%';
                }
                field("Domain Name"; Rec."Domain Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Domain Name field.', Comment = '%';
                }
                field("Base Url"; Rec."Base Url")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Base Url field.', Comment = '%';
                }
                field("Product Name"; Rec."Product Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Product Name field.', Comment = '%';
                }
                field("Help Desk E-Mail";Rec."Help Desk E-Mail")    
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
