page 52203618 "HR Setup"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    RefreshOnActivate = false;
    SourceTable = "HR Setup";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Default Leave Posting Template"; Rec."Default Leave Posting Template")
                {
                    Applicationarea = all;
                }
                field("Positive Leave Posting Batch"; Rec."Positive Leave Posting Batch")
                {
                    Applicationarea = all;
                }
                field("Negative Leave Posting Batch"; Rec."Negative Leave Posting Batch")
                {
                    Applicationarea = all;
                }
            }
            group(Numbering)
            {
                Caption = 'Numbering';
                field("Job ID Nos"; Rec."Job ID Nos")
                {
                    Applicationarea = all;
                }
                field("Employee Requisition Nos."; Rec."Employee Requisition Nos.")
                {
                    Applicationarea = all;
                }
                field("Job Application Nos"; Rec."Job Application Nos")
                {
                    Applicationarea = all;
                }
                field("Induction Nos"; Rec."Induction Nos")
                {
                    Applicationarea = all;
                }
                field("Employee Nos."; Rec."Employee Nos.")
                {
                    Applicationarea = all;
                }
                field("Leave Application Nos."; Rec."Leave Application Nos.")
                {
                    Applicationarea = all;
                }
                field("Leave Reimbursment Nos."; Rec."Leave Reimbursment Nos.")
                {
                    Applicationarea = all;
                }
                field("Leave Planner Nos."; Rec."Leave Planner Nos.")
                {
                    Applicationarea = all;
                }
                field("Traning Needs Nos."; Rec."Traning Needs Nos.")
                {
                    Applicationarea = all;
                }
                field("Training Application Nos."; Rec."Training Application Nos.")
                {
                    Applicationarea = all;
                }
                field("Interns Req. Nos"; Rec."Interns Req. Nos")
                {
                    Applicationarea = all;
                }
                field("Disciplinary Cases Nos."; Rec."Disciplinary Cases Nos.")
                {
                    Applicationarea = all;
                }
                field("Employee Transfer Nos."; Rec."Employee Transfer Nos.")
                {
                    Applicationarea = all;
                }
                field("Employee Promotion No."; Rec."Employee Promotion No.")
                {
                    Applicationarea = all;
                }
                field("Exit Interview Nos"; Rec."Exit Interview Nos")
                {
                    Applicationarea = all;
                }
                field("Appraisal Nos"; Rec."Appraisal Nos")
                {
                    Applicationarea = all;
                }
                field("Company Activities"; Rec."Company Activities")
                {
                    Applicationarea = all;
                }
                field("Employee Asset Transfer No."; Rec."Employee Asset Transfer No.")
                {
                    Applicationarea = all;
                }
                field("Transport Req Nos"; Rec."Transport Req Nos")
                {
                    Applicationarea = all;
                }
                field("Transport Allocation Nos."; Rec."Transport Allocation Nos.")
                {
                    Applicationarea = all;
                }
                field("Succession Planning Nos."; Rec."Succession Planning Nos.")
                {
                    Applicationarea = all;
                }
                field("Medical Claims Nos"; Rec."Medical Claims Nos")
                {
                    Applicationarea = all;
                }
                field("Overtime Req Nos."; Rec."Overtime Req Nos.")
                {
                    Applicationarea = all;
                }
                field("Incident Nos."; Rec."Incident Nos.")
                {
                    Applicationarea = all;
                }
                field("Investigation Nos."; Rec."Investigation Nos.")
                {
                    Applicationarea = all;
                }
                field("Employee Confirmation No."; Rec."Employee Confirmation No.")
                {
                    Applicationarea = all;
                }
                field("PR Deduction Nos."; Rec."PR Deduction Nos.")
                {
                    Applicationarea = all;
                }
                field("PR Allowances Nos."; Rec."PR Allowances Nos.")
                {
                    Applicationarea = all;
                }
                field("Base Calendar"; Rec."Base Calendar")
                {
                    Applicationarea = all;
                }
                field("Salary Advance Nos."; Rec."Salary Advance Nos.")
                {
                    Applicationarea = all;
                }
                field(test; Rec.test)
                {
                    Applicationarea = all;
                }
                field("Back To Office Nos"; Rec."Back To Office Nos")
                {
                    Applicationarea = all;
                }
                field("Main Leave Planner No"; Rec."Main Leave Planner No")
                {
                    Applicationarea = all;
                }
            }
            group(Control16)
            {
                ShowCaption = false;
                field("Appraisal Method"; Rec."Appraisal Method")
                {
                    Applicationarea = all;
                }
                field("Appraisal Template"; Rec."Appraisal Template")
                {
                    Applicationarea = all;
                }
                field("Appraisal Batch"; Rec."Appraisal Batch")
                {
                    Applicationarea = all;
                }
                field("Appraisal Posting Period[FROM]"; Rec."Appraisal Posting Period[FROM]")
                {
                    Applicationarea = all;
                }
                field("Appraisal Posting Period[TO]"; Rec."Appraisal Posting Period[TO]")
                {
                    Applicationarea = all;
                }
                field("Target Setting Month"; Rec."Target Setting Month")
                {
                    Applicationarea = all;
                }
                field("Max Appraisal Rating"; Rec."Max Appraisal Rating")
                {
                    Applicationarea = all;
                }
                field("Appraisal Interval"; Rec."Appraisal Interval")
                {
                    Applicationarea = all;
                }
                field("Imprest Limits"; Rec."Imprest Limits")
                {
                    Applicationarea = all;
                }
            }
            group(Control35)
            {
                ShowCaption = false;
                field("Payslip Message"; Rec."Payslip Message")
                {
                    ColumnSpan = 2;
                    RowSpan = 4;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
    end;
}

