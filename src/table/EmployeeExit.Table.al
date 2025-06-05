table 52203501 "Employee Exit"
{
    DrillDownPageId = "Employee Exit";
    LookupPageId = "Employee Exit";

    fields
    {
        field(1; "Exit No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee No"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No." WHERE(Status = CONST(Active));

            trigger OnValidate()
            begin
                EmployeeExit.Reset();
                EmployeeExit.SetRange("Employee No", Rec."Employee No");
                if EmployeeExit.FindFirst() then begin
                    Error('You cannot create another exit record, Kindly update exit [%1]', EmployeeExit."Exit No");
                end;

                if Employee.Get("Employee No") then begin
                    "Employee Name" := Employee.FullName();
                    Grade := Employee.Grade;
                    "Global Dimension 1 Code" := Employee."Global Dimension 1 Code";
                    "Global Dimension 2 Code" := Employee."Global Dimension 2 Code";
                    "Global Dimension 3 Code" := Employee."Global Dimension 3 Code";
                    "Global Dimension 4 Code" := Employee."Global Dimension 4 Code";
                    "Global Dimension 5 Code" := Employee."Global Dimension 5 Code";
                    if Employee."Probation Status" in [Employee."Probation Status"::Confirmed] then
                        "Notice Period" := Employee."Notice Period";
                    if Employee."Probation Status" in [Employee."Probation Status"::"On Probation",
                                                       Employee."Probation Status"::Extended] then
                        Evaluate("Notice Period", '7D');
                    "Job Title" := Employee."Job Description";
                    "Job Description" := Employee."Job Description";
                    "Payroll Grade" := Employee."Payroll Scale";
                    if Type in [Type::Renewal] then begin
                        "Contract start Date" := Employee."Employment Date";
                        "Contract start Date" := Employee."End of Contract Date";
                    end;
                end;
            end;
        }
        field(3; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Date of Exit"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Date of Exit" = 0D then
                    exit;

                TestField("Date Of Notice");


                EmployeeContractDetails.Reset();
                EmployeeContractDetails.SetRange("Employee No", Rec."Employee No");
                EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Active);
                if EmployeeContractDetails.FindFirst() then
                    if "Date of Exit" > EmployeeContractDetails."Contract End Date" then
                        Error('You cannot exit after end of your contract in [%1]', EmployeeContractDetails."Contract End Date");

                FinalDuesCalculation.Reset();
                FinalDuesCalculation.SetRange("Employee No.", Rec."Employee No");
                FinalDuesCalculation.SetRange("Exit No", Rec."Exit No");
                if FinalDuesCalculation.FindSet then
                    FinalDuesCalculation.DeleteAll;

                // if "Date of Exit" < Today then
                //     Error('Exit date cannot be less than today');

                // if "Date of Exit" > "Expiry of Notice" then
                //     Error('You cannot exit after expiry of your notice');

                // if "Date of Exit" < "Date Of Notice" then
                //     Error('Date of exit cannot be less than date of exit');


                if "Date of Exit" < "Expiry of Notice" then
                    "Notice Fully Served" := "Notice Fully Served"::No
                else
                    "Notice Fully Served" := "Notice Fully Served"::Yes;

                if Rec."Date of Exit" <> xRec."Date of Exit" then begin
                    FinalDuesCalculation.Reset();
                    FinalDuesCalculation.SetRange("Employee No.", Rec."Employee No");
                    FinalDuesCalculation.SetRange("Exit No", Rec."Exit No");
                    if FinalDuesCalculation.FindSet then
                        FinalDuesCalculation.DeleteAll;
                end;

                if "Date of Exit" = 0D then
                    exit;

                ExitReasons.Get("Reason For Exit");

                /*FinalDuesCalculation.INIT;
                FinalDuesCalculation."Employee No.":=Rec."Employee No";
                FinalDuesCalculation."Line No":=FinalDuesCalculation.COUNT+1;
                FinalDuesCalculation."Exit No":=Rec."Exit No";
                FinalDuesCalculation.Description:='Leave Balance Payment';
                FinalDuesCalculation.Amount:=GratuityCalculation.IanLeaveAllowanceOnExit(Rec);
                IF FinalDuesCalculation.Amount>0 THEN
                  FinalDuesCalculation.INSERT;*/


                if "Notice Fully Served" in ["Notice Fully Served"::No] then begin
                    TestField("Date of Exit");
                    PayrollSalaryCard.Get("Employee No");
                    FinalDuesCalculation.Init;
                    FinalDuesCalculation."Employee No." := Rec."Employee No";
                    FinalDuesCalculation."Line No" := FinalDuesCalculation.Count + 1;
                    FinalDuesCalculation."Exit No" := Rec."Exit No";
                    FinalDuesCalculation.Description := 'Notice Penalty';
                    FinalDuesCalculation.Amount := ("Expiry of Notice" - "Date of Exit") * (PayrollSalaryCard."Basic Pay" / 22);
                    if FinalDuesCalculation.Amount > 0 then
                        FinalDuesCalculation.Insert;
                end;

                if not ExitReasons."Pay Gratuity" then
                    exit;

                EmployeeContractDetails.Reset();
                EmployeeContractDetails.SetRange("Employee No", Rec."Employee No");
                EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Active);
                if EmployeeContractDetails.FindFirst() then begin
                    PayrollSalaryCard.Get("Employee No");
                    FinalDuesCalculation.Init;
                    FinalDuesCalculation."Employee No." := Rec."Employee No";
                    FinalDuesCalculation."Line No" := FinalDuesCalculation.Count + 1;
                    FinalDuesCalculation."Exit No" := Rec."Exit No";
                    FinalDuesCalculation.Description := 'Gratuity';
                    FinalDuesCalculation.Amount := ((Rec."Date of Exit" - EmployeeContractDetails."Contract Start Date") / 30.33) * PayrollSalaryCard."Basic Pay" * (PayrollVitalSetup."Gratuity %" / 100);
                    if FinalDuesCalculation.Amount > 0 then
                        FinalDuesCalculation.Insert;
                end;

            end;
        }
        field(5; "Reason For Exit"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "Exit Reasons";

            trigger OnValidate()
            begin
                if ExitReasons.Get("Reason For Exit") then
                    "Reason Description" := ExitReasons."Reason Description"
                else
                    "Reason Description" := '';
            end;
        }
        field(6; Grade; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(7; "Global Dimension 1 Code"; Code[50])
        {
            CaptionClass = '1,1,1';
            DataClassification = CustomerContent;
        }
        field(8; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,Pending Approval,Approved,Rejected,Nullified';
            OptionMembers = New,"Pending Approval",Approved,Rejected,Nullified;
        }
        field(9; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(10; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(11; "Created On"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(12; "Interview Conducted By"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";
        }
        field(13; "Notice Period"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(14; "Reason Description"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(15; "Job Title"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(16; "Job Description"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(17; "Payroll Grade"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(18; "Date Of Notice"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin

                if xRec."Date Of Notice" <> Rec."Date Of Notice" then begin
                    "Date of Exit" := 0D;
                    "Expiry of Notice" := 0D;
                    FinalDuesCalculation.Reset();
                    FinalDuesCalculation.SetRange("Employee No.", Rec."Employee No");
                    FinalDuesCalculation.SetRange("Exit No", Rec."Exit No");
                    if FinalDuesCalculation.FindSet then
                        FinalDuesCalculation.DeleteAll;
                end;

                if "Date Of Notice" = 0D then
                    exit;

                Employee.Get("Employee No");
                if Employee."Employment Date" > "Date Of Notice" then
                    Error('Employment date cannot be higher than date of notice');

                "Expiry of Notice" := CalcDate("Notice Period", "Date Of Notice");
            end;
        }
        field(19; "Expiry of Notice"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(20; "Notice Fully Served"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(21; "Reasons For Not Serving Notice"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(22; "Date of Exit Interview"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(23; "Total Leave Balances"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(24; "Leave Day Worth"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(25; "Leave Pay"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(26; Gratuity; Decimal)
        {
            CalcFormula = Sum("Final Dues Calculation".Amount WHERE("Employee No." = FIELD("Employee No"),
                                                                     Description = FILTER('Notice Penalty')));
            FieldClass = FlowField;
        }
        field(27; "Basic Pay"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(28; "Approval Entries"; Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE("Document No." = FIELD("Exit No")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(29; Type; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Exit,Renewal';
            OptionMembers = "Exit",Renewal;
        }
        field(30; "Contract start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(31; "Contract Period"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(32; "Contract End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(33; "Renewal Period"; DateFormula)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if Format("Renewal Period") <> '' then
                    "New Contract End Date" := CalcDate("Renewal Period", "Contract End Date");
            end;
        }
        field(34; "New Contract End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(35; "Global Dimension 2 Code"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(36; "Global Dimension 3 Code"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(37; "Global Dimension 4 Code"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(4));
        }
        field(38; Pointer; Code[5])
        {
            DataClassification = CustomerContent;
        }
        field(39; "Can Be Reemployed"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(40; "Interviwer Feedback"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(41; "Interviewer Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(42; "Pay Gratuity"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(43; "Current Contract Period"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(44; "Current Contract Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(45; "Current Contract End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(46; "Unreturned Asset Worth"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(47; "Global Dimension 5 Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(48; "Waive Notice"; Boolean)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if not "Waive Notice" then
                    exit;

                if not Confirm('Waiving notice will delete the dues transaction of notice penalty, are you absolutely sure you want to proceed?') then
                    exit;

                FinalDuesCalculation.Reset();
                FinalDuesCalculation.SetRange("Employee No.", Rec."Employee No");
                FinalDuesCalculation.SetRange(Description, 'Notice Penalty');
                if FinalDuesCalculation.FindFirst() then
                    FinalDuesCalculation.Delete;
            end;
        }
        field(49; "Interview Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,In Progress,Submited';
            OptionMembers = New,"In Progress",Submited;
        }
    }

    keys
    {
        key(Key1; "Exit No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if "Exit No" = '' then begin
            HumanResourcesSetup.Get;
            HumanResourcesSetup.TestField("Exit Nos");
            "Exit No" := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Exit Nos", Today, true);
        end;

        "Created By" := UserId;
        "Created On" := Today;
    end;

    var
        HumanResourcesSetup: Record "Human Resources Setup";
        Employee: Record Employee;
        UserSetup: Record "User Setup";
        NoSeriesManagement: Codeunit "No. Series";
        ExitReasons: Record "Exit Reasons";
        LeaveTypes: Record "Leave Types";
        LeaveCalendar: Record "Leave Calendar";
        LeaveLedgerEntries: Record "Leave Ledger Entries";
        PayrollProcessing: Codeunit "Payroll Processing";
        GratuityCalculation: Codeunit "Gratuity Calculation";
        PayrollPeriods: Record "Payroll Periods";
        PayrollSalaryCard: Record "Payroll Salary Card";
        LeaveDaysToAccrueMatrix: Record "Leave Days To Accrue Matrix";
        FinalDuesCalculation: Record "Final Dues Calculation";
        EmployeeExit: Record "Employee Exit";
        EmployeeContractDetails: Record "Employee Contract Details";
        PayrollVitalSetup: Record "Payroll Vital Setup";
}

