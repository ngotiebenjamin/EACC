table 52203772 "Training Evaluation"
{
    Caption = 'Training Evaluation';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "Training Application No."; Code[20])
        {
            Caption = 'Training Application No.';
            TableRelation = "Training Application"."Application No";
            trigger OnValidate()
            var
            TrainingApplication: Record "Training Application";
            begin
                if "Training Application No." <> '' then begin
                    if TrainingApplication.Get("Training Application No.") then begin
                        Rec."Training Title" := TrainingApplication."Training Title";
                        Rec."Training Objective" := TrainingApplication."Training Objective";
                        Rec."Training Need" := TrainingApplication."Training Need Description";
                        Rec."Start Date" := TrainingApplication."Start Date";
                        Rec."End Date" := TrainingApplication."End Date";
                        Rec.Validate("Employee No.",TrainingApplication."Employee No");
                    end;
                end;
            end;
        }
        field(3; "Training Title"; Text[200])
        {
            Caption = 'Training Title';
        }
        field(4; "Training Objective"; Text[250])
        {
            Caption = 'Training Objective';
        }
        field(5; "Training Need"; Text[250])
        {
            Caption = 'Training Need';
        }
        field(6; Attended; Boolean)
        {
            Caption = 'Attended';
        }
        field(7; "Reason for Not Attending"; Text[200])
        {
            Caption = 'Reason for Not Attending';
        }
        field(8; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            TableRelation = Employee;
            trigger OnValidate()
            var
                EmployeeRec: Record Employee;
            begin
                IF EmployeeRec.Get("Employee No.") THEN BEGIN
                    Rec."Employee Name" := EmployeeRec.FullName();
                END ELSE BEGIN
                    Rec."Employee Name" := '';
                END;
            end;
        }
        field(9; "Start Date"; Date)
        {
            Caption = 'Start Date';
        }
        field(10; "End Date"; Date)
        {
            Caption = 'End Date';
        }
        field(11;Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Draft,Submitted';
            OptionMembers = Draft,Submitted;
        }
        field(12;"Employee Name"; Text[100])
        {
            Caption = 'Employee Name';
        }
    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(Dropdown;"No.", "Training Application No.", "Training Title", "Training Objective", "Training Need", "Start Date", "End Date", Attended, "Employee No.", "Reason for Not Attending")
        {
            
        }
        fieldgroup(General;"No.", "Training Application No.", "Training Title", "Training Objective", "Training Need", "Start Date", "End Date", Attended, "Employee No.", "Reason for Not Attending")
        {
            
        }
    }
    trigger OnInsert()
    var
      HumanResourcesSetup: Record "Human Resources Setup";
    begin
        if Rec."No." = '' then begin
            HumanResourcesSetup.Get();
            Rec."No." := NoSeries.GetNextNo(HumanResourcesSetup."Training Evaluation Nos");
        end;
    end;
    var
    NoSeries: Codeunit "No. Series";
}
