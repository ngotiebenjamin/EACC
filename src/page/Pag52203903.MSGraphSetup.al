page 52203903 "MS Graph Setup"
{
    ApplicationArea = All;
    Caption = 'MS Graph Setup';
    PageType = Card;
    SourceTable = "Microsoft Graph Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Type"; Rec."Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Type field.';
                }
                field(Resource; Rec.Resource)
                {
                    ApplicationArea = All;
                }
                field(URL; Rec.URL)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the URL field.';
                }
                field("Tenant ID"; Rec."Tenant ID")
                {
                    ApplicationArea = All;
                }
                field(Host; Rec.Host)
                {
                    ApplicationArea = All;
                }
                field("Redirect URL"; Rec."Redirect URL")
                {
                    ApplicationArea = All;
                }
                field("Client ID"; Rec."Client ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Client ID field.';
                }
                field("Client Secret"; Rec."Client Secret")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Client Secret field.';
                }
                field(Scope; Rec.Scope)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Scope field.';
                }
                field("Sharepoint Site"; Rec."Sharepoint Site")
                {
                    ApplicationArea = All;
                }
                field("Sharepoint Parent ID"; Rec."Sharepoint Parent ID")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(Test)
            {
                ApplicationArea = Basic;
                Promoted =true;
                trigger OnAction()
                var
                    Sharepoint: Codeunit "Sharepoint Integration";
                begin
                    Sharepoint.GetSharepointParentID();
                end;
            }
        }
    }
}



