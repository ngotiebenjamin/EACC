page 52203695 "Leave Types Setup"
{
    // =====================================================================
    // TechnoBrain Pvt Ltd.
    // =====================================================================
    // Component   Version  Date       User
    // =====================================================================
    // LM         1.0      17/08/2016  VKP
    //                      - Intial Version
    // =====================================================================

    CardPageID = "HR Leave Types Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Leave Types";

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = all;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = all;
                }
                field(Days; Rec.Days)
                {
                    ApplicationArea = all;
                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = all;
                }
                field("Acrue Days"; Rec."Acrue Days")
                {
                    ApplicationArea = all;
                }
                field("Requires Attachment"; Rec."Requires Attachment")
                {
                    ApplicationArea = all;
                }
                field("Is Sick Leave"; Rec."Is Sick Leave")
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }

    var
        UserSetup: Record "User Setup";
        Employee: Record Employee;
        Text000: Label 'You do not have required permissions to access this Page.';
}

