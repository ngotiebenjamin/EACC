pageextension 52203430 "Human Resources Setup Ext" extends "Human Resources Setup"
{
    layout
    {
        // modify("Employee Nos.")
        // {
        //     Visible = false;
        // }
        // modify(Numbering)
        // {
        //     Caption = 'General';
        // }

        addafter("Automatically Create Resource")
        {
            field("Default Country"; Rec."Default Country")
            {
                ApplicationArea = All;
            }
            field("Retirement Age"; Rec."Retirement Age")
            {
                ApplicationArea = All;
            }
            field("PWD Retirement Age"; Rec."PWD Retirement Age")
            {
                ApplicationArea = All;
            }
            field("Working Hours in a Day"; Rec."Working Hours in a Day")
            {
                ApplicationArea = All;
            }

            field("Contract Exp. Not. Period"; Rec."Contract Exp. Not. Period")
            {
                ApplicationArea = All;
            }

            field("Appraisal Notification Period"; Rec."Appraisal Notification Period")
            {
                ApplicationArea = All;
            }
            field("Training Need"; Rec."Training Needs Nos.")
            {
                ApplicationArea = All;
            }
            field("Trainers Nos"; Rec."Trainers Nos")
            {
                ApplicationArea = All;
            }
            field("Maximum No. of Trainings"; Rec."Maximum No. of Trainings")
            {
                ApplicationArea = All;
            }
            field("Training Plan Nos"; Rec."Training Plan Nos")
            {
                ApplicationArea = All;
            }

            field("Training Notification"; Rec."Training Notification")
            {
                ApplicationArea = All;
            }
            field("Work Start Time"; Rec."Work Start Time")
            {
                ApplicationArea = all;
            }
            field("Work End Time"; Rec."Work End Time")
            {
                ApplicationArea = all;
            }
            field("Maximum Overtime Hours"; Rec."Maximum Overtime Hours")
            {
                ApplicationArea = all;
            }
            field("KRA Percentage"; Rec."KRA Percentage")
            {
                ApplicationArea = all;
            }
            field("Competencies Percentage"; Rec."Competencies Percentage")
            {
                ApplicationArea = all;
            }
            field("One Point Eligibility"; Rec."One Point Eligibility")
            {
                ApplicationArea = all;
            }
            field("Sup One Target Setting Period"; Rec."Sup One Target Setting Period")
            {
                ApplicationArea = All;
            }
            field("Sup Two Target Setting Period"; Rec."Sup Two Target Setting Period")
            {
                ApplicationArea = All;
            }
            field("Sup One Appraisal Period"; Rec."Sup One Appraisal Period")
            {
                ApplicationArea = All;
            }
            field("Sup Two Appraisal Period"; Rec."Sup Two Appraisal Period")
            {
                ApplicationArea = All;
            }
            field("Employee Agreement Period"; Rec."Employee Agreement Period")
            {
                ApplicationArea = All;
            }
            field("Dependant Age Limit"; Rec."Dependant Age Limit")
            {
                ApplicationArea = all;
            }
            field("Maximum S Advance Applications"; Rec."Maximum S Advance Applications") { ApplicationArea = all; }
            field("Disciplinary Committee"; Rec."Disciplinary Committee")
            {
                ApplicationArea = All;
            }
            field("Disciplinary HRO"; Rec."Disciplinary HRO")
            {
                ApplicationArea = All;
            }
            Field("Leave HRO"; Rec."Leave HRO")
            {
                ApplicationArea = All;
            }
            field("Recruitment HRO"; Rec."Recruitment HRO")
            {
                ApplicationArea = All;
            }
            field(HRO; Rec.HRO) { ApplicationArea = all; }
            field(HRM; Rec.HRM) { ApplicationArea = all; }
            field(HOH; Rec.HOH) { ApplicationArea = all; }
            field("Cut off Date S Advance"; Rec."Cut off Date S Advance") { ApplicationArea = all; }
            field("HR E-Mail"; Rec."HR E-Mail") { ApplicationArea = all; }
            field("Executive Position"; Rec."Executive Position")

            {
                ApplicationArea = All;
            }
            field("Board Position"; Rec."Board Position")
            {
                ApplicationArea = All;
            }
        }
        addbefore("Numbering")
        {
            group(Recruitment)
            {
                field("Maximum Recruitment Age"; Rec."Maximum Recruitment Age")
                {
                    ApplicationArea = All;
                }
            }
            group(Payroll)
            {
                field("Payroll Rounding Type"; Rec."Payroll Rounding Type")
                {
                    ApplicationArea = All;
                }
                field("Payroll Rounding Precision"; Rec."Payroll Rounding Precision")
                {
                    ApplicationArea = All;
                }
                field("Maximum Commissioner Sittings"; Rec."Maximum Commissioner Sittings")
                {
                    ApplicationArea = All;
                }
            }
            group(Training)
            {
                field("Training HRO"; Rec."Training HRO")
                {
                    ApplicationArea = All;
                }
                field("HR Advisory Committee"; Rec."HR Advisory Committee")
                {
                    Caption = 'Human Resource Advisory Committee';
                    ApplicationArea = All;
                }

            }
        }
        addafter(Numbering)
        {
            group("&Numbering")
            {
                field("&Employee Nos."; Rec."Employee Nos.")
                {
                    ApplicationArea = All;
                }
                field("Change Request Nos."; Rec."Change Request Nos.")
                {
                    ApplicationArea = All;
                }
                field("Overtime Nos."; Rec."Overtime Nos.")
                {
                    ApplicationArea = All;
                }
                field("Appraisal Nos"; Rec."Appraisal Nos")
                {
                    ApplicationArea = All;
                }
                field("Disciplinary Nos."; Rec."Disciplinary Cases Nos")
                {
                    ApplicationArea = All;
                }
                field("Job Nos"; Rec."Job Nos")
                {
                    ApplicationArea = All;
                }
                field("Job Requisition Nos"; Rec."Job Requisition Nos")
                {
                    ApplicationArea = All;
                }
                field("Interview Nos"; Rec."Interview Nos")
                {
                    ApplicationArea = All;
                }
                field("Interview Committee Nos"; Rec."Interview Committee Nos")
                {
                    ApplicationArea = All;
                }
                field("Exit Nos"; Rec."Exit Nos")
                {
                    ApplicationArea = All;
                }
                field("Profile Nos"; Rec."Profile Nos") { ApplicationArea = All; }

                field("Probation Notifications"; Rec."Probation Notifications")
                {
                    ApplicationArea = All;
                }
                field("Document Upload Nos."; Rec."Document Upload Nos.")
                {
                    ApplicationArea = All;
                }
                field("Job ID Nos"; Rec."Job Nos")
                {
                    ApplicationArea = All;
                }
                field("Employee Requisition Nos."; Rec."Job Requisition Nos")
                {
                    ApplicationArea = All;
                }
                field("Job Application Nos"; Rec."Job Application Nos")
                {
                    ApplicationArea = All;
                }
                field("Induction Nos"; Rec."Employee Induction Nos.")
                {
                    ApplicationArea = All;
                }
                field("Succession Planning Nos."; Rec."Succession Nos.")
                {
                    ApplicationArea = All;
                }
                field("Salary Advance Nos."; Rec."Salary Advance Nos.")
                {
                    ApplicationArea = All;
                }
                field("Car Loan Nos"; Rec."Car Loan Nos")
                {
                    ApplicationArea = All;
                }
                field("Mortgage Application Nos"; Rec."Mortgage Application Nos")
                {
                    ApplicationArea = All;
                }
                FIELD("Staff Board Allowance Nos"; Rec."Staff Board Allowance Nos")
                {
                    ApplicationArea = All;
                }
                //field("Expertriate Nos."; Rec."Expertriate Nos.") { ApplicationArea = all; }
                field("New Employee Nos."; Rec."New Employee Nos.") { ApplicationArea = all; }
                field("Seconded Nos."; Rec."Seconded Nos.") { ApplicationArea = all; }
                field("Part Time Employee Nos."; Rec."Part Time Employee Nos.") { ApplicationArea = all; }
                field("Exit Form Nos."; Rec."Exit Form Nos.") { ApplicationArea = all; }
                field("Grievances Nos"; Rec."Grievances Nos") { ApplicationArea = all; }
                field("Group Training Nos."; Rec."Group Training Nos.") { ApplicationArea = all; }
                field("Academic Training Nos."; Rec."Academic Training Nos.") { ApplicationArea = all; }
                field("Program wide Training Nos."; Rec."Program wide Training Nos.") { ApplicationArea = all; }
                field("Succession Nos."; Rec."Succession Nos.") { ApplicationArea = all; }
                field("Shortlist  Nos."; Rec."Shortlist  Nos.") { ApplicationArea = all; }
                field("Quiz Nos."; Rec."Quiz Nos.") { ApplicationArea = all; }
                field("Mail Nos."; Rec."Mail Nos.") { ApplicationArea = all; }
                field("Training Application Nos"; Rec."Training Application Nos") { ApplicationArea = all; }
                field("Training Evaluation Nos"; Rec."Training Evaluation Nos") { ApplicationArea = all; }
                field("Training Need Nos"; Rec."Training Need Nos") { ApplicationArea = all; }
                field("Committee Nos"; Rec."Committee Nos") { ApplicationArea = all; }
            }
        }
    }
    actions
    {
        addafter("Employee Statistics Groups")
        {
            group(DataCleanUp)
            {
                
                action(RemoveLeaveApplications)
                {
                    ApplicationArea = all;
                    Caption = 'Leave Applications';
                    trigger OnAction()
                    var
                        ApprovalEntry: Record "leave Application";
                    begin
                        ApprovalEntry.Reset();
                        if ApprovalEntry.FindSet() then begin
                            ApprovalEntry.DeleteAll();
                        end;
                    end;
                }
                action(RemoveLeaveRecall)
                {
                    ApplicationArea = all;
                    Caption = 'Leave Recall';
                    trigger OnAction()
                    var
                        ApprovalEntry: Record "leave Recall";
                    begin
                        ApprovalEntry.Reset();
                        if ApprovalEntry.FindSet() then begin
                            ApprovalEntry.DeleteAll();
                        end;
                    end;
                }
                action(RemoveApprovalEntries)
                {
                    ApplicationArea = all;
                    Caption = 'Approval Entries';
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    trigger OnAction()
                    var
                        ApprovalEntry: Record "Approval Entry";
                    begin
                        ApprovalEntry.Reset();
                        if ApprovalEntry.FindSet() then begin
                            ApprovalEntry.DeleteAll();
                        end;
                    end;
                }
                action(RemoveLeaveEntries)
                {
                    ApplicationArea = all;
                    Caption = 'Leave Entries';
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    trigger OnAction()
                    var
                        ApprovalEntry: Record "Leave Ledger Entries";
                    begin
                        ApprovalEntry.Reset();
                        if ApprovalEntry.FindSet() then begin
                            ApprovalEntry.DeleteAll();
                        end;
                    end;
                }
            }
        }

    }
}

