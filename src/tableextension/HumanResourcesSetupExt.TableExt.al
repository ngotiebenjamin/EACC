tableextension 52203432 "Human Resources Setup Ext" extends "Human Resources Setup"
{

    fields
    {
        field(500065; "Retirement Age"; DateFormula)
        {
           
        }
        field(500066; "Working Hours in a Day"; Integer)
        {
           
        }
        field(500067; "Overtime Nos."; Code[30])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500068; "Appraisal Nos"; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500069; "Appraisal Journal Template"; Code[50])
        {
           
        }
        field(500070; "Appraisal Journal Batch"; Code[50])
        {
           
        }
        field(500071; "Disciplinary Cases Nos"; Code[20])
        {
           
            TableRelation = "No. Series";
        }
        field(500072; "Job Application Nos"; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500073; "Job Nos"; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500074; "Job Requisition Nos"; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500075; "Trainers Nos"; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500076; "Training Application Nos"; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500077; "Interview Nos"; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500078; "Exit Nos"; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500079; "Contract Exp. Not. Period"; DateFormula)
        {
           
        }
        field(500080; "Appraisal Notification Period"; DateFormula)
        {
           
        }
        field(500081; "Training Plan Nos"; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500082; "Maximum No. of Trainings"; Integer)
        {
           
        }
        field(500083; "Training Notification"; DateFormula)
        {
           
        }
        field(500084; "Web Client Link"; Text[100])
        {
           
        }
        field(500085; "Probation Notifications"; Code[50])
        {
           
        }
        field(500086; "Delete Apps Period"; DateFormula)
        {
           
        }
        field(500087; "Document Upload Nos."; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500088; "Imprest Limits"; Boolean)
        {
           
        }
        field(500089; "Profile Nos"; Code[20])
        {
           
            TableRelation = "No. Series";
        }
        field(500090; "Grievances Nos"; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500091; "Change Request Nos."; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500092; "Expertriate Nos."; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500093; "Part Time Employee Nos."; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500094; "Seconded Nos."; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500095; "Dependant Age Limit"; DateFormula)
        {
           
        }
        field(500096; "Exit Form Nos."; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500097; "New Employee Nos."; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500098; "Work Start Time"; Time)
        {
           
        }
        field(500099; "Work End Time"; Time)
        {
           
        }
        field(500100; "Maximum Overtime Hours"; Decimal)
        {
           
        }
        field(500101; "Leave Reimbursement Nos."; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500102; "One Point Eligibility"; Text[70])
        {
           

            trigger OnLookup()
            begin
                AppraisalRatings.Reset();
                if PAGE.RunModal(PAGE::"Appraisal Ratings", AppraisalRatings) = ACTION::LookupOK then
                    "One Point Eligibility" := AppraisalRatings.Rating;
            end;
        }
        field(500103; "One Point Nos."; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500104; "KRA Percentage"; Decimal)
        {
           
        }
        field(500105; "Competencies Percentage"; Decimal)
        {
           
        }
        field(500106; "Maximum S Advance Applications"; Integer)
        {
           
        }
        field(500107; "Cut off Date S Advance"; Integer)
        {
           
        }
        field(500108; "Employee Induction Nos."; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500109; "Training Need Nos"; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500110; "Group Training Nos."; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500111; "Academic Training Nos."; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500112; "Program wide Training Nos."; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500113; HRO; Code[20])
        {
           
            TableRelation = Employee;

            trigger OnValidate()
            var

            begin
               
            end;
        }
        field(500114; "Succession Nos."; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500115; "Shortlist  Nos."; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500116; "Succession Period"; DateFormula)
        {
           
        }
        field(500117; "Succession Evaluation Nos."; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500118; HRM; Code[20])
        {
           
            TableRelation = Employee."No.";
        }
        field(500119; HOH; Code[20])
        {
           
            TableRelation = Employee."No.";
        }
        field(500120; "Head of Finance"; Code[20])
        {
           
            TableRelation = Employee."No.";

            trigger OnValidate()
            var
                EmployeeInductionHeader: Record "Employee Induction Header";
            begin
                if not Confirm('Do you wish to update ongoing inductions?') then
                    exit;

                EmployeeInductionHeader.Reset();
                EmployeeInductionHeader.SetFilter("Overall Status", '<>%1', EmployeeInductionHeader."Overall Status"::Closed);
                if EmployeeInductionHeader.FindSet then begin
                    repeat
                        EmployeeInductionHeader."HFO Emp No" := "Head of Finance";
                        EmployeeInductionHeader.Modify;
                    until EmployeeInductionHeader.Next = 0;
                end;
            end;
        }
        field(500121; "Executive Officer"; Code[20])
        {
           
            TableRelation = Employee."No.";

            trigger OnValidate()
            var
                EmployeeInductionHeader: Record "Employee Induction Header";
            begin
                if not Confirm('Do you wish to update ongoing inductions?') then
                    exit;

                EmployeeInductionHeader.Reset();
                EmployeeInductionHeader.SetFilter("Overall Status", '<>%1', EmployeeInductionHeader."Overall Status"::Closed);
                if EmployeeInductionHeader.FindSet then begin
                    repeat
                        EmployeeInductionHeader."CEO Emp No" := "Executive Officer";
                        EmployeeInductionHeader.Modify;
                    until EmployeeInductionHeader.Next = 0;
                end;
            end;
        }
        field(500122; "Head of Operations"; Code[20])
        {
           
            TableRelation = Employee."No.";

            trigger OnValidate()
            var
                EmployeeInductionHeader: Record "Employee Induction Header";
            begin
                if not Confirm('Do you wish to update ongoing inductions?') then
                    exit;

                EmployeeInductionHeader.Reset();
                EmployeeInductionHeader.SetFilter("Overall Status", '<>%1', EmployeeInductionHeader."Overall Status"::Closed);
                if EmployeeInductionHeader.FindSet then begin
                    repeat
                        EmployeeInductionHeader."HOO Emp No" := "Head of Operations";
                        EmployeeInductionHeader.Modify;
                    until EmployeeInductionHeader.Next = 0;
                end;
            end;
        }
        field(500123; "Job Advert Period"; DateFormula)
        {
           
        }
        field(500124; "Quiz Nos."; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500125; "Mail Nos."; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500126; "Salary Advance Nos."; Code[20])
        {
           
            TableRelation = "No. Series".Code;

        }
        field(500127; "Training Needs Nos."; code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500128; "Interview Committee Nos"; Code[20])
        {
             TableRelation = "No. Series".Code;
        }
         field(500129; "Payroll Rounding Precision"; Decimal)
        {
        }
        field(500130; "Payroll Rounding Type"; Option)
        {
            OptionMembers = Nearest,Up,Down;
        }
        field(500131; "Training Evaluation Nos"; Code[20])
        {
           
            TableRelation = "No. Series".Code;
        }
        field(500132; "HR E-Mail"; Text[80])
        {
             ExtendedDatatype = EMail;

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
                MailManagement.ValidateEmailAddressField(Rec."HR E-Mail");
            end;
        }
        field(500133;"Committee Nos";Code[20])
        {
            TableRelation = "No. Series".Code;
        }
        field(500134; "Executive Position"; Code[20])
        {
            TableRelation = "HR Jobs"."Job ID";
        }
        field(500135;"Board Position";Code[20])
        {
            TableRelation = "HR Jobs"."Job ID";
        }
        field(500136; "Maximum Recruitment Age"; Integer)
        {
        }
        field(500137;"Default Country";Code[30])
        {
            TableRelation = "Country/Region";
        }
        field(500138;"Car Loan Nos";Code[20])
        {
            TableRelation = "No. Series".Code;
        }
        field(500139;"Mortgage Application Nos";Code[20])
        {
            TableRelation = "No. Series".Code;
        }
        field(500140; "Training HRO"; Code[20])
        {
            TableRelation = Employee."No.";
            trigger OnValidate()
            var
                TrainingApplication: Record "Training Application";
                TrainingNeed: Record "Training Need";
            begin
                IF xRec."Training HRO" <> Rec."Training HRO" then begin
                    TrainingApplication.Reset();
                    TrainingApplication.SetFilter(Status, '<>%1', TrainingApplication.Status::Closed);
                    if TrainingApplication.FindSet then begin
                        repeat
                            TrainingApplication.Validate("HRO No", xRec."Training HRO");
                            TrainingApplication.Modify;
                        until TrainingApplication.Next = 0;
                    end;
                    TrainingNeed.Reset();
                    TrainingNeed.SetRange("Employee No", xRec."Training HRO");
                end;
                TrainingNeed.Reset();
                TrainingNeed.SetFilter(Status, '=%1|=%2', TrainingNeed.Status::New, TrainingNeed.Status::"Pending Approval");
                if TrainingNeed.FindSet then begin
                    repeat
                        TrainingNeed.Validate(HRO, Rec."Training HRO");
                        TrainingNeed.Modify;
                    until TrainingNeed.Next = 0;
                end;

            end;
        }
        field(500141;"HR Advisory Committee";Code[20])
        {
            TableRelation ="Committee Header"."No." where("Approval Status"=const(Approved));
        }
        field(500142;"Disciplinary Committee";Code[20])
        {
            TableRelation ="Committee Header"."No." where("Approval Status"=const(Approved));
        }
        field(500143;"Disciplinary HRO";Code[20])
        {
            TableRelation = Employee."No.";
            trigger OnValidate()
            var
                DisciplinaryMgmt: Codeunit "Disciplinary management";
            begin
                IF xRec."Disciplinary HRO" <> Rec."Disciplinary HRO" then begin
                    DisciplinaryMgmt.UpdateDisciplinaryHRO(Rec."Disciplinary HRO");
                end;
            end;
        }
        field(500144;"Leave HRO";Code[20])
        {
            TableRelation = Employee."No.";
            trigger OnValidate()
            var
                LeaveApplication: Record "Leave Application";
            begin
                IF xRec."Leave HRO" <> Rec."Leave HRO" then begin
                    // LeaveApplication.Reset();
                    // LeaveApplication.SetFilter(Status, '=%1|=%2', LeaveApplication.Status::New, LeaveApplication.Status::"Pending Approval");
                    // if LeaveApplication.FindSet then begin
                    //     repeat
                    //        // LeaveApplication.Validate("HRO No", xRec."Leave HRO");
                    //         LeaveApplication.Modify;
                    //     until LeaveApplication.Next = 0;
                    // end;
                end;
            end;
        }
        FIELD(500145;"Staff Board Allowance Nos";Code[20])
        {
            TableRelation = "No. Series".Code;
        }
        field(500146;"PWD Retirement Age";DateFormula)
        {
           
        }
        field(500147;"Recruitment E-Mail";Text[80])
        {
            ExtendedDatatype = EMail;

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
                MailManagement.ValidateEmailAddressField(Rec."Recruitment E-Mail");
            end;
        }
        field(500149;"Recruitment HRO";Code[20])
        {
            TableRelation = Employee."No.";
        }
        field(500150;"Sup One Target Setting Period"; DateFormula)
        {
           Caption = 'Supervisor One Target Setting Period';
        }
        field(500151;"Sup Two Target Setting Period"; DateFormula)
        {
           Caption = 'Supervisor Two Target Setting Period';
        }
        field(500152;"Sup One Appraisal Period"; DateFormula)
        {
           Caption = 'Supervisor One Appraisal Period';
        }
        field(500153;"Sup Two Appraisal Period"; DateFormula)
        {
           Caption = 'Supervisor Two Appraisal Period';
        }
        field(500154;"Employee Agreement Period"; DateFormula)
        {
           Caption = 'Employee Agreement Period';
        }
        field(500155;"Maximum Commissioner Sittings"; Integer)
        {
           Caption = 'Maximum Commissioner Sittings';
        }
    }
    var
        AppraisalRatings: Record "Appraisal Ratings";
}

