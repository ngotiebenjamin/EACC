table 52203504 "Employee Induction Header"
{

    fields
    {
        field(1; No; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin


                if Employee.Get("Employee No") then begin
                    InductionDepartments.Reset();
                    InductionDepartments.SetCurrentKey(Sequence);
                    InductionDepartments.SetAscending(Sequence, true);
                    InductionDepartments.findfirst();

                    "Employee No" := Employee."No.";
                    "Employee Name" := Employee.FullName();
                    "Global Dimension 1 Code" := Employee."Global Dimension 1 Code";
                    "Global Dimension 2 Code" := Employee."Global Dimension 2 Code";
                    "Global Dimension 3 Code" := Employee."Global Dimension 3 Code";
                    "Induction Period" := '';
                    "Action ID" := InductionDepartments.HOD;
                    "Action Name" := InductionDepartments."HOD Name";
                    "Action Section" := InductionDepartments.Department;
                    Nature := Nature::Individual;
                    Status := Status::Inductee;
                    "Created By" := UserId;
                    "Created On" := CreateDateTime(Today, Time);
                end;
                HrAppraisalManagement.IanInitializeInductionIndividual(No, Rec."Employee No");
            end;
        }
        field(3; "Employee Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Global Dimension 1 Code"; Code[100])
        {
            CalcFormula = Lookup(Employee."Division Name" WHERE("No." = FIELD("Employee No")));
            CaptionClass = '1,1,1';
            FieldClass = FlowField;
        }
        field(5; "Global Dimension 2 Code"; Code[70])
        {
            CalcFormula = Lookup(Employee."Department Name" WHERE("No." = FIELD("Employee No")));
            CaptionClass = '1,1,2';
            FieldClass = FlowField;
        }
        field(6; "Global Dimension 3 Code"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(7; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Created On"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(9; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(10; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Inductee,Inductor,Closed';
            OptionMembers = Inductee,Inductor,Closed;
        }
        field(11; "CEO Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(12; "HOO  Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(13; "HOF Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(14; "Induction Period"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(15; "Action Section"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(16; "Action ID"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(17; "Action Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(18; Nature; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Group,Individual';
            OptionMembers = " ",Group,Individual;
        }
        field(19; "Approval Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Approved,Rejected';
            OptionMembers = " ",Approved,Rejected;
        }
        field(20; "No.  Series"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(21; "Overall Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Induction,Questions,HR,Closed,Employee,CEO,HOO,HOF';
            OptionMembers = Induction,Questions,HR,Closed,Employee,CEO,HOO,HOF;
        }
        field(22; "Hr Overrall Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(23; "Employee Overall Comment"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(24; "Overall Score"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(25; "CEO Emp No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(26; "HFO Emp No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(27; "HOO Emp No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(28; "Budy Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(29; "Approver Name"; Text[250])
        {
            CalcFormula = Lookup(Employee."Full Name" WHERE("No." = FIELD("Action ID")));
            FieldClass = FlowField;
        }
        field(30; "Date Closure"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(31; "Date of Exam Completion"; Date)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; No)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        HumanResourcesSetup.Get;
        HumanResourcesSetup.TestField("Employee Induction Nos.");
        No := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Employee Induction Nos.", today, true);
        /*IF CURRENTCLIENTTYPE=CLIENTTYPE::Windows THEN
          BEGIN
            UserSetup.GET(USERID);
            UserSetup.TESTFIELD("Employee No.");
            VALIDATE("Employee No",UserSetup."Employee No.");
          END;*/

    end;

    var
        HrAppraisalManagement: Codeunit "Hr Induction Management";
        Employee: Record Employee;
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        UserSetup: Record "User Setup";
        InductionClearanceSection: Record "Induction Clearance Section";
        InductionDepartments: Record "Induction Departments";
}

