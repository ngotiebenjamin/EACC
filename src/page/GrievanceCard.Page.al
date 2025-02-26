page 52203580 "Grievance Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = Grievances;
    PromotedActionCategories = 'New,Process,Report,Approve,History';

    layout
    {
        area(content)
        {
            group(General)
            {
                field(No; Rec.No)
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
                field("Grievance  Against"; Rec."Grievance  Against")
                {
                    Applicationarea = all;
                }
                field(Name; Rec.Name)
                {
                    Applicationarea = all;
                }
                field("Date of grievance"; Rec."Date of grievance")
                {
                    Applicationarea = all;
                }
                field("Grievance Type"; Rec."Grievance Type")
                {
                    Applicationarea = all;
                }
                field("Grievance Description"; Rec."Grievance Description")
                {
                    Applicationarea = all;
                }
                field("Witness Type"; Rec."Witness Type")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Rejection Comments"; Rec."Rejection Comments")
                {
                    Applicationarea = all;
                }
                field("HRO Emp No"; Rec."HRO Emp No")
                {
                    Applicationarea = all;
                }
                field("HRO Findings"; Rec."HRO Findings")
                {
                    Applicationarea = all;
                }
                field("Complaint Classification"; Rec."Complaint Classification")
                {
                    Applicationarea = all;
                }
                field("Employee Comments"; Rec."Employee Comments")
                {
                    Applicationarea = all;
                }
                field("Severity of grievance"; Rec."Severity of grievance")
                {
                    Applicationarea = all;
                }
                field("HRM Emp No"; Rec."HRM Emp No")
                {
                    Applicationarea = all;
                }
                field("HRM Emp Name"; Rec."HRM Emp Name")
                {
                    Applicationarea = all;
                }
                field("HRM User ID"; Rec."HRM User ID")
                {
                    Applicationarea = all;
                }
                field("HRM Comment"; Rec."HRM Comment")
                {
                    Applicationarea = all;
                }
                field("HRM Rejection Comments"; Rec."HRM Rejection Comments")
                {
                    Applicationarea = all;
                }
                field("HRM Findings"; Rec."HRM Findings")
                {
                    Applicationarea = all;
                }
                field("HOH Findings"; Rec."HOH Findings")
                {
                    Applicationarea = all;
                }
            }
            part("Grievance Witnesses"; "Grievance Witnesses")
            {
                SubPageLink = "Grievance No" = FIELD(No);
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Send To HRM")
            {
                 ApplicationArea = All;
                Promoted =true;
                PromotedCategory = Process;
                Visible =  (Rec.Status = Rec.Status::HRO);
                trigger OnAction()
                begin
                    GrievanceandDisciplinary.IanSendGrievanceToHRM(Rec.No,'');
                end;
            }
            action("Send To HOH")
            {
                ApplicationArea = All;
                Promoted =true;
                PromotedCategory = Process;
                Visible =  (Rec.Status = Rec.Status::HRM);
                trigger OnAction()
                begin
                    GrievanceandDisciplinary.IanSendGrievanceToHOH(Rec.No,'');
                end;
            }
             action("Withdraw Grievance")
            {
                ApplicationArea = All;
                Promoted =true;
                Visible =  (Rec.Status = Rec.Status::HRO);
                PromotedCategory = Process;
                trigger OnAction()
                begin
                    GrievanceandDisciplinary.IanWithdrawGrievance(Rec.No,Rec."Employee Comments",'');
                end;
            }
             action("Accept Grievance Withdrawal ")
            {
                ApplicationArea = All;
                Promoted =true;
                Visible =  (Rec.Status = Rec.Status::HRO);
                PromotedCategory = Process;
                trigger OnAction()
                begin
                    GrievanceandDisciplinary.IanAcceptGrievanceWithdrawal(Rec.No,Rec."HRM Rejection Comments",'');
                end;
            }
            action("Send For Acceptance")
            {
                ApplicationArea = All;
                Visible =  (Rec.Status = Rec.Status::New);
                Promoted =true;
                PromotedCategory = Process;
                trigger OnAction()
                begin
                    GrievanceandDisciplinary.IanSendGrievanceForAcceptance(Rec.No,'');
                end;
            }
            action("Accept Grievance")
            {
                ApplicationArea = All;
                Promoted =true;
                Visible =  (Rec.Status = Rec.Status::HRO);
                PromotedCategory = Process;
                trigger OnAction()
                begin
                    GrievanceandDisciplinary.IanAcceptGrievance(Rec.No);
                end;
            }
             action("Reject Grievance")
            {
                ApplicationArea = All;
                Visible =  (Rec.Status = Rec.Status::HRO);
                Promoted =true;
                PromotedCategory = Process;
                trigger OnAction()
                begin
                    GrievanceandDisciplinary.IanRejectGrievance(Rec.No,Rec."HRM Rejection Comments",'');
                end;
            }
             action("Convert Grievance to Disciplinary")
            {
                ApplicationArea = All;
                Promoted =true;
                Visible =  (Rec.Status = Rec.Status::HOH);
                PromotedCategory = Process;
                trigger OnAction()
                begin
                    GrievanceandDisciplinary.IanConvertGrievanceToDisciplinary(Rec.No);
                end;
            }
              action("Close Grievance")
            {
                ApplicationArea = All;
                Promoted =true;
                PromotedCategory = Process;
                trigger OnAction()
                begin
                    GrievanceandDisciplinary.IanCloseGrievance(Rec.No);
                end;
            }
            
        }
    }
    var
    GrievanceandDisciplinary: Codeunit "Grievance & Disciplinary";
}

