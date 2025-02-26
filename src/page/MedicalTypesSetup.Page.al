page 52203708 "Medical Types Setup"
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
    SourceTable = "Medical Cover Types";

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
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
                field("Acrue Days"; Rec."Acrue Days")
                {
                    Applicationarea = all;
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

