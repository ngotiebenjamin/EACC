table 52203510 "Employee Overtime Application"
{
    DrillDownPageID = "Overtime List Pending Approval";
    LookupPageID = "Overtime List Pending Approval";

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee No"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                HumanResourcesSetup.Get;
                if Employee.Get("Employee No") then begin
                    "Employee No" := Employee."No.";
                    "Employee Name" := Employee.FullName();
                    Employee.TestField(Grade);
                    EmployeePayrollScales.Get(Employee.Grade);
                    if EmployeePayrollScales.Sequence >= 6 then
                        Error('Your grade cannot apply overtime');
                    "Global Dimension 1 Code" := Employee."Global Dimension 1 Code";
                    "Global Dimension 2 Code" := Employee."Global Dimension 2 Code";
                end;
            end;
        }
        field(3; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            DataClassification = CustomerContent;
        }
        field(5; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            DataClassification = CustomerContent;
        }
        field(6; "Start Time"; Time)
        {
            DataClassification = CustomerContent;
        }
        field(7; "End Time"; Time)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin

                if "End Time" = 0T then
                    exit;

                if "End Time" <> 0T then
                    TestField("Start Time");

                "Hours Worked" := ("End Time" - "Start Time") / 60 / 60 / 1000;
            end;
        }
        field(8; Date; Date)
        {
            DataClassification = CustomerContent;
        }
        field(9; "Created by"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(10; "Created on"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(11; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(12; "Working Hours"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(13; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Open,Pending Approval,Approved,Rejected,Converted';
            OptionMembers = Open,"Pending Approval",Approved,Rejected,Converted;
        }
        field(14; Reason; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(15; "Hours Worked"; Decimal)
        {
            CalcFormula = Sum("Overtime Lines"."Hours Worked" WHERE("Application No" = FIELD("No.")));
            FieldClass = FlowField;
        }
        field(16; "Rejection Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }

        field(17; "Pending Payment"; Boolean)
        {
            CalcFormula = exist("Overtime Lines" WHERE("Application No" = field("No."), Paid = const(false)));
            FieldClass = FlowField;
        }
        field(54; "Approval Entries"; Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE("Document No." = FIELD("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if "No." = '' then begin
            HrSetUp.Get;
            HrSetUp.TestField("Overtime Nos.");
            HrSetUp.TestField("Work Start Time");
            HrSetUp.TestField("Work End Time");
            "No." := NoSeriesManagement.GetNextNo(HrSetUp."Overtime Nos.", Today, true);
        end;

        if not IanSoftFactory.IanIsWebServiceUser(UserId) then begin
            if UserSetup.Get(UserId) then begin
                HumanResourcesSetup.Get;
                UserSetup.TestField("Employee No.");
                if Employee.Get(UserSetup."Employee No.") then begin
                    if CalcDate(HumanResourcesSetup."Retirement Age", Employee."Birth Date") < Today then
                        Error('You are beyond %1', HumanResourcesSetup."Retirement Age");
                    "Employee No" := Employee."No.";
                    "Employee Name" := Employee.FullName();
                    "Global Dimension 1 Code" := Employee."Global Dimension 1 Code";
                    "Global Dimension 2 Code" := Employee."Global Dimension 2 Code";
                end;
            end;
        end else
            Validate("Employee No");
        "Created by" := UserId;
        "Created on" := Today;
        HrSetUp.Get;
        "Working Hours" := HrSetUp."Working Hours in a Day";
    end;

    var
        HrSetUp: Record "Human Resources Setup";
        UserSetup: Record "User Setup";
        Employee: Record Employee;
        NoSeriesManagement: Codeunit "No. Series";
        HumanResourcesSetup: Record "Human Resources Setup";
        IanSoftFactory: Codeunit IanSoftFactory;
        EmployeePayrollScales: Record "Employee Payroll Scales";
}

