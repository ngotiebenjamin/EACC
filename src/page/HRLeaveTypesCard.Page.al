page 52203607 "HR Leave Types Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Leave Types";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                    Applicationarea = all;
                }
                field(Description; Rec.Description)
                {
                    Applicationarea = all;
                }
                field(Days; Rec.Days)
                {
                    Applicationarea = all;
                }
                field(Gender; Rec.Gender)
                {
                    Applicationarea = all;
                }
                field("Unlimited Days"; Rec."Unlimited Days")
                {
                    Applicationarea = all;
                }
                field("Inclusive of Non Working Days"; Rec."Inclusive of Non Working Days")
                {
                    Applicationarea = all;
                }
                field("Max Carry Forward Days"; Rec."Max Carry Forward Days")
                {
                    Applicationarea = all;
                }
                field("Is Annual Leave"; Rec."Is Annual Leave")
                {
                    Applicationarea = all;
                }
                field("Carry Forward Allowed"; Rec."Carry Forward Allowed")
                {
                    Applicationarea = all;
                }
                field("Acrue Days"; Rec."Acrue Days")
                {
                    Applicationarea = all;
                }
                field("Leave Day Worth($$)"; Rec."Leave Day Worth($$)")
                {
                    Applicationarea = all;
                }
                field("Special Categorization"; Rec."Special Categorization")
                {
                    Applicationarea = all;
                }
                field("Max Applicable Days"; Rec."Max Applicable Days")
                {
                    Applicationarea = all;
                }
                field("Leave Balance Notification"; Rec."Leave Balance Notification")
                {
                    Applicationarea = all;
                }
                field("Requires Attachment"; Rec."Requires Attachment")
                {
                    Applicationarea = all;
                }
                field("Check Leave Balance"; Rec."Check Leave Balance")
                {
                    Applicationarea = all;
                }
                field("Is Sick Leave"; Rec."Is Sick Leave")
                {
                    Applicationarea = all;
                }
                field("Back Date"; Rec."Back Date")
                {
                    Applicationarea = all;
                }
                field("Days to back date"; Rec."Days to back date")
                {
                    Applicationarea = all;
                }
                field("Minimum Applicable Days"; Rec."Minimum Applicable Days")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Leave Days To Accrue Matrix")
            {
                Enabled = AccrualMatrixVisible;
                Image = DataEntry;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Leave Days To Accrue Matrix";
                RunPageLink = "Leave Type" = FIELD(Code);
            }
            action("Attachements Needed")
            {
                Image = Document;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Leave Type Attachement Names";
                RunPageLink = "Leave Code" = FIELD(Code);
            }
        }
    }

    trigger OnAfterGetRecord()
    begin

        fn_SetVisible;
    end;

    var
        CarryForwardVisible: Boolean;
        AccrualMatrixVisible: Boolean;
        UserSetup: Record "User Setup";

    local procedure fn_SetVisible()
    begin
        //Dann - To hide fields to prevent setup errors and hide uneccessary fields
        CarryForwardVisible := false;
        case rec.Balance of
            Rec.Balance::"Carry Forward":
                begin
                    CarryForwardVisible := true;
                end;
        end;

        AccrualMatrixVisible := false;
        if Rec."Acrue Days" then
            AccrualMatrixVisible := true
    end;
}

