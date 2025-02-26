table 52203537 Grievances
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
                if Employee.Get("Employee No") then
                    "Employee Name" := Employee."Full Name";
            end;
        }
        field(3; "Employee Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Grievance  Against"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Employee.Get("Grievance  Against") then
                    Name := Employee."Full Name";
            end;
        }
        field(5; Name; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Date of grievance"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Grievance Type"; Text[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Type of Complaint".Complaint;
        }
        field(8; "Grievance Description"; Text[150])
        {
            DataClassification = CustomerContent;
        }
        field(9; Witness; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Employee.Get(Witness) then
                    "Witness Name" := Employee."Full Name";
            end;
        }
        field(10; "Witness Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(11; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,HRO,Accepted,Rejected,Converted to Disciplinary,Closed,Withdraw,Awaiting Consent,HRM,HOH';
            OptionMembers = New,HRO,Accepted,Rejected,"Converted to Disciplinary",Closed,Withdraw,"Awaiting Consent",HRM,HOH;
        }
        field(12; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(13; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(14; "Created On"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(15; "Last Modified By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(16; "Last Modified On"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(17; "HRO User Id"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(18; "HRO Emp No"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Employee.Get("HRO Emp No") then
                    "HRO Name" := Employee."Full Name";
            end;
        }
        field(19; "HRO Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(20; "Rejection Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(21; "HRO Findings"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(22; "Complaint Classification"; Text[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Type of Complaint";
        }
        field(23; "Employee Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(24; "Severity of grievance"; Text[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Severity of Offenses".Severity;
        }
        field(25; "Witness Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Employee,Self';
            OptionMembers = Employee,Self;
        }
        field(26; "HRM Emp No"; Code[20])
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if Employee.Get("HRM Emp No") then begin
                    "HRM Emp Name" := Employee."Full Name";
                    UserSetup.Reset();
                    UserSetup.SetRange("Employee No.", "HRM Emp No");
                    if UserSetup.FindFirst() then
                        "HRM User ID" := UserSetup."User ID";
                end;
            end;
        }
        field(27; "HRM Emp Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(28; "HRM User ID"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(29; "HRM Comment"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(30; "HRM Rejection Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(31; "HOH Emp No"; Code[20])
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if Employee.Get("HOH Emp No") then
                    "HOH Employee Name" := Employee."Full Name";
            end;
        }
        field(32; "HOH Employee Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(33; "HRM Findings"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(34; "HOH Findings"; Text[250])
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
        HumanResourcesSetup.TestField("Grievances Nos");
        No := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Grievances Nos", Today, true);
        if CurrentClientType = CLIENTTYPE::Windows then begin
            Validate("Employee No", UserSetup."Employee No.");
        end;

        HumanResourcesSetup.Get;
        HumanResourcesSetup.TestField(HRO);
        HumanResourcesSetup.TestField(HRM);
        HumanResourcesSetup.TestField(HOH);
        Validate("HRO Emp No", HumanResourcesSetup.HRO);
        Validate("HRM Emp No", HumanResourcesSetup.HRM);
        Validate("HOH Emp No", HumanResourcesSetup.HOH);
        "Created By" := UserId;
        "Created On" := CreateDateTime(Today, Time);
    end;

    trigger OnModify()
    begin
        "Last Modified By" := UserId;
        "Last Modified On" := CreateDateTime(Today, Time);
    end;

    var
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        UserSetup: Record "User Setup";
        Employee: Record Employee;
}

