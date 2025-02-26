page 52203606 "HR Leave Ledger Entries"
{
    Caption = 'Leave Ledger Entries';
    Editable = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Leave Ledger Entries";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Posting Date"; Rec."Posting Date")
                {
                    Applicationarea = all;
                }
                field(Description; Rec.Description)
                {
                    Applicationarea = all;
                }
                field(Quantity; Rec.Quantity)
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Leave Year Code"; Rec."Leave Year Code")
                {
                    Applicationarea = all;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    Applicationarea = all;
                }
                field("Leave Type"; Rec."Leave Type")
                {
                    Applicationarea = all;
                }
                field("Leave Entry Type"; Rec."Leave Entry Type")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Ent&ry")
            {
                Caption = 'Ent&ry';
                action(Dimensions)
                {
                    Caption = 'Dimensions';
                    RunObject = Page "Dimension Combinations";
                    ShortCutKey = 'Shift+Ctrl+D';
                    Image = StepInto;
                }
            }
        }
        area(Processing)
        {
            action("&Navigate")
            {
                Caption = '&Navigate';
                Image = Navigate;
                trigger OnAction()
                begin
                    Navigate.SetDoc(Rec."Posting Date", Rec."Document No.");
                    Navigate.Run;
                end;
            }
        }
    }

    var
        Navigate: Page Navigate;
}

