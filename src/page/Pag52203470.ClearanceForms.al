page 52203470 "Clearance Forms"
{
    CardPageID = "Clearance Form Card";
    DeleteAllowed = true;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Exit Clearance Form";
    SourceTableView = WHERE(Cleared = CONST(false),
                            Status = CONST(Active));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Form No"; Rec."Form No")
                {
                    Applicationarea = all;
                }
                field("Exit No"; Rec."Exit No")
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 3 Code"; Rec."Global Dimension 3 Code")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 4 Code"; Rec."Global Dimension 4 Code")
                {
                    Applicationarea = all;
                }
                field("Action ID"; Rec."Action ID")
                {
                    Applicationarea = all;
                }
                field("Responsible Employee"; Rec."Responsible Employee")
                {
                    Applicationarea = all;
                }
                field("Date of Exit"; Rec."Date of Exit")
                {
                    Applicationarea = all;
                }
                field("Contract End Date"; Rec."Contract End Date")
                {
                    Applicationarea = all;
                }
                field(Cleared; Rec.Cleared)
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
            action("Clearance Summary")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.Reset();
                    Rec.SetRange("Form No", Rec."Form No");
                    if Rec.FindFirst() then
                        REPORT.Run(Report::"Clearance Report", true, false, Rec);
                end;
            }
        }
    }
    trigger OnOpenPage()
    begin
        Rec.CalcFields(Cleared);
    end;
}

