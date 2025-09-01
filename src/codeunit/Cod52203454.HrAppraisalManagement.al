codeunit 52203454 "Hr Appraisal Management"
{

    trigger OnRun()
    begin
        IanCreateAppraisalCompetenceLines('51829', 'APP-0825');
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnInitializeAppraisal(AppraisalCalendar: Record "Appraisal Calender")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeInitializeAppraisal(AppraisalCalendar: Record "Appraisal Calender")
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Hr Appraisal Management", 'IanOnInitializeAppraisal', '', false, false)]
    procedure IanInitialiseAppraisal(AppraisalCalendar: Record "Appraisal Calender")
    var
        Employee: Record Employee;
        KPIS: Record "Appraisal Objectives";
        AppraisalCode: Code[50];
        Window: Dialog;
        All: Integer;
        Current: Integer;
        KRAList: Record "KRA List";
        IanSoftFactory: Codeunit IanSoftFactory;
        EmailEntries: Record "Email Entries";
        SenderName: Text;
        SenderAddress: Text;
        Recipient: Text;
        Body: Text;
        Subject: Text;
    begin


        IanOnBeforeInitializeAppraisal(AppraisalCalendar);

        Employee.Reset();
        Employee.SetFilter("Employee Status", '=%1', Employee."Employee Status"::Active);
        Employee.SetRange("Probation Status", Employee."Probation Status"::Confirmed);
       //Employee.SetFilter("Global Dimension 2 Code",'%1|%2','ICT','HRM');
        Employee.Setfilter("Manager No.",'<>%1','');

        if Employee.FindSet then begin
            All := Employee.Count;
            Current := 0;
            Window.Open('Going Through Active Employees \Employee Name #1# \Progress @4@@');
            repeat
                Current += 1;
                Window.Update(1, Employee.FullName);
                AppraisalCode := '';
                AppraisalCode := IanCreateAppraisalheader(AppraisalCalendar, Employee."No.");
                if AppraisalCode <> '' then begin
                    IanCreateAppraisalKRALines(Employee."No.", AppraisalCode,AppraisalCalendar."Calendar Code");
                    IanCreateAppraisalCompetenceLines(Employee."No.", AppraisalCode);
                    Recipient := Employee."E-Mail";
                    Subject := 'Annual Objective Setting';
                    Body := 'Hello ' + Format(Employee."Full Name") +
                          '<br><br> This is to remind you that the annual appraisal calender has been initialized and its time to set your objectives<br>';
                    IanSoftFactory.IanCreateEmailEntries(Employee."E-Mail", Subject, Body, Today, 'This is a system generated e-mail', ''
                                                         , SenderName, SenderAddress, EmailEntries."Email Type"::Appraisal);
                end;
            until Employee.Next = 0;
            Window.Close();
        end;

        IanOnAfterInitializeAppraisal(AppraisalCalendar);
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnAfterInitializeAppraisal(AppraisalCalendar: Record "Appraisal Calender")
    begin
    end;
    [EventSubscriber(ObjectType::Codeunit, codeunit::"Hr Appraisal Management", 'IanOnAfterInitializeAppraisal', '', false, false)]
    local procedure MarkAsInitialized(AppraisalCalendar: Record "Appraisal Calender")
    begin
        if AppraisalCalendar.Initialized then
            exit;
        AppraisalCalendar.Initialized := true;
        AppraisalCalendar.Modify(true);
    end;

    local procedure IanCreateAppraisalheader(AppraisalCalendar: Record "Appraisal Calender"; EmployeeNo: Code[50]): Code[20]
    var
        AppraisalHeader: Record "Appraisal Header";
        Employee: Record Employee;
        "No. Series": Codeunit "No. Series";
        HrSetUp: Record "Human Resources Setup";
        AppraisalCalendarLines: Record "Appraisal Calender Lines";
        NextAppraisalNo: Code[30];
    begin
        AppraisalHeader.Reset();
        AppraisalHeader.SetRange("Employee No", EmployeeNo);
        AppraisalHeader.SetRange("Appraisal End Date", AppraisalCalendar."Period End Date");
        AppraisalHeader.SetRange("Appraisal Start Date", AppraisalCalendar."Period Start Date");
        AppraisalHeader.SetRange("Is Long Term", true);
        if not AppraisalHeader.FindFirst() then begin
            if Employee.Get(EmployeeNo) then begin
                HrSetUp.Get;
                AppraisalHeader.Reset();
                NextAppraisalNo := "No. Series".GetNextNo(HrSetUp."Appraisal Nos", 0D, true);
                AppraisalHeader."Appraisal No" := NextAppraisalNo;
                AppraisalHeader.Validate("Employee No", EmployeeNo);
                AppraisalHeader."Employee Name" := Employee.FullName();
                AppraisalHeader."Employee User Id" := Employee."User ID";
                //AppraisalHeader."Supervisor Name":=Employee."Manager No.";
                //AppraisalHeader."Supervisor User Id":=Employee."Supervisor Code";
                AppraisalHeader."Appraisal Period" := AppraisalCalendar."Calendar Code";
                AppraisalHeader."Goal Setting Start Date" := AppraisalCalendar."Goal Setting Start Date";
                AppraisalHeader."Goal Setting End Date" := AppraisalCalendar."Goal Setting End Date";
                AppraisalHeader."MY Start Date" := AppraisalCalendar."Mid Year Appraisal Start Date";
                AppraisalHeader."MY End Date" := AppraisalCalendar."Mid Year Appraisal End Date";
                AppraisalHeader."EY End Date" := AppraisalCalendar."EY Appraisal End Date";
                AppraisalHeader."EY Start Date" := AppraisalCalendar."EY Appraisal Start Date";
                //AppraisalHeader."Job Title":=Employee."Job Description";
                AppraisalHeader."Appraisal End Date" := AppraisalCalendar."Period End Date";
                AppraisalHeader."Appraisal Start Date" := AppraisalCalendar."Period Start Date";
                AppraisalHeader."EY Appraisal Status" := AppraisalHeader."EY Appraisal Status"::" ";
                AppraisalHeader."Goal Setting Status" := AppraisalHeader."Goal Setting Status"::New;
                AppraisalHeader."MY Appraisal Status" := AppraisalHeader."MY Appraisal Status"::" ";
                AppraisalHeader."Is Long Term" := true;
                AppraisalHeader.Validate("Supervisor No", Employee."Manager No.");
                AppraisalHeader.Validate("Supervisor Two", Employee."Supervisor Two");
                AppraisalHeader."Level/Grade" := Employee.Grade;
                if AppraisalHeader.Insert then
                    exit(NextAppraisalNo);
            end;
        end;
    end;

    local procedure IanCreateAppraisalTargetLines(EmployeeCode: Code[50]; AppraisalCode: Code[50]; KPICode: Code[50]; MaxWeight: Integer; KRACode: Code[50]; DepartmentalTarget: Decimal)
    var
        EmployeeAppraisalKPIs: Record "Employee Appraisal KPIs";
    begin
        /*
        EmployeeAppraisalKPIs.Reset();
        EmployeeAppraisalKPIs."Appraisal Code":=AppraisalCode;
        EmployeeAppraisalKPIs."Employee No.":=EmployeeCode;
        EmployeeAppraisalKPIs."Self Comments":=KRACode;
        EmployeeAppraisalKPIs."KRA Code":=KPICode;
        EmployeeAppraisalKPIs.VALIDATE("KRA Code");
        EmployeeAppraisalKPIs."KPI Description":=MaxWeight;
        EmployeeAppraisalKPIs."Departmental Target":=DepartmentalTarget;
        EmployeeAppraisalKPIs.INSERT;
        */

    end;

    local procedure IanCheckIfALreadyInitialized()
    begin
    end;


    [EventSubscriber(ObjectType::Codeunit, codeunit::"Hr Appraisal Management", 'IanOnCloseAppraisalCalenderPeriod', '', false, false)]
    local procedure IanCloseAppraisalCalenderPeriod(var AppraisalCalendarLines: Record "Appraisal Calender Lines")
    begin
        AppraisalCalendarLines.Closed := true;
        AppraisalCalendarLines."Closed By" := UserId;
        AppraisalCalendarLines."Closed On" := Today;
        AppraisalCalendarLines."Current Period" := false;
        AppraisalCalendarLines."Current Period" := false;
        if AppraisalCalendarLines.Modify(true) then
            Message('%1 Succuessfully closed', AppraisalCalendarLines."Period Name");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Hr Appraisal Management", 'IanOnCloseAppraisalCalender', '', false, false)]
    local procedure IanCloseAppraisalCalender(var AppraisalCalender: Record "Appraisal Calender")
    begin
        AppraisalCalender.Closed := true;
        AppraisalCalender."Closed By" := UserId;
        AppraisalCalender."Closed On" := Today;
        AppraisalCalender."Current Calender" := false;
        if AppraisalCalender.Modify(true) then
            Message('%1 Succuessfully closed', AppraisalCalender."Calendar Description");
        IanOnAfterClosePeriodCalender(AppraisalCalender);
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnCloseAppraisalCalenderPeriod(var AppraisalCalendarLines: Record "Appraisal Calender Lines")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnCloseAppraisalCalender(var AppraisalCalender: Record "Appraisal Calender")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnAfterClosePeriodCalender(AppraisalCalender: Record "Appraisal Calender")
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Hr Appraisal Management", 'IanOnCloseAppraisalCalender', '', false, false)]
    local procedure IanOpenNewCalender(var AppraisalCalender: Record "Appraisal Calender")
    var
        AppraisalCalendervar: Record "Appraisal Calender";
        AppraisalHeader: Record "Appraisal Header";
        ProgressWindow: Dialog;
        Employee: Record Employee;
    begin

        AppraisalCalendervar.Init;
        AppraisalCalendervar."Period Start Date" := CalcDate('1Y', AppraisalCalender."Period Start Date");
        AppraisalCalendervar."Period End Date" := CalcDate('1Y', AppraisalCalender."Period End Date");
        AppraisalCalendervar."Goal Setting Start Date" := CalcDate('1Y', AppraisalCalender."Goal Setting Start Date");
        AppraisalCalendervar."Goal Setting End Date" := CalcDate('1Y', AppraisalCalender."Goal Setting End Date");
        AppraisalCalendervar."Mid Year Appraisal Start Date" := CalcDate('1Y', AppraisalCalender."Mid Year Appraisal Start Date");
        AppraisalCalendervar."Mid Year Appraisal End Date" := CalcDate('1Y', AppraisalCalender."Mid Year Appraisal End Date");
        AppraisalCalendervar."EY Appraisal Start Date" := CalcDate('1Y', AppraisalCalender."EY Appraisal Start Date");
        AppraisalCalendervar."EY Appraisal End Date" := CalcDate('1Y', AppraisalCalender."EY Appraisal End Date");
        AppraisalCalendervar."Long Term Objective End Date" := CalcDate('1Y', AppraisalCalender."Long Term Objective End Date");
        AppraisalCalendervar."Calendar Code" := Format(Date2DMY(AppraisalCalendervar."Period Start Date", 3)) + '/' + Format(Date2DMY(AppraisalCalendervar."Period End Date", 3));
        AppraisalCalendervar."Calendar Description" := 'PERFORMANCE APPRAISAL ' + Format(AppraisalCalendervar."Calendar Code");
        AppraisalCalendervar."Opened By" := UserId;
        AppraisalCalendervar."Opened On" := Today;
        AppraisalCalendervar."Previous Calender" := UpperCase(AppraisalCalender."Calendar Description");
        AppraisalCalendervar."Current Calender" := true;
        AppraisalCalendervar.Insert;


        AppraisalHeader.Reset();
        AppraisalHeader.SetRange("EY Appraisal Status", AppraisalHeader."EY Appraisal Status"::Closed);
        AppraisalHeader.SetRange("Appraisal Period", UpperCase(AppraisalCalender."Calendar Description"));
        AppraisalHeader.SetRange("New Employee", false);
        AppraisalHeader.SetRange("Is Perfomance Improvement", false);
        if AppraisalHeader.FindSet then begin
            ProgressWindow.Open('Transfering for ###1#########################################');
            repeat
                Employee.Get(AppraisalHeader."Employee No");
                if Employee."Long Term" then begin
                    ProgressWindow.Update(1, AppraisalHeader."Employee Name");
                    IanGeneerateEntriesForNextPeriod(AppraisalHeader, AppraisalCalendervar);
                end;
            until AppraisalHeader.Next = 0;
            ProgressWindow.Close();
        end;
    end;

    procedure IanUpdateTrainingNeeds(AppraisalHeader: Record "Appraisal Header")
    var
        TrainingNeed: Record "Training Need";
        WeaknessDevelopmentPlan: Record "Weakness Development Plan";
        HumanResourcesSetup: Record "Human Resources Setup";
        "No. Series": Codeunit "No. Series";
    begin
        WeaknessDevelopmentPlan.Reset();
        WeaknessDevelopmentPlan.SetRange("Appraisal No.", AppraisalHeader."Appraisal No");
        WeaknessDevelopmentPlan.SetRange("Employee No.", AppraisalHeader."Employee No");
        if WeaknessDevelopmentPlan.FindSet then begin
            repeat
                TrainingNeed.Init;
                HumanResourcesSetup.Get;
                HumanResourcesSetup.TestField("Training Need Nos");
                TrainingNeed."Document No" := "No. Series".GetNextNo(HumanResourcesSetup."Training Need Nos", Today, true);
                TrainingNeed.Description := WeaknessDevelopmentPlan."Training Need Description";
                TrainingNeed."From Appraisal" := true;
                TrainingNeed."Appraisal Calender" := AppraisalHeader."Appraisal Period";
                TrainingNeed."Employee Specific" := true;
                TrainingNeed."Employee No" := AppraisalHeader."Employee No";
                TrainingNeed."Employee Name" := AppraisalHeader."Employee Name";
                TrainingNeed."Training Category" := WeaknessDevelopmentPlan."Training Category";
                TrainingNeed."Proposed Trainer" := WeaknessDevelopmentPlan."Proposed Trainer";
                TrainingNeed.Insert;
            until WeaknessDevelopmentPlan.Next = 0;
        end;
    end;

    local procedure IanCreateAppraisalKRALines(EmployeeCode: Code[50]; AppraisalCode: Code[50];AppraisalCalendar:Code[40])
    var
        EmployeeAppraisalKRAs: Record "Employee Appraisal KRAs";
        KRAList: Record "KRA List";
        DepartmentLoc: Code[20];
        Department: Code[20];
        Directorate: Code[20];
        Emp: Record Employee;
        StrategicObjectives: Record "Strategic Objectives";
        AppCalendar: Record "Appraisal Calender";
    begin
        Emp.Get(EmployeeCode);
        Department := Emp."Global Dimension 2 Code";
        Directorate := Emp."Global Dimension 1 Code";
        IF (Department <> '') and (Directorate <> '') THEN begin
            AppCalendar.Get(AppraisalCalendar);
            StrategicObjectives.Reset();
            StrategicObjectives.SetRange("Strategic Objective Code", AppCalendar."Strategic Plan");
            if StrategicObjectives.FindSet() then begin
                repeat
                EmployeeAppraisalKRAs.Reset();
                EmployeeAppraisalKRAs.SetRange("Employee No", EmployeeCode);
                EmployeeAppraisalKRAs.SetRange("Appraisal No", AppraisalCode);
                EmployeeAppraisalKRAs.SetRange(KRA, StrategicObjectives."Strategic Objective");
                if not EmployeeAppraisalKRAs.FindFirst() then begin
                    EmployeeAppraisalKRAs.Init;
                    EmployeeAppraisalKRAs."Line No" := IanFindLastLineInKRALines(EmployeeCode, AppraisalCode) + 1;
                    EmployeeAppraisalKRAs.KRA := StrategicObjectives."Strategic Objective";
                    EmployeeAppraisalKRAs."Appraisal No" := AppraisalCode;
                    EmployeeAppraisalKRAs."Employee No" := EmployeeCode;
                    EmployeeAppraisalKRAs."Maximum Weight" := StrategicObjectives."Weight";
                    EmployeeAppraisalKRAs.Validate("Employee No");
                    EmployeeAppraisalKRAs.Applicable := true;
                    EmployeeAppraisalKRAs.Insert;
                end;
                until StrategicObjectives.Next = 0;
                exit;
            end

        end;
        KRAList.Reset();
        KRAList.SetRange("Appraisal Calendar", AppraisalCalendar);
        IF (Department <> '') and (Directorate <>'') THEN begin
            KRAList.SetRange(Department, Department);
            KRAList.SetRange("Global Dimension 1 Code", Directorate);
        end else
        if (Department <> '') and (Directorate = '') THEN begin
            KRAList.SetRange(Department, Department);
            KRAList.SetRange("Global Dimension 1 Code", '');
        end
        else if (Department = '') and (Directorate <> '') THEN begin
            KRAList.SetRange(Department, '');
            KRAList.SetRange("Global Dimension 1 Code", Directorate);
        end
        else if (Department = '') and (Directorate = '') THEN begin
            KRAList.SetRange(Department, '');
            KRAList.SetRange("Global Dimension 1 Code", '');
        end;
        if KRAList.FindSet then begin
            repeat
                EmployeeAppraisalKRAs.Reset();
                EmployeeAppraisalKRAs.SetRange("Employee No", EmployeeCode);
                EmployeeAppraisalKRAs.SetRange("Appraisal No", AppraisalCode);
                EmployeeAppraisalKRAs.SetRange(KRA, KRAList."KRA Description");
                if not EmployeeAppraisalKRAs.FindFirst() then begin
                    EmployeeAppraisalKRAs.Init;
                    EmployeeAppraisalKRAs."Line No" := IanFindLastLineInKRALines(EmployeeCode, AppraisalCode) + 1;
                    EmployeeAppraisalKRAs.KRA := KRAList."KRA Description";
                    EmployeeAppraisalKRAs."Appraisal No" := AppraisalCode;
                    EmployeeAppraisalKRAs."Employee No" := EmployeeCode;
                    EmployeeAppraisalKRAs."Maximum Weight" := KRAList.Weight;
                    EmployeeAppraisalKRAs.Validate("Employee No");
                    EmployeeAppraisalKRAs.Applicable := true;
                    EmployeeAppraisalKRAs.Insert;
                end;
            until KRAList.Next = 0;
        end;
    end;

    procedure IanCreateAppraisalCompetenceLines(EmployeeNo: Code[50]; AppraisalNo: Code[50])
    var
        EmployeeAppraisalCompetence: array[3] of Record "Employee Appraisal Competence";
        CompetenceCategories: Record "Competence Categories";
        LineNo: Integer;
        Employee: Record Employee;
        IsManager: Boolean;
        EvaluatedGrade: Integer;
        GrantApprovers: Record "Grant Approvers";
        ok: Boolean;
        IsGrade8: Boolean;
    begin
        IsManager := false;
        IsGrade8 := false;
        Employee.Get(EmployeeNo);
        ok := Evaluate(EvaluatedGrade, Employee.Grade);
        GrantApprovers.Reset();
        GrantApprovers.SetRange("Emp No", Employee."No.");
        GrantApprovers.SetRange(Level, GrantApprovers.Level::OverView);
        if GrantApprovers.FindFirst() then
            IsManager := true;

        if EvaluatedGrade >= 8 then
            IsGrade8 := true;

        CompetenceCategories.Reset();
        //CompetenceCategories.SetRange("Staff Category", CompetenceCategories."Staff Category"::Both);
        if IsManager or IsGrade8 then
            CompetenceCategories.Setfilter("Staff Category",'%1|%2', CompetenceCategories."Staff Category"::Managers,CompetenceCategories."Staff Category"::Both)
        else
            CompetenceCategories.Setfilter("Staff Category",'%1|%2', CompetenceCategories."Staff Category"::Staff,CompetenceCategories."Staff Category"::Both);
        if CompetenceCategories.FindSet then begin
            repeat
                EmployeeAppraisalCompetence[1].Init;
                EmployeeAppraisalCompetence[2].Reset();
                EmployeeAppraisalCompetence[2].SetCurrentKey("Line No");
                EmployeeAppraisalCompetence[2].SetAscending("Line No", true);
                if EmployeeAppraisalCompetence[2].FindLast then
                    LineNo := EmployeeAppraisalCompetence[2]."Line No" + 1
                else
                    LineNo := 1;
                EmployeeAppraisalCompetence[1]."Line No" := LineNo;
                EmployeeAppraisalCompetence[1]."Appraisal Code" := AppraisalNo;
                EmployeeAppraisalCompetence[1]."Employee Code" := EmployeeNo;
                EmployeeAppraisalCompetence[1].Category := CompetenceCategories.Category;
                EmployeeAppraisalCompetence[1]."Maximum Weigth" := CompetenceCategories."Maximum Weigth";
                if EmployeeAppraisalCompetence[1].Insert then
                    IanCreateAppraisalCompetenceBehaviourLines(EmployeeNo, AppraisalNo, LineNo, CompetenceCategories.Category, CompetenceCategories."Staff Category");
            until CompetenceCategories.Next = 0;
        end;
    end;

    procedure IanCreateAppraisalCompetenceBehaviourLines(EmployeeNo: Code[50]; AppraisalNo: Code[50]; CompetenceLineNo: Integer; CompetenceCategoryCode: Text; StaffCategory: Option Both,Staff,Managers)
    var
        EmployeeAppraisalCompetence: array[3] of Record "Employee Appraisal Behaviour";
        CompetenceCategories: Record "Competence Behaviour";
        LineNo: Integer;
    begin
        CompetenceCategories.Reset();
        CompetenceCategories.SetRange(Category, CompetenceCategoryCode);
        CompetenceCategories.SetRange("Staff Category", StaffCategory);
        if CompetenceCategories.FindSet then begin
            repeat
                EmployeeAppraisalCompetence[1].Init;
                EmployeeAppraisalCompetence[2].Reset();
                EmployeeAppraisalCompetence[2].SetCurrentKey("Line No");
                EmployeeAppraisalCompetence[2].SetAscending("Line No", true);
                if EmployeeAppraisalCompetence[2].FindLast then
                    LineNo := EmployeeAppraisalCompetence[2]."Line No" + 1
                else
                    LineNo := 1;
                EmployeeAppraisalCompetence[1]."Line No" := LineNo;
                EmployeeAppraisalCompetence[1]."Appraisal Code" := AppraisalNo;
                EmployeeAppraisalCompetence[1]."Employee No" := EmployeeNo;
                EmployeeAppraisalCompetence[1]."Category Line No" := CompetenceLineNo;
                EmployeeAppraisalCompetence[1].Weight := CompetenceCategories.Weigths;
                EmployeeAppraisalCompetence[1]."Behaviour Name" := CompetenceCategories.Behaviour;
                EmployeeAppraisalCompetence[1]."Behaviour Description" := CompetenceCategories."Behaviour Description";
                EmployeeAppraisalCompetence[1].Insert;
            until CompetenceCategories.Next = 0;
        end;
    end;

    local procedure IanFindLastLineInCompetenceLines(EmployeeNo: Code[50]; AppraisalNo: Code[50]): Integer
    var
        EmployeeAppraisalCompetence: Record "Employee Appraisal Competence";
        CompetenceCategories: Record "Competence Categories";
    begin
        EmployeeAppraisalCompetence.Reset();
        EmployeeAppraisalCompetence.SetRange("Appraisal Code", AppraisalNo);
        EmployeeAppraisalCompetence.SetRange("Employee Code", EmployeeNo);
        exit(EmployeeAppraisalCompetence.Count);

    end;

    local procedure IanFindLastLineInCompetenceBehaviourLines(EmployeeNo: Code[50]; AppraisalNo: Code[50]): Integer
    var
        EmployeeAppraisalCompetence: Record "Employee Appraisal Behaviour";
        CompetenceCategories: Record "Competence Categories";
    begin
        EmployeeAppraisalCompetence.Reset();
        EmployeeAppraisalCompetence.SetRange("Appraisal Code", AppraisalNo);
        EmployeeAppraisalCompetence.SetRange("Employee No", EmployeeNo);
        exit(EmployeeAppraisalCompetence.Count);

    end;

    local procedure IanFindLastLineInKRALines(EmployeeNo: Code[50]; AppraisalNo: Code[50]): Integer
    var
        EmployeeAppraisalKRA: Record "Employee Appraisal KRAs";
        CompetenceCategories: Record "Competence Categories";
    begin
        EmployeeAppraisalKRA.Reset();
        EmployeeAppraisalKRA.SetRange("Appraisal No", AppraisalNo);
        EmployeeAppraisalKRA.SetRange("Employee No", EmployeeNo);
        exit(EmployeeAppraisalKRA.Count);

    end;

    procedure IanGeneerateEntriesForPIP(AppraisalHeader: Record "Appraisal Header")
    var
        NewAppraisalHeader: Record "Appraisal Header" temporary;
        NewAppraisalHeaderReal: Record "Appraisal Header";
        HumanResourcesSetup: Record "Human Resources Setup";
        "No. Series": Codeunit "No. Series";
        EmployeeAppraisalKRAs: array[3] of Record "Employee Appraisal KRAs" temporary;
        EmployeeAppraisalKPIs: array[3] of Record "Employee Appraisal KPIs" temporary;
        NewEmployeeAppraisalKRAs: Record "Employee Appraisal KRAs" temporary;
        NewEmployeeAppraisalKPIs: Record "Employee Appraisal KPIs" temporary;
        EmployeeAppraisalKRAsCopy: Record "Employee Appraisal KRAs" temporary;
        EmployeeAppraisalKPIsCopy: Record "Employee Appraisal KPIs" temporary;
        NextProbationNo: Code[20];
        KraLineNo: Integer;
        KpiLineNo: Integer;
        EmployeeAppraisalKRAsReal: array[3] of Record "Employee Appraisal KRAs";
        EmployeeAppraisalKPIsReal: array[3] of Record "Employee Appraisal KPIs";
        NewEmployeeAppraisalKRAsReal: Record "Employee Appraisal KRAs";
        NewEmployeeAppraisalKPIsReal: Record "Employee Appraisal KPIs";
        EmployeeAppraisalKRAsCopyReal: Record "Employee Appraisal KRAs";
        EmployeeAppraisalKPIsCopyReal: Record "Employee Appraisal KPIs";
        EmpAppraisalKRAs: array[2] of Record "Employee Appraisal KRAs";
        EmplAppraisalKPIs: array[2] of Record "Employee Appraisal KPIs";
    begin
        HumanResourcesSetup.Get;

        NewAppraisalHeader.Init;
        NewAppraisalHeader.TransferFields(AppraisalHeader);
        NextProbationNo := "No. Series".GetNextNo(HumanResourcesSetup."Appraisal Nos", 0D, true);
        NewAppraisalHeader."Appraisal No" := NextProbationNo;
        NewAppraisalHeader."Supervisor Two Comments" := '';
        NewAppraisalHeader."Supervisor Rejection Comments" := '';
        NewAppraisalHeader."SupersorTwo Rejection Comments" := '';
        NewAppraisalHeader."Supervisor Overall Comments" := '';
        NewAppraisalHeader."Overall Score" := '';
        NewAppraisalHeader."Supervisor Rejection Comments" := '';
        NewAppraisalHeader."SupersorTwo Rejection Comments" := '';
        NewAppraisalHeader."Probation Recomended Action" := NewAppraisalHeader."Probation Recomended Action"::" ";
        NewAppraisalHeader."Recomended Action" := NewAppraisalHeader."Recomended Action"::" ";
        NewAppraisalHeader."Is Long Term" := false;
        NewAppraisalHeader."Is Perfomance Improvement" := true;
        NewAppraisalHeader."EY Appraisal Status" := NewAppraisalHeader."EY Appraisal Status"::"Appraisee Level";
        NewAppraisalHeader."Appraisal Start Date" := AppraisalHeader."EY End Date";
        NewAppraisalHeader."Appraisal End Date" := CalcDate('3M', AppraisalHeader."EY End Date");
        NewAppraisalHeader.Insert;

        NewAppraisalHeaderReal.TransferFields(NewAppraisalHeader);
        NewAppraisalHeaderReal.Insert;


        EmpAppraisalKRAs[1].Reset();
        EmpAppraisalKRAs[1].SetRange("Appraisal No", AppraisalHeader."Appraisal No");
        EmpAppraisalKRAs[1].SetRange("Employee No", AppraisalHeader."Employee No");
        if EmpAppraisalKRAs[1].FindSet then begin
            repeat
                EmployeeAppraisalKRAs[2].Init;
                EmployeeAppraisalKRAs[2]."Employee No" := EmpAppraisalKRAs[1]."Employee No";
                EmployeeAppraisalKRAs[2]."Appraisal No" := NextProbationNo;
                EmpAppraisalKRAs[2].Reset();
                EmpAppraisalKRAs[2].SetCurrentKey("Line No");
                EmpAppraisalKRAs[2].SetAscending("Line No", true);
                EmpAppraisalKRAs[2].FindLast;
                KraLineNo := EmpAppraisalKRAs[2]."Line No" + 1;
                EmployeeAppraisalKRAs[2]."Line No" := KraLineNo;
                EmployeeAppraisalKRAs[2].KRA := EmpAppraisalKRAs[1].KRA;
                EmployeeAppraisalKRAs[2]."Maximum Weight" := EmpAppraisalKRAs[1]."Maximum Weight";
                EmployeeAppraisalKRAs[2].Insert;



                EmployeeAppraisalKRAsReal[2].TransferFields(EmployeeAppraisalKRAs[2]);
                EmployeeAppraisalKRAsReal[2].Insert;



                EmplAppraisalKPIs[1].Reset();
                EmplAppraisalKPIs[1].SetRange("Appraisal No", AppraisalHeader."Appraisal No");
                EmplAppraisalKPIs[1].SetRange("Employee No", AppraisalHeader."Employee No");
                EmplAppraisalKPIs[1].SetRange("KRA Line No", EmpAppraisalKRAs[1]."Line No");
                if EmplAppraisalKPIs[1].FindSet then begin
                    repeat
                        EmployeeAppraisalKPIs[2].Init;
                        EmployeeAppraisalKPIs[2]."Employee No" := EmpAppraisalKRAs[1]."Employee No";
                        EmployeeAppraisalKPIs[2]."Appraisal No" := NextProbationNo;
                        EmplAppraisalKPIs[2].Reset();
                        EmplAppraisalKPIs[2].SetCurrentKey("Line No");
                        EmplAppraisalKPIs[2].SetAscending("Line No", true);
                        EmplAppraisalKPIs[2].FindLast;
                        KpiLineNo := EmplAppraisalKPIs[2]."Line No" + 1;
                        EmployeeAppraisalKPIs[2]."Line No" := KpiLineNo;
                        EmployeeAppraisalKPIs[2]."KRA Line No" := KraLineNo;
                        EmployeeAppraisalKPIs[2].Objective := EmplAppraisalKPIs[1].Objective;
                        EmployeeAppraisalKPIs[2].Weight := EmplAppraisalKPIs[1].Weight;
                        EmployeeAppraisalKPIs[2]."Appraisal No" := NextProbationNo;
                        EmployeeAppraisalKPIs[2].Agreement := EmployeeAppraisalKPIs[2].Agreement::Entirely;
                        EmployeeAppraisalKPIs[2].Insert;



                        EmployeeAppraisalKPIsReal[2].TransferFields(EmployeeAppraisalKPIs[2]);
                        EmployeeAppraisalKPIsReal[2].Insert;

                    until EmplAppraisalKPIs[1].Next = 0;
                end;
            until EmpAppraisalKRAs[1].Next = 0;
        end;
    end;

    procedure IanActionEmployeeOnProbation(AppraisalHeader: Record "Appraisal Header")
    var
        NewAppraisalHeader: Record "Appraisal Header";
        HumanResourcesSetup: Record "Human Resources Setup";
        "No. Series": Codeunit "No. Series";
        EmployeeAppraisalKRAs: Record "Employee Appraisal KRAs";
        EmployeeAppraisalKPIs: Record "Employee Appraisal KPIs";
        NewEmployeeAppraisalKRAs: Record "Employee Appraisal KRAs";
        NewEmployeeAppraisalKPIs: Record "Employee Appraisal KPIs";
        Employee: Record Employee;
        EmployeePayrollScales: Record "Employee Payroll Scales";
        UserSetup: Record "User Setup";
        EmployeeCopy: Record Employee;
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Subject: Text;
        Body: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        EmployeeExit: Record "Employee Exit";
    begin
        if Employee.Get(AppraisalHeader."Employee No") then begin
            if AppraisalHeader."Probation Recomended Action" in [AppraisalHeader."Probation Recomended Action"::"Extend Probation"] then begin
                Employee."Probation Period Extended" := true;
                Evaluate(Employee."Probation Extended By", '3M');
                Employee."New Probation Period End Date" := CalcDate('6M-1D', Employee."Employment Date");
                Employee.Validate("Probation Status", Employee."Probation Status"::Extended);
                Employee.Modify(true);

                IanGeneerateEntriesForExtensionofProbation(AppraisalHeader);
                Clear(Recepient);
                UserSetup.Reset();
                UserSetup.SetRange("Is HR Admin", true);
                if UserSetup.FindSet then begin
                    repeat
                        if EmployeeCopy.Get(UserSetup."Employee No.") then begin
                            Recepient.Add(EmployeeCopy."E-Mail");

                        end;
                    until UserSetup.Next = 0;
                end;
                Subject := 'Probation Extension';
                Body := 'Dear All' +
                                  '<br> This is to notify you that probation period of ' + Format(AppraisalHeader."Employee Name") +
                                  '  has been extended <br>Kindly log in to the erp and send an extension letter';
                IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
            end;

            if AppraisalHeader."Probation Recomended Action" in [AppraisalHeader."Probation Recomended Action"::Confirm] then begin
                Employee."Probation Period Extended" := false;
                Employee.Validate("Probation Status", Employee."Probation Status"::Confirmed);
                Employee.Modify(true);
                IanGenerateShortTermAppraisalForNewEmployees(AppraisalHeader);
                Clear(Recepient);
                UserSetup.Reset();
                UserSetup.SetRange("Perfomance Management", true);
                if UserSetup.FindSet then begin
                    repeat
                        if EmployeeCopy.Get(UserSetup."Employee No.") then begin
                            Recepient.Add(EmployeeCopy."Company E-Mail");

                        end;
                    until UserSetup.Next = 0;
                end;
                Subject := 'Probation Confirmation';
                Body := 'Dear All' +
                                  '<br> This is to notify you that probation period of ' + Format(AppraisalHeader."Employee Name") +
                                  ' has ended <br>Kindly log in to the erp and send a confirmation letter';
                IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
            end;

            if AppraisalHeader."Probation Recomended Action" in [AppraisalHeader."Probation Recomended Action"::Terminate] then begin
                Employee."Probation Period Extended" := false;
                Employee."Probation Status" := Employee."Probation Status"::Terminated;
                Employee.Modify(true);

                HumanResourcesSetup.Get;
                HumanResourcesSetup.TestField("Exit Nos");
                EmployeeExit.Insert;
                EmployeeExit."Exit No" := "No. Series".GetNextNo(HumanResourcesSetup."Exit Nos", 0D, true);
                EmployeeExit.Validate("Employee No", AppraisalHeader."Employee No");
                EmployeeExit.Insert;
            end;
        end;
    end;

    procedure IanGenerateShortTermAppraisalForNewEmployees(AppraisalHeader: Record "Appraisal Header")
    var
        AppraisalHeaderVar: Record "Appraisal Header" temporary;
        AppraisalHeaderVarReal: Record "Appraisal Header";
        "No. Series": Codeunit "No. Series";
        HumanResourceSetUp: Record "Human Resources Setup";
        PortalFactory: Codeunit "Portal Factory";
        NextProbationNo: Code[20];
        EmployeeAppraisalKRAs: array[3] of Record "Employee Appraisal KRAs" temporary;
        EmployeeAppraisalKPIs: array[3] of Record "Employee Appraisal KPIs" temporary;
        AppraisalCalender: Record "Appraisal Calender";
        KraLineNo: Integer;
        KpiLineNo: Integer;
        EmployeeAppraisalKRAsReal: array[3] of Record "Employee Appraisal KRAs";
        EmployeeAppraisalKPIsReal: array[3] of Record "Employee Appraisal KPIs";
        EmpAppraisalKRAs: array[2] of Record "Employee Appraisal KRAs";
        EmplAppraisalKPIs: array[2] of Record "Employee Appraisal KPIs";
    begin
        AppraisalHeaderVar.Init;
        HumanResourceSetUp.Get;
        AppraisalCalender.Reset();
        AppraisalCalender.SetRange("Current Calender", true);
        AppraisalCalender.findfirst();
        NextProbationNo := "No. Series".GetNextNo(HumanResourceSetUp."Appraisal Nos", 0D, true);
        AppraisalHeaderVar."Appraisal No" := NextProbationNo;
        AppraisalHeaderVar.Validate("Employee No", AppraisalHeader."Employee No");
        AppraisalHeaderVar."Appraisal Period" := AppraisalCalender."Calendar Code";
        AppraisalHeaderVar."Appraisal Start Date" := Today;
        AppraisalHeaderVar."Appraisal End Date" := AppraisalCalender."Period End Date";
        AppraisalHeaderVar."Goal Setting Start Date" := AppraisalCalender."Goal Setting Start Date";
        AppraisalHeaderVar."Goal Setting End Date" := AppraisalCalender."Goal Setting End Date";
        AppraisalHeaderVar."MY Start Date" := AppraisalCalender."Mid Year Appraisal Start Date";
        AppraisalHeaderVar."MY End Date" := AppraisalCalender."Mid Year Appraisal End Date";
        AppraisalHeaderVar."EY Start Date" := AppraisalCalender."EY Appraisal Start Date";
        AppraisalHeaderVar."EY End Date" := AppraisalCalender."EY Appraisal End Date";
        if PortalFactory.IanCanViewShortTermAppraisalModuleWhenLongTerm(AppraisalHeader."Employee No") then
            AppraisalHeaderVar."Is Short Term" := true
        else
            AppraisalHeaderVar."Is Long Term" := true;
        AppraisalHeaderVar.Insert;

        AppraisalHeaderVarReal.Init;
        AppraisalHeaderVarReal.TransferFields(AppraisalHeaderVar);
        AppraisalHeaderVarReal.Insert;



        IanCreateAppraisalCompetenceLines(AppraisalHeader."Employee No", NextProbationNo);

        EmpAppraisalKRAs[1].Reset();
        EmpAppraisalKRAs[1].SetRange("Appraisal No", AppraisalHeader."Appraisal No");
        EmpAppraisalKRAs[1].SetRange("Employee No", AppraisalHeader."Employee No");
        if EmpAppraisalKRAs[1].FindSet then begin
            repeat
                EmployeeAppraisalKRAs[2].Init;
                EmployeeAppraisalKRAs[2]."Employee No" := EmpAppraisalKRAs[1]."Employee No";
                EmployeeAppraisalKRAs[2]."Appraisal No" := NextProbationNo;
                EmpAppraisalKRAs[2].Reset();
                EmpAppraisalKRAs[2].SetCurrentKey("Line No");
                EmpAppraisalKRAs[2].SetAscending("Line No", true);
                EmpAppraisalKRAs[2].FindLast;
                KraLineNo := EmpAppraisalKRAs[2]."Line No" + 1;
                EmployeeAppraisalKRAs[2]."Line No" := KraLineNo;
                EmployeeAppraisalKRAs[2].KRA := EmpAppraisalKRAs[1].KRA;
                EmployeeAppraisalKRAs[2]."Maximum Weight" := EmpAppraisalKRAs[1]."Maximum Weight";
                EmployeeAppraisalKRAs[2].Insert;



                EmployeeAppraisalKRAsReal[2].TransferFields(EmployeeAppraisalKRAs[2]);
                EmployeeAppraisalKRAsReal[2].Insert;



                EmplAppraisalKPIs[1].Reset();
                EmplAppraisalKPIs[1].SetRange("Appraisal No", AppraisalHeader."Appraisal No");
                EmplAppraisalKPIs[1].SetRange("Employee No", AppraisalHeader."Employee No");
                EmplAppraisalKPIs[1].SetRange("KRA Line No", EmpAppraisalKRAs[1]."Line No");
                if EmplAppraisalKPIs[1].FindSet then begin
                    repeat
                        EmployeeAppraisalKPIs[2].Init;
                        EmployeeAppraisalKPIs[2]."Employee No" := EmpAppraisalKRAs[1]."Employee No";
                        EmployeeAppraisalKPIs[2]."Appraisal No" := NextProbationNo;
                        EmplAppraisalKPIs[2].Reset();
                        EmplAppraisalKPIs[2].SetCurrentKey("Line No");
                        EmplAppraisalKPIs[2].SetAscending("Line No", true);
                        EmplAppraisalKPIs[2].FindLast;
                        KpiLineNo := EmplAppraisalKPIs[2]."Line No" + 1;
                        EmployeeAppraisalKPIs[2]."Line No" := KpiLineNo;
                        EmployeeAppraisalKPIs[2].Target := EmplAppraisalKPIs[1].Target;
                        EmployeeAppraisalKPIs[2]."KRA Line No" := KraLineNo;
                        EmployeeAppraisalKPIs[2].Objective := EmplAppraisalKPIs[1].Objective;
                        EmployeeAppraisalKPIs[2].Weight := EmplAppraisalKPIs[1].Weight;
                        EmployeeAppraisalKPIs[2]."Appraisal No" := NextProbationNo;
                        EmployeeAppraisalKPIs[2].Agreement := EmployeeAppraisalKPIs[2].Agreement::Entirely;
                        EmployeeAppraisalKPIs[2].Insert;



                        EmployeeAppraisalKPIsReal[2].TransferFields(EmployeeAppraisalKPIs[2]);
                        EmployeeAppraisalKPIsReal[2].Insert;

                    until EmplAppraisalKPIs[1].Next = 0;
                end;
            until EmpAppraisalKRAs[1].Next = 0;
        end;
    end;

    procedure IanGeneerateEntriesForExtensionofProbation(AppraisalHeader: Record "Appraisal Header")
    var
        NewAppraisalHeader: Record "Appraisal Header" temporary;
        NewAppraisalHeaderReal: Record "Appraisal Header";
        HumanResourcesSetup: Record "Human Resources Setup";
        "No. Series": Codeunit "No. Series";
        PortalFactory: Codeunit "Portal Factory";
        NextProbationNo: Code[20];
        EmployeeAppraisalKRAs: array[3] of Record "Employee Appraisal KRAs" temporary;
        EmployeeAppraisalKPIs: array[3] of Record "Employee Appraisal KPIs" temporary;
        AppraisalCalender: Record "Appraisal Calender";
        KraLineNo: Integer;
        KpiLineNo: Integer;
        EmployeeAppraisalKRAsReal: array[3] of Record "Employee Appraisal KRAs";
        EmployeeAppraisalKPIsReal: array[3] of Record "Employee Appraisal KPIs";
        EmpAppraisalKRAs: array[3] of Record "Employee Appraisal KRAs";
        EmplAppraisalKPIs: array[3] of Record "Employee Appraisal KPIs";
    begin
        HumanResourcesSetup.Get;

        NewAppraisalHeader.Init;
        NewAppraisalHeader.TransferFields(AppraisalHeader);
        NewAppraisalHeader."Supervisor Two Comments" := '';
        NewAppraisalHeader."Supervisor Rejection Comments" := '';
        NewAppraisalHeader."SupersorTwo Rejection Comments" := '';
        NewAppraisalHeader."Supervisor Overall Comments" := '';
        NewAppraisalHeader."Overall Score" := '';
        NewAppraisalHeader."Supervisor Rejection Comments" := '';
        NewAppraisalHeader."SupersorTwo Rejection Comments" := '';
        NewAppraisalHeader."Probation Recomended Action" := NewAppraisalHeader."Probation Recomended Action"::" ";
        NextProbationNo := "No. Series".GetNextNo(HumanResourcesSetup."Appraisal Nos", 0D, true);
        NewAppraisalHeader."Appraisal No" := NextProbationNo;
        NewAppraisalHeader."New Employee" := true;
        NewAppraisalHeader."Goal Setting Status" := NewAppraisalHeader."Goal Setting Status"::New;
        NewAppraisalHeader."MY Appraisal Status" := NewAppraisalHeader."MY Appraisal Status"::" ";
        NewAppraisalHeader."EY Appraisal Status" := NewAppraisalHeader."EY Appraisal Status"::" ";
        NewAppraisalHeader."Appraisal Start Date" := CalcDate('1D', AppraisalHeader."Appraisal End Date");
        NewAppraisalHeader."Appraisal End Date" := CalcDate('3M', AppraisalHeader."Appraisal End Date");
        NewAppraisalHeader.Insert;

        NewAppraisalHeaderReal.Init;
        NewAppraisalHeaderReal.TransferFields(NewAppraisalHeader);
        NewAppraisalHeaderReal.Insert;

        IanCreateAppraisalCompetenceLines(AppraisalHeader."Employee No", NextProbationNo);

        EmpAppraisalKRAs[1].Reset();
        EmpAppraisalKRAs[1].SetRange("Appraisal No", AppraisalHeader."Appraisal No");
        EmpAppraisalKRAs[1].SetRange("Employee No", AppraisalHeader."Employee No");
        if EmpAppraisalKRAs[1].FindSet then begin
            repeat
                EmployeeAppraisalKRAs[2].Init;
                EmployeeAppraisalKRAs[2]."Employee No" := EmpAppraisalKRAs[1]."Employee No";
                EmployeeAppraisalKRAs[2]."Appraisal No" := NextProbationNo;
                EmpAppraisalKRAs[2].Reset();
                EmpAppraisalKRAs[2].SetCurrentKey("Line No");
                EmpAppraisalKRAs[2].SetAscending("Line No", true);
                EmpAppraisalKRAs[2].FindLast;
                KraLineNo := EmpAppraisalKRAs[2]."Line No" + 1;
                EmployeeAppraisalKRAs[2]."Line No" := KraLineNo;
                EmployeeAppraisalKRAs[2].KRA := EmpAppraisalKRAs[1].KRA;
                EmployeeAppraisalKRAs[2]."Maximum Weight" := EmpAppraisalKRAs[1]."Maximum Weight";
                EmployeeAppraisalKRAs[2].Insert;



                EmployeeAppraisalKRAsReal[2].TransferFields(EmployeeAppraisalKRAs[2]);
                EmployeeAppraisalKRAsReal[2].Insert;



                EmplAppraisalKPIs[1].Reset();
                EmplAppraisalKPIs[1].SetRange("Appraisal No", AppraisalHeader."Appraisal No");
                EmplAppraisalKPIs[1].SetRange("Employee No", AppraisalHeader."Employee No");
                EmplAppraisalKPIs[1].SetRange("KRA Line No", EmpAppraisalKRAs[1]."Line No");
                if EmplAppraisalKPIs[1].FindSet then begin
                    repeat
                        EmployeeAppraisalKPIs[2].Init;
                        EmployeeAppraisalKPIs[2]."Employee No" := EmpAppraisalKRAs[1]."Employee No";
                        EmployeeAppraisalKPIs[2]."Appraisal No" := NextProbationNo;
                        EmplAppraisalKPIs[2].Reset();
                        EmplAppraisalKPIs[2].SetCurrentKey("Line No");
                        EmplAppraisalKPIs[2].SetAscending("Line No", true);
                        EmplAppraisalKPIs[2].FindLast;
                        KpiLineNo := EmplAppraisalKPIs[2]."Line No" + 1;
                        EmployeeAppraisalKPIs[2]."Line No" := KpiLineNo;
                        EmployeeAppraisalKPIs[2].Target := EmplAppraisalKPIs[1].Target;
                        EmployeeAppraisalKPIs[2]."KRA Line No" := KraLineNo;
                        EmployeeAppraisalKPIs[2].Objective := EmplAppraisalKPIs[1].Objective;
                        EmployeeAppraisalKPIs[2].Weight := EmplAppraisalKPIs[1].Weight;
                        EmployeeAppraisalKPIs[2]."Appraisal No" := NextProbationNo;
                        EmployeeAppraisalKPIs[2].Agreement := EmployeeAppraisalKPIs[2].Agreement::Entirely;
                        EmployeeAppraisalKPIs[2].Insert;



                        EmployeeAppraisalKPIsReal[2].TransferFields(EmployeeAppraisalKPIs[2]);
                        EmployeeAppraisalKPIsReal[2].Insert;

                    until EmplAppraisalKPIs[1].Next = 0;
                end;
            until EmpAppraisalKRAs[1].Next = 0;
        end;
    end;

    procedure IanGeneerateEntriesForNextPeriod(AppraisalHeader: Record "Appraisal Header"; AppraisalCalender: Record "Appraisal Calender")
    var
        NewAppraisalHeader: Record "Appraisal Header" temporary;
        NewAppraisalHeaderReal: Record "Appraisal Header";
        HumanResourcesSetup: Record "Human Resources Setup";
        "No. Series": Codeunit "No. Series";
        PortalFactory: Codeunit "Portal Factory";
        NextProbationNo: Code[20];
        EmployeeAppraisalKRAs: array[3] of Record "Employee Appraisal KRAs" temporary;
        EmployeeAppraisalKPIs: array[3] of Record "Employee Appraisal KPIs" temporary;
        KraLineNo: Integer;
        KpiLineNo: Integer;
        EmployeeAppraisalKRAsReal: array[3] of Record "Employee Appraisal KRAs";
        EmployeeAppraisalKPIsReal: array[3] of Record "Employee Appraisal KPIs";
        EmpAppraisalKRAs: array[3] of Record "Employee Appraisal KRAs";
        EmplAppraisalKPIs: array[3] of Record "Employee Appraisal KPIs";
    begin
        HumanResourcesSetup.Get;
        NewAppraisalHeader.Init;
        NewAppraisalHeader.TransferFields(AppraisalHeader);
        NewAppraisalHeader."Supervisor Two Comments" := '';
        NewAppraisalHeader."Supervisor Rejection Comments" := '';
        NewAppraisalHeader."SupersorTwo Rejection Comments" := '';
        NewAppraisalHeader."Supervisor Overall Comments" := '';
        NewAppraisalHeader."Overall Score" := '';
        NewAppraisalHeader."Supervisor Rejection Comments" := '';
        NewAppraisalHeader."SupersorTwo Rejection Comments" := '';
        NewAppraisalHeader."Mid Year Employee Comment" := '';
        NewAppraisalHeader."Supersor Two Mid Year Comments" := '';
        NewAppraisalHeader."SupervisorOne MidYear Comments" := '';
        NewAppraisalHeader."Mid Year Overrall rating" := '';
        NewAppraisalHeader."Probation Recomended Action" := NewAppraisalHeader."Probation Recomended Action"::" ";
        NextProbationNo := "No. Series".GetNextNo(HumanResourcesSetup."Appraisal Nos", 0D, true);
        NewAppraisalHeader."Appraisal No" := NextProbationNo;
        NewAppraisalHeader."Is Long Term" := true;
        NewAppraisalHeader."Is Short Term" := false;
        NewAppraisalHeader."Goal Setting Status" := NewAppraisalHeader."Goal Setting Status"::New;
        NewAppraisalHeader."MY Appraisal Status" := NewAppraisalHeader."MY Appraisal Status"::" ";
        NewAppraisalHeader."EY Appraisal Status" := NewAppraisalHeader."EY Appraisal Status"::" ";
        NewAppraisalHeader."Appraisal Start Date" := AppraisalCalender."Period Start Date";
        NewAppraisalHeader."Appraisal End Date" := AppraisalCalender."Period End Date";
        NewAppraisalHeader."Goal Setting Start Date" := AppraisalCalender."Goal Setting Start Date";
        NewAppraisalHeader."Goal Setting End Date" := AppraisalCalender."Goal Setting End Date";
        NewAppraisalHeader."MY Start Date" := AppraisalCalender."Mid Year Appraisal Start Date";
        NewAppraisalHeader."MY End Date" := AppraisalCalender."Mid Year Appraisal End Date";
        NewAppraisalHeader."EY Start Date" := AppraisalCalender."EY Appraisal Start Date";
        NewAppraisalHeader."EY End Date" := AppraisalCalender."EY Appraisal End Date";
        NewAppraisalHeader."Created On" := Today;
        NewAppraisalHeader."Created By" := UserId;
        NewAppraisalHeader."Appraisal Period" := AppraisalCalender."Calendar Code";
        NewAppraisalHeader.Insert;
        NewAppraisalHeaderReal.Init;
        NewAppraisalHeaderReal.TransferFields(NewAppraisalHeader);
        NewAppraisalHeaderReal.Insert;
        IanCreateAppraisalCompetenceLines(AppraisalHeader."Employee No", NextProbationNo);
        CopyKRAs(AppraisalHeader,NewAppraisalHeaderReal);
       // end;
        // EmpAppraisalKRAs[1].Reset();
        // EmpAppraisalKRAs[1].SetRange("Appraisal No", AppraisalHeader."Appraisal No");
        // EmpAppraisalKRAs[1].SetRange("Employee No", AppraisalHeader."Employee No");
        // if EmpAppraisalKRAs[1].FindSet then begin
        //     repeat
        //         EmployeeAppraisalKRAs[2].Init;
        //         EmployeeAppraisalKRAs[2]."Employee No" := EmpAppraisalKRAs[1]."Employee No";
        //         EmployeeAppraisalKRAs[2]."Appraisal No" := NextProbationNo;
        //         KraLineNo := GetKRALineNo();
        //         EmployeeAppraisalKRAs[2]."Line No" := KraLineNo;
        //         EmployeeAppraisalKRAs[2].KRA := EmpAppraisalKRAs[1].KRA;
        //         EmployeeAppraisalKRAs[2]."Maximum Weight" := EmpAppraisalKRAs[1]."Maximum Weight";
        //         EmployeeAppraisalKRAs[2].Insert;
        //         EmployeeAppraisalKRAsReal[2].Init();
        //         EmployeeAppraisalKRAsReal[2].TransferFields(EmployeeAppraisalKRAs[1], false);
        //         EmployeeAppraisalKRAsReal[2]."Line No" := GetKRALineNo();
        //         EmployeeAppraisalKRAsReal[2]."Appraisal No" := EmployeeAppraisalKRAs[2]."Appraisal No";
        //         EmployeeAppraisalKRAsReal[2]."Employee No" := EmployeeAppraisalKRAs[2]."Employee No";
        //         EmployeeAppraisalKRAsReal[2].Insert;
        //         EmplAppraisalKPIs[1].Reset();
        //         EmplAppraisalKPIs[1].SetRange("Appraisal No", AppraisalHeader."Appraisal No");
        //         EmplAppraisalKPIs[1].SetRange("Employee No", AppraisalHeader."Employee No");
        //         EmplAppraisalKPIs[1].SetRange("KRA Line No", EmpAppraisalKRAs[1]."Line No");
        //         if EmplAppraisalKPIs[1].FindSet then begin
        //             repeat
        //                 EmployeeAppraisalKPIs[2].Init;
        //                 EmployeeAppraisalKPIs[2]."Employee No" := EmpAppraisalKRAs[1]."Employee No";
        //                 EmployeeAppraisalKPIs[2]."Appraisal No" := NextProbationNo;
        //                 EmployeeAppraisalKPIs[2]."Line No" := GetKPILineNo();
        //                 EmployeeAppraisalKPIs[2].Target := EmplAppraisalKPIs[1].Target;
        //                 EmployeeAppraisalKPIs[2]."KRA Line No" := KraLineNo;
        //                 EmployeeAppraisalKPIs[2].Objective := EmplAppraisalKPIs[1].Objective;
        //                 EmployeeAppraisalKPIs[2].Weight := EmplAppraisalKPIs[1].Weight;
        //                 EmployeeAppraisalKPIs[2]."Appraisal No" := NextProbationNo;
        //                 EmployeeAppraisalKPIs[2]."Target Status" := EmployeeAppraisalKPIs[2]."Target Status"::"Not Achieved";
        //                 EmployeeAppraisalKPIs[2].Agree := true;
        //                 EmployeeAppraisalKPIs[2].Insert;
        //                 EmployeeAppraisalKPIsReal[2].Init();
        //                 EmployeeAppraisalKPIsReal[2].TransferFields(EmployeeAppraisalKPIs[1], false);
        //                 EmployeeAppraisalKPIsReal[2]."Line No" := GetKPILineNo();
        //                 EmployeeAppraisalKPIsReal[2]."Appraisal No" := EmployeeAppraisalKPIs[2]."Appraisal No";
        //                 EmployeeAppraisalKPIsReal[2]."Employee No" := EmployeeAppraisalKPIs[2]."Employee No";
        //                 EmployeeAppraisalKPIsReal[2].Insert;
        //             until EmplAppraisalKPIs[1].Next = 0;
        //         end;
        //     until EmpAppraisalKRAs[1].Next = 0;
        // end;
    end;

    procedure CopyKRAs(PrevAppraisalHeader: Record "Appraisal Header"; NewAppraisalHeader: Record "Appraisal Header")
    var
        EmpAppraisalKRAs: Record "Employee Appraisal KRAs";
        CurrentEmpAppraisalKRAs: Record "Employee Appraisal KRAs";
        NewEmpAppraisalKRAs: Record "Employee Appraisal KRAs";
    begin
        EmpAppraisalKRAs.Reset();
        EmpAppraisalKRAs.SetRange("Appraisal No", NewAppraisalHeader."Appraisal No");
        EmpAppraisalKRAs.SetRange("Employee No", NewAppraisalHeader."Employee No");
        if NewEmpAppraisalKRAs.FindSet() then
            EmpAppraisalKRAs.DeleteAll(true);
        CurrentEmpAppraisalKRAs.Reset();
        CurrentEmpAppraisalKRAs.SetRange("Employee No", PrevAppraisalHeader."Employee No");
        CurrentEmpAppraisalKRAs.SetRange("Appraisal No", PrevAppraisalHeader."Appraisal No");
        CurrentEmpAppraisalKRAs.SetRange(Applicable, true);
        if CurrentEmpAppraisalKRAs.FindSet() then begin
            repeat
                NewEmpAppraisalKRAs.Init();
                NewEmpAppraisalKRAs."Appraisal No" := NewAppraisalHeader."Appraisal No";
                NewEmpAppraisalKRAs."Employee No" := NewAppraisalHeader."Employee No";
                NewEmpAppraisalKRAs."Line No" := CurrentEmpAppraisalKRAs."Line No";
                NewEmpAppraisalKRAs.KRA := CurrentEmpAppraisalKRAs.KRA;
                NewEmpAppraisalKRAs."Perfomance Level" := CurrentEmpAppraisalKRAs."Perfomance Level";
                NewEmpAppraisalKRAs."Perfomance Comment" := CurrentEmpAppraisalKRAs."Perfomance Comment";
                NewEmpAppraisalKRAs.Applicable := true;
                if NewEmpAppraisalKRAs.Insert() then
                    CopyKPIs(CurrentEmpAppraisalKRAs, NewAppraisalHeader);
            until CurrentEmpAppraisalKRAs.Next() = 0;
        end;
    end;

    procedure CopyKPIs(EmpAppraisalKRAs: Record "Employee Appraisal KRAs"; NewAppraisalHeader: Record "Appraisal Header")
    var
        NewEmplAppraisalKPIs: Record "Employee Appraisal KPIs";
        EmplAppraisalKPIs: Record "Employee Appraisal KPIs";
    begin
        EmplAppraisalKPIs.Reset();
        EmplAppraisalKPIs.SetRange("Appraisal No", EmpAppraisalKRAs."Appraisal No");
        EmplAppraisalKPIs.SetRange("Employee No", EmpAppraisalKRAs."Employee No");
        EmplAppraisalKPIs.SetRange("KRA Line No", EmpAppraisalKRAs."Line No");
        if EmplAppraisalKPIs.FindSet() then begin
            repeat
                NewEmplAppraisalKPIs.Init();
                NewEmplAppraisalKPIs."Employee No" := NewAppraisalHeader."Employee No";
                NewEmplAppraisalKPIs."Appraisal No" := NewAppraisalHeader."Appraisal No";
                NewEmplAppraisalKPIs."KRA Line No" := EmpAppraisalKRAs."Line No";
                NewEmplAppraisalKPIs.Objective := EmplAppraisalKPIs.Objective;
                NewEmplAppraisalKPIs."Line No" := EmplAppraisalKPIs."Line No";
                NewEmplAppraisalKPIs.Insert(true);
            until EmplAppraisalKPIs.Next() = 0;
        end;
    end;

    procedure GetKPILineNo() LineNo: Integer
    var
        KPIS: Record "Employee Appraisal KPIs";
    begin
        KPIS.Reset();
        KPIS.SetAscending("Line No", true);
        if KPIS.FindLast() then
            LineNo := KPIS."Line No" + 1
        else
            LineNo := 1;
        exit(LineNo);
    end;

    procedure GetKRALineNo() LineNo: Integer
    var
        KRAs: Record "Employee Appraisal KRAs";
    begin
        KRAs.Reset();
        KRAs.SetAscending("Line No", true);
        if KRAs.FindLast() then
            LineNo := KRAs."Line No" + 1
        else
            LineNo := 1;
        exit(LineNo);
    end;

    Procedure GetAppraisalRating(Score:Decimal;MaximumScore:Decimal) Rating:Text[50]
    var
    AppraisalRating: Record "Appraisal Ratings";
    Percentage: Decimal;
    begin
        if Score > MaximumScore then
        Error('Score %1 is greater than Maximum Score %2',Score,MaximumScore);
           // Score := MaximumScore;
        Percentage :=0;
         if MaximumScore <> 0 then
        Percentage := (Score / MaximumScore) * 100;
        AppraisalRating.Reset();
        AppraisalRating.SetCurrentKey("Lower Limit");
        AppraisalRating.Setfilter("Lower Limit", '<=%1', Percentage);
        AppraisalRating.Setfilter("Upper Limit", '>=%1', Percentage);
        if AppraisalRating.FindFirst() then begin
            Rating := AppraisalRating.Rating;
            exit(Rating);
        end else
            Rating := '';
    end;

    Procedure GetMinimumRateScore(Rating: Text[50]): Decimal
    var
        AppraisalRating: Record "Appraisal Ratings";
        Percentage: Decimal;
    begin
        AppraisalRating.Reset();
        AppraisalRating.SetCurrentKey("Lower Limit");
        AppraisalRating.SetRange(Rating, Rating);
        if AppraisalRating.FindFirst() then begin
            Percentage := AppraisalRating."Lower Limit";
            exit(Percentage);
        end else
            Percentage := 0;
    end;

    procedure GetTargetSettingGuide(CalendarCode:Code[40])TargetSettingGuide:Text
    var
        AppraisalCalender: Record "Appraisal Calender";
        
    begin
    AppraisalCalender.Reset();
    AppraisalCalender.SetRange("Calendar Code", CalendarCode);
    if AppraisalCalender.FindFirst() then begin
        TargetSettingGuide := AppraisalCalender.GetTargetSettingGuide();
    end else
        TargetSettingGuide := '';
    end;

     local Procedure CheckCalenderPeriod(AppraisalHeader: Record "Appraisal Header")
    var
        AppraisalCalender: Record "Appraisal Calender";
    begin
        AppraisalCalender.Reset();
        AppraisalCalender.SetRange("Calendar Code", AppraisalHeader."Appraisal Period");
        if AppraisalCalender.findfirst() then begin
            case AppraisalHeader."Goal Setting Status" of
                AppraisalHeader."Goal Setting Status"::New,
                AppraisalHeader."Goal Setting Status"::"Supervisor Two",
                AppraisalHeader."Goal Setting Status"::"Supervisor Level":
                    begin
                        if AppraisalCalender."Goal Setting End Date" < Today then
                            Error('Goal Setting End Date for the period %1 has passed', AppraisalCalender."Calendar Description");
                    end;
            end;
            case AppraisalHeader."MY Appraisal Status" of
                AppraisalHeader."MY Appraisal Status"::"Appraisee Level",
                AppraisalHeader."MY Appraisal Status"::"Agreement Level",
                AppraisalHeader."MY Appraisal Status"::"Supervisor Two",
                AppraisalHeader."MY Appraisal Status"::"Supervisor Level":
                    begin
                        if AppraisalCalender."Mid Year Appraisal End Date" < Today then
                            Error('Mid Year Appraisal End Date for the period %1 has passed', AppraisalCalender."Calendar Description");
                    end;
            end;
            case AppraisalHeader."EY Appraisal Status" of
                AppraisalHeader."EY Appraisal Status"::"Appraisee Level",
                AppraisalHeader."EY Appraisal Status"::"Agreement Level",
                AppraisalHeader."EY Appraisal Status"::"Supervisor Two",
                AppraisalHeader."EY Appraisal Status"::"Supervisor Level":
                    begin
                        if AppraisalCalender."EY Appraisal End Date" < Today then
                            Error('End Date for the EY appraisal period %1 has passed', AppraisalCalender."Calendar Description");
                    end;
            end;
        end;
    end;
}

