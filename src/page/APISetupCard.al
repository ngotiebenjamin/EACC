page 52204018 "API Setup Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "API Setup";

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("API Token"; Rec."API Token")
                {
                }
                field("API Url Base"; Rec."API Url Base")
                {
                    ApplicationArea = All;
                    ExtendedDatatype = URL;
                }

            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(TestAPI)
            {
                Caption = 'Test API';
                Image = TestReport;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                trigger OnAction()
                var
                    UserProfile: Codeunit "User Info API Client";
                begin
                    UserProfile.Run();
                end;
            }
            action(GenerateToken)
            {
                Caption = 'Generate Token';
                Image = TestReport;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                trigger OnAction()
                var
                    GuidValue: Guid;
                    Token: Text;
                begin
                    // Generate a GUID-based token for testing
                    GuidValue := CreateGuid();
                    Token := Format(GuidValue).Replace('{', '').Replace('}', ''); // Remove curly braces

                    // Ensure token fits within Text[250]
                    if StrLen(Token) > 250 then
                        Token := CopyStr(Token, 1, 250);

                    Rec."API Token" := Token;
                    Rec."API Url Base" := 'https://********/api'; // From documentation
                    Rec.Modify();
                end;
            }
        }
    }
    trigger OnOpenPage()
    var
        myInt: Integer;
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;

    var
        myInt: Integer;
}