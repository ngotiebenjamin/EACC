page 52203663 "Job Succession Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Job Succession Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Succession No"; Rec."Succession No")
                {
                    Applicationarea = all;
                }
                field("Succession Calender"; Rec."Succession Calender")
                {
                    Applicationarea = all;
                }
                field("Job Code"; Rec."Job Code")
                {
                    Applicationarea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Applicationarea = all;
                }
                field("Job Purpose"; Rec."Job Purpose")
                {
                    Applicationarea = all;
                }
                field(Grade; Rec.Grade)
                {
                    Applicationarea = all;
                }
                field("Criticality Status"; Rec."Criticality Status")
                {
                    Applicationarea = all;
                }
                field("Job Level"; Rec."Job Level")
                {
                    Applicationarea = all;
                }
            }
            part(Control11; "Job Succession Subform")
            {
                ApplicationArea = all;
                SubPageLink = "Succession No" = FIELD("Succession No");
            }
            part(Control12; "Employees Next in Line")
            {
                ApplicationArea = all;
                SubPageLink = "Succession No" = FIELD("Succession No");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Search Potential Successors")
            {
                Image = MapAccounts;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to run the succession search?') then
                        exit;


                    HrSuccessionPlanning.IanRunThroughEmployees(Rec);
                end;
            }
            action("Calculate Score")
            {
                Image = Calculate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    JobSuccessionLines.Reset();
                    JobSuccessionLines.SetRange("Succession No", Rec."Succession No");
                    if JobSuccessionLines.FindFirst() then begin
                        repeat
                            HrSuccessionPlanning.IanCalculateScores(JobSuccessionLines."Employee No", JobSuccessionLines."Succession No");
                        until JobSuccessionLines.Next = 0;
                    end;

                    Message('Done');
                end;
            }
            action("Suitability Questions")
            {
                Image = Questionaire;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Suitability Questions";
                RunPageLink = "Succession No" = FIELD("Succession No");
            }
            action("Generate Suitability Interview")
            {
                Image = GetSourceDoc;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
            }
        }
    }

    var
        HrSuccessionPlanning: Codeunit "Hr Succession Planning";
        JobSuccessionLines: Record "Job Succession Lines";
}

