page 52203730 "New Emp. Appraisal Card"
{
    DeleteAllowed = false;
    InsertAllowed = true;
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Appraisal Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = true;
                field("Appraisal No"; Rec."Appraisal No")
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
                field("Job Title"; Rec."Job Title")
                {
                    Applicationarea = all;
                }
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                    Applicationarea = all;
                }
                field("Appraisal Start Date"; Rec."Appraisal Start Date")
                {
                    Applicationarea = all;
                }
                field("Created By"; Rec."Created By")
                {
                    Applicationarea = all;
                }
                field("Supervisor User Id"; Rec."Supervisor User Id")
                {
                    Applicationarea = all;
                }
                field("Employee User Id"; Rec."Employee User Id")
                {
                    Applicationarea = all;
                }
                field("Supervisor No"; Rec."Supervisor No")
                {
                    Applicationarea = all;
                }
                field("Hr UserId"; Rec."Hr UserId")
                {
                    Applicationarea = all;
                }
                field("New Emp. App. Status"; Rec."New Emp. App. Status")
                {
                    Applicationarea = all;
                }
                field("Action Taken"; Rec."Action Taken")
                {
                    Applicationarea = all;
                }
                field("Probation Extended"; Rec."Probation Extended")
                {
                    Applicationarea = all;
                }
            }
            part(Control14; "New Employee App. Objectives")
            {
                SubPageLink = "Appraisal No" = FIELD("Appraisal No"),
                              "Employee No" = FIELD("Employee No");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Submit for Approval")
            {
                Image = SendTo;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    // IF CONFIRM('Do you Want to Submit the Appraisal for Approval?') THEN
                    // AppraisalManagement.SubmitAppraisal(Rec);
                end;
            }
        }
    }
}

