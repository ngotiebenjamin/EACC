table 52203432 "Appraisal Header"
{
    DataCaptionFields = "Appraisal No", "Employee No", "Employee Name";

    fields
    {
        field(1; "Appraisal No"; Code[20])
        {
        }
        field(2; "Employee No"; Code[20])
        {
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin

                if EmployeesHR.Get("Employee No") then begin
                    "Job Title" := EmployeesHR."Job Description";
                    "Employee Name" := EmployeesHR."Full Name";
                    "Level/Grade" := EmployeesHR."Payroll Scale";
                    Department := EmployeesHR."Global Dimension 1 Code";
                    EmployeesHR.TestField("Manager No.");
                    EmployeesHR.TestField("Overview Manager");
                    "Overview Manager" := EmployeesHR."Overview Manager";
                    "Supervisor No" := EmployeesHR."Manager No.";
                    "Appraisal Start Date" := EmployeesHR."Employment Date";
                    "Global Dimension 1 Code" := EmployeesHR."Global Dimension 1 Code";
                    "Global Dimension 2 Code" := EmployeesHR."Global Dimension 2 Code";
                    "Global Dimension 3 Code" := EmployeesHR."Global Dimension 3 Code";
                    "Global Dimension 4 Code" := EmployeesHR."Global Dimension 4 Code";
                    "Global Dimension 5 Code" := EmployeesHR."Global Dimension 5 Code";
                    "Global Dimension 6 Code" := EmployeesHR."Global Dimension 6 Code";
                end;



                if EmployeesHR.Get("Supervisor No") then
                    "Supervisor Name" := EmployeesHR."Full Name";

                UserSetup.Reset();
                UserSetup.SetRange("Employee No.", "Supervisor No");
                if UserSetup.FindFirst() then
                    "Supervisor User Id" := UserSetup."User ID";

                if EmployeesHR.Get("Overview Manager") then
                    "Overview Manager Name" := EmployeesHR."Full Name";

                UserSetup.Reset();
                UserSetup.SetRange("Employee No.", "Overview Manager");
                if UserSetup.FindFirst() then
                    "Overview Manager UserID" := UserSetup."User ID";



                AppraisalCalender.Reset();
                AppraisalCalender.SetRange("Current Calender", true);
                if AppraisalCalender.FindFirst() then begin
                    "Appraisal Period" := AppraisalCalender."Calendar Code";
                    if EmployeesHR."Probation Status" in [EmployeesHR."Probation Status"::Confirmed] then begin
                        "Appraisal Start Date" := AppraisalCalender."Period Start Date";
                        "Appraisal End Date" := AppraisalCalender."Period End Date";
                        "EY Start Date" := AppraisalCalender."EY Appraisal Start Date";
                        "EY End Date" := AppraisalCalender."EY Appraisal End Date";
                        "Goal Setting Start Date" := AppraisalCalender."Goal Setting Start Date";
                        "Goal Setting End Date" := AppraisalCalender."Goal Setting End Date";
                        "MY Start Date" := AppraisalCalender."Mid Year Appraisal Start Date";
                        "MY End Date" := AppraisalCalender."Mid Year Appraisal End Date";
                    end;
                end;

                if "New Employee" then begin
                    if EmployeesHR.Get("Employee No") then begin
                        if EmployeesHR."Probation Status" in [EmployeesHR."Probation Status"::"On Probation"] then begin
                            AppraisalHeader.Reset();
                            AppraisalHeader.SetRange("Employee No", Rec."Employee No");
                            AppraisalHeader.SetRange("New Employee", true);
                            AppraisalHeader.SetFilter("EY Appraisal Status", '<>%1&<>%2', AppraisalHeader."EY Appraisal Status"::Closed, AppraisalHeader."EY Appraisal Status"::Nullified);
                            if AppraisalHeader.FindFirst() then
                                Error('You cannot create another appraisal card until appraisal no [%1] has been closed', AppraisalHeader."Appraisal No");
                            EmployeesHR.TestField("Employment Date");
                            EmployeesHR.TestField("End of Probation Period");
                            EmployeesHR.CalcFields("Contract Start Date");
                            "Appraisal Start Date" := EmployeesHR."Contract Start Date";
                            "Appraisal End Date" := EmployeesHR."End of Probation Period";
                            "Appraisal Period" := Format("Appraisal Start Date") + '-' + Format("Appraisal End Date");
                            "Is Short Term" := false;
                            "New Employee" := true;
                            HumanResourcesSetup.Get;
                            HrAppraisalManagement.IanCreateAppraisalCompetenceLines("Employee No", "Appraisal No");
                        end else
                            Error('You are not a staff on probation');
                    end;
                end;
                if "Is Short Term" or "Is Long Term" then begin
                    EmployeesHR.Get("Employee No");
                    if not (EmployeesHR."Probation Status" in [EmployeesHR."Probation Status"::Confirmed]) then
                        Error('Your probation is not confirmed');
                    if "Is Long Term" and (not EmployeesHR."Long Term") then
                        Error('You are not long term staff');
                    if "Is Short Term" and EmployeesHR."Long Term" then
                        Error('You are not short term staff');
                        AppraisalHeader.Reset();
                        AppraisalHeader.SetRange("Employee No", Rec."Employee No");
                        AppraisalHeader.SetRange("Is Short Term", true);
                        AppraisalHeader.SetFilter("EY Appraisal Status", '<>%1&<>%2', AppraisalHeader."EY Appraisal Status"::Closed, AppraisalHeader."EY Appraisal Status"::Nullified);
                        if AppraisalHeader.FindFirst() then
                            Error('You cannot create another appraisal card until appraisal no [%1] has been closed', AppraisalHeader."Appraisal No");
                        EmployeesHR.TestField("Employment Date");
                        if "Is Short Term" then begin
                            EmployeesHR.CalcFields("Contract Start Date", "Contract End Date");
                            "Appraisal Start Date" := EmployeesHR."Contract Start Date";
                            "Appraisal End Date" := EmployeesHR."Contract End Date";
                            "EY End Date" := EmployeesHR."Contract End Date";
                            "Appraisal Period" := Format(EmployeesHR."Contract Start Date") + '-' + Format(EmployeesHR."Contract End Date");
                        end;
                        HumanResourcesSetup.Get;
                        HrAppraisalManagement.IanCreateAppraisalCompetenceLines(EmployeesHR."No.", "Appraisal No");

                end;
            end;
        }
        field(3; "Employee Name"; Text[70])
        {
        }
        field(4; "Level/Grade"; Text[50])
        {
        }
        field(5; "Job Title"; Text[100])
        {
            CalcFormula = Lookup(Employee."Job Description" WHERE("No." = FIELD("Employee No")));
            FieldClass = FlowField;
        }
        field(6; "Function/Team"; Text[50])
        {
        }
        field(7; "Appraisal Period"; Code[50])
        {
            TableRelation = "Appraisal Calender"."Calendar Code";
        }
        field(8; "Goal Setting Start Date"; Date)
        {
        }
        field(9; "Goal Setting End Date"; Date)
        {
        }
        field(10; "Goal Setting Status"; Option)
        {
            OptionCaption = 'New,Supervisor Level,Overview Manager,Closed,Nullified';
            OptionMembers = New,"Supervisor Level","Overview Manager",Closed,Nullified;
        }
        field(11; "Appraisal Start Date"; Date)
        {
        }
        field(12; "Appraisal End Date"; Date)
        {
        }
        field(13; "EY Appraisal Status"; Option)
        {
            OptionCaption = ' ,Appraisee Level,Supervisor Level,Overview Manager,Agreement Level,Closed,Nullified';
            OptionMembers = " ","Appraisee Level","Supervisor Level","Overview Manager","Agreement Level",Closed,Nullified;
        }
        field(14; "No. Series"; Code[20])
        {
        }
        field(15; "Created On"; Date)
        {
        }
        field(16; "Created By"; Code[70])
        {
        }
        field(17; "Supervisor User Id"; Code[70])
        {
        }
        field(18; "Employee User Id"; Code[70])
        {
        }
        field(19; "Supervisor No"; Code[20])
        {
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if EmployeesHR.Get("Supervisor No") then
                    "Supervisor Name" := EmployeesHR."Full Name";
                UserSetup.Reset();
                UserSetup.SetRange("Employee No.", "Supervisor No");
                if UserSetup.FindFirst() then begin
                    "Supervisor User Id" := UserSetup."User ID";
                end;
            end;
        }
        field(20; "Supervisor Name"; Text[70])
        {
        }
        field(21; "Supervisor Title"; Text[70])
        {
        }
        field(22; "Supervisor Function/Team"; Text[70])
        {
        }
        field(23; "MY Appraisal Status"; Option)
        {
            OptionCaption = ' ,Appraisee Level,Supervisor Level,Overview Manager,Closed,Agreement Level,Nullified';
            OptionMembers = " ","Appraisee Level","Supervisor Level","Overview Manager",Closed,"Agreement Level",Nullified;
        }
        field(24; Department; Code[50])
        {

            trigger OnLookup()
            begin
                /*Departments.Reset();
                IF PAGE.RUNMODAL(PAGE::"List of Departments",Departments) = ACTION::LookupOK THEN
                  Rec.Department:=Departments.Department;*/

            end;
        }
        field(25; "MY Start Date"; Date)
        {
        }
        field(26; "Peer 1 Employee No"; Code[20])
        {
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if "Peer 1 Employee No" = '' then
                    exit;
                EmployeesHR.Get("Peer 1 Employee No");
                "Peer 1 Employee Name" := EmployeesHR."Full Name";
            end;
        }
        field(27; "Peer 1 Employee Name"; Text[70])
        {
        }
        field(28; "Peer 2 Employee No"; Code[20])
        {
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if "Peer 2 Employee No" = '' then
                    exit;
                EmployeesHR.Get("Peer 2 Employee No");
                "Peer 2 Employee Name" := EmployeesHR."Full Name";
            end;
        }
        field(29; "Peer 2 Employee Name"; Text[70])
        {
        }
        field(30; "MY End Date"; Date)
        {
        }
        field(31; "EY Start Date"; Date)
        {
        }
        field(32; "EY End Date"; Date)
        {
        }
        field(33; "New Emp. App. Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Appraisee Level,Supervisor Level,HR Level,Closed';
            OptionMembers = " ","Appraisee Level","Supervisor Level","HR Level",Closed;
        }
        field(34; "Hr UserId"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(35; "Action Taken"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Confirmed,Probation Extension,Terminated';
            OptionMembers = " ",Confirmed,"Probation Extension",Terminated;
        }
        field(36; "New Employee"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(37; "Overview Manager"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if EmployeesHR.Get("Overview Manager") then
                    "Overview Manager Name" := EmployeesHR."Full Name";
                UserSetup.Reset();
                UserSetup.SetRange("Employee No.", "Overview Manager");
                if UserSetup.FindFirst() then begin
                    "Overview Manager UserID" := UserSetup."User ID";
                end;
            end;
        }
        field(38; "Action To Implement"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Extend Probation,Confirm Employeee,Terminate Employee';
            OptionMembers = " ","Extend Probation","Confirm Employee","Terminate Employee";
        }
        field(39; "Overview Manager Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(40; "Overview Manager UserID"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(41; "Is Short Term"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(42; "Recomended Action"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Perfomance Improvement';
            OptionMembers = " ","Perfomance Improvement";
        }
        field(43; "Is Perfomance Improvement"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(44; "Probation Recomended Action"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Confirm,Extend Probation,Terminate';
            OptionMembers = " ",Confirm,"Extend Probation",Terminate;

            trigger OnValidate()
            begin
                if "Probation Extended" then
                    if "Probation Recomended Action" in ["Probation Recomended Action"::"Extend Probation"] then
                        Error('You cannot extend probation twice');
            end;
        }
        field(45; "Probation Extended"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(46; "Global Dimension 1 Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(47; "Global Dimension 2 Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(48; "Global Dimension 3 Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(49; "Global Dimension 4 Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(50; "Global Dimension 5 Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(51; "Global Dimension 6 Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(52; "Technical Objective Score"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(53; "Qualitative Objective Score"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(54; "Over View Manager Comments"; Text[140])
        {
            DataClassification = CustomerContent;
        }
        field(55; "Overall Score"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(56; "Is Long Term"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(57; "Supervisor Overall Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(58; "Overview Rejection Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(59; "Supervisor Rejection Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(60; "PIP Recomended Action"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Extend PIP,End PIP';
            OptionMembers = " ","Extend PIP","End PIP";
        }
        field(61; "One Point Done"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(62; "Eligible for one point"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(63; "Overview Mid Year Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(64; "Mid Year Overrall rating"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(65; "Line Manager Mid Year Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(66; "Objective Submition"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(67; "Objective Line Approval"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(68; "Objective Overview Approval"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(69; "Mid Year Submition"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(70; "Mid Year Line Approval"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(71; "Mid Year Overview Approval"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(72; "End Year Submition"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(73; "End Year Line Approval"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(74; "End Year Overview Approval"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(75; "Employee Status"; Enum "Employee Status")
        {
            CalcFormula = Lookup(Employee.Status WHERE("No." = FIELD("Employee No")));
            FieldClass = FlowField;
        }

        field(76; "Calender Code"; Code[50])
        {
            CalcFormula = Lookup("Appraisal Calender"."Calendar Code" WHERE("Calendar Description" = FIELD("Appraisal Period")));
            FieldClass = FlowField;
            TableRelation = "Appraisal Calender"."Calendar Code";
        }
        field(77; "Mid Year Employee Comment"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(78; "End Year Employee Comment"; Text[250])
        {
            DataClassification = CustomerContent;
        }
         field(79; "Appraisal Status"; Option)
        {
            OptionCaption = ' ,Appraisee Level,Supervisor Level,Overview Manager,Agreement Level,Closed,Nullified';
            OptionMembers = " ","Appraisee Level","Supervisor Level","Overview Manager","Agreement Level",Closed,Nullified;
        }
    }

    keys
    {
        key(Key1; "Appraisal No", "Employee No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        EmployeeAppraisalKRAs.Reset();
        EmployeeAppraisalKRAs.SetRange("Appraisal No", Rec."Appraisal No");
        EmployeeAppraisalKRAs.SetRange("Employee No", Rec."Employee No");
        if EmployeeAppraisalKRAs.FindSet then
            EmployeeAppraisalKRAs.DeleteAll;

        EmployeeAppraisalKPIs.Reset();
        EmployeeAppraisalKPIs.SetRange("Appraisal No", Rec."Appraisal No");
        EmployeeAppraisalKPIs.SetRange("Employee No", Rec."Employee No");
        if EmployeeAppraisalKPIs.FindSet then
            EmployeeAppraisalKPIs.DeleteAll;


        EmployeeAppraisalCompetence.Reset();
        EmployeeAppraisalCompetence.SetRange("Appraisal Code", Rec."Appraisal No");
        EmployeeAppraisalCompetence.SetRange("Employee Code", Rec."Employee No");
        if EmployeeAppraisalCompetence.FindSet then
            EmployeeAppraisalCompetence.DeleteAll;

        EmployeeAppraisalBehaviour.Reset();
        EmployeeAppraisalBehaviour.SetRange("Appraisal Code", Rec."Appraisal No");
        EmployeeAppraisalBehaviour.SetRange("Employee No", Rec."Employee No");
        if EmployeeAppraisalBehaviour.FindSet then
            EmployeeAppraisalBehaviour.DeleteAll;
    end;

    trigger OnInsert()
    begin
        if "Appraisal No" = '' then begin
            HumanResourcesSetup.Get;
            HumanResourcesSetup.TestField("Appraisal Nos");
            "Appraisal No" := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Appraisal Nos", 0D, true);
        end;

        // if GuiAllowed then
        // if UserSetup.Get(UserId) then
        //     "Employee No" := UserSetup."Employee No.";
        VALIDATE("Employee No");
    end;

    var
        Departments: Record "Training Attended Prev. Year";
        EmployeesHR: Record Employee;
        UserSetup: Record "User Setup";
        AppraisalCalender: Record "Appraisal Calender";
        NoSeriesSetup: Record "Human Resource Comment Line";
        NoSeriesManagement: Codeunit "No. Series";
        HumanResourcesSetup: Record "Human Resources Setup";
        HrAppraisalManagement: Codeunit "Hr Appraisal Management";
        Employee: Record Employee;
        EmployeeAppraisalKPIs: Record "Employee Appraisal KPIs";
        EmployeeAppraisalKRAs: Record "Employee Appraisal KRAs";
        EmployeeAppraisalCompetence: Record "Employee Appraisal Competence";
        EmployeeAppraisalBehaviour: Record "Employee Appraisal Behaviour";
        AppraisalHeader: Record "Appraisal Header";
}

