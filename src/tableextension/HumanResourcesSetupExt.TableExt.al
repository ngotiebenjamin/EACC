tableextension 52203432 "Human Resources Setup Ext" extends "Human Resources Setup"
{

    fields
    {
        field(500065; "Retirement Age"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(500066; "Working Hours in a Day"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(500067; "Overtime Nos."; Code[30])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500068; "Appraisal Nos"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500069; "Appraisal Journal Template"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(500070; "Appraisal Journal Batch"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(500071; "Disciplinary Cases Nos"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(500072; "Job Application Nos"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500073; "Job Nos"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500074; "Job Requisition Nos"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500075; "Trainers Nos"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500076; "Training Application Nos"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500077; "Interview Nos"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500078; "Exit Nos"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500079; "Contract Exp. Not. Period"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(500080; "Appraisal Notification Period"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(500081; "Training Plan Nos"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500082; "Maximum No. of Trainings"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(500083; "Training Notification"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(500084; "Web Client Link"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(500085; "Probation Notifications"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(500086; "Delete Apps Period"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(500087; "Document Upload Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500088; "Imprest Limits"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(500089; "Profile Nos"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        field(500090; "Grievances Nos"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500091; "Change Request Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500092; "Expertriate Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500093; "Part Time Employee Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500094; "Seconded Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500095; "Dependant Age Limit"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(500096; "Exit Form Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500097; "New Employee Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500098; "Work Start Time"; Time)
        {
            DataClassification = CustomerContent;
        }
        field(500099; "Work End Time"; Time)
        {
            DataClassification = CustomerContent;
        }
        field(500100; "Maximum Overtime Hours"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(500101; "Leave Reimbursement Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500102; "One Point Eligibility"; Text[70])
        {
            DataClassification = CustomerContent;

            trigger OnLookup()
            begin
                AppraisalRatings.Reset();
                if PAGE.RunModal(PAGE::"Appraisal Ratings", AppraisalRatings) = ACTION::LookupOK then
                    "One Point Eligibility" := AppraisalRatings.Rating;
            end;
        }
        field(500103; "One Point Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500104; "KRA Percentage"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(500105; "Competencies Percentage"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(500106; "Maximum S Advance Applications"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(500107; "Cut off Date S Advance"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(500108; "Employee Induction Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500109; "Training Need Nos"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500110; "Group Training Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500111; "Academic Training Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500112; "Program wide Training Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500113; HRO; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee;

            trigger OnValidate()
            var
                TrainingApplication: Record "Training Application";
            begin
                if Rec.HRO <> '' then begin
                    TrainingApplication.Reset();
                    TrainingApplication.SetRange("Employee No", HRO);
                    TrainingApplication.SetFilter(Status, '<>%1', TrainingApplication.Status::Closed);
                    if TrainingApplication.FindSet then begin
                        repeat
                            TrainingApplication.Validate("HRO No", Rec.HRO);
                            TrainingApplication.Modify;
                        until TrainingApplication.Next = 0;
                    end;
                end;
            end;
        }
        field(500114; "Succession Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500115; "Shortlist  Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500116; "Succession Period"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(500117; "Succession Evaluation Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500118; HRM; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";
        }
        field(500119; HOH; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";
        }
        field(500120; "Head of Finance"; Code[20])
        {
            DataClassification = CustomerContent;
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
        field(500121; "Executive Director"; Code[20])
        {
            DataClassification = CustomerContent;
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
                        EmployeeInductionHeader."CEO Emp No" := "Executive Director";
                        EmployeeInductionHeader.Modify;
                    until EmployeeInductionHeader.Next = 0;
                end;
            end;
        }
        field(500122; "Head of Operations"; Code[20])
        {
            DataClassification = CustomerContent;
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
            DataClassification = CustomerContent;
        }
        field(500124; "Quiz Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500125; "Mail Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500126; "Salary Advance Nos."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;

        }
        field(500127; "Training Needs Nos."; code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "No. Series".Code;
        }
        field(500128; "Interview Committee Nos"; Code[20])
        {
             TableRelation = "No. Series".Code;
        }
        field(500129; "Head of Facilities"; Code[20])
        {
            TableRelation = Employee."No.";
        }
       
    }
    var
        AppraisalRatings: Record "Appraisal Ratings";
}

