codeunit 52203477 "Portal Factory"
{
    Permissions = tabledata "Approval Entry" = rmid;
    trigger OnRun()
    begin
     
    end;

    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";

        ApprovalsMgmtCust: Codeunit "Approvals Mgmt. Ext";
        ChangeRequestManagement: Codeunit "Change Request Management";
        TextToCOnvert: BigText;
        TextToPass: Text;
        Text0001: Label '\\keklf-hrm52\cogri\My Reports\';

    local procedure GetEntryNo() EntryNo: Integer
    var
        ApprovalCommentLines: Record "Approval Comment Line";
    begin
        ApprovalCommentLines.Reset();
        if ApprovalCommentLines.FindLast() then
            EntryNo := ApprovalCommentLines."Entry No." + 1
        else
            EntryNo := 1;
        exit(EntryNo);
    end;

    procedure CreateRejectionComments(DocumentNo: Code[20]; RecordIDToApprove: Code[50]; TableID: Integer; Comment: Text[1000])
    var
        ApprovalCommentLines: Record "Approval Comment Line";
        Ok: Boolean;
    begin
        ApprovalCommentLines.Init();
        ApprovalCommentLines."Entry No." := GetEntryNo();
        ApprovalCommentLines."Document No." := DocumentNo;
        ApprovalCommentLines."Table ID" := TableID;
        ok := Evaluate(ApprovalCommentLines."Record ID to Approve", RecordIDToApprove);
        ApprovalCommentLines.Comment := Comment;
        ApprovalCommentLines.Insert();
    end;
    //[Scope('Personalization')]
    procedure IanSendImprestForApproval(ApplicationNo: Code[50]; ApprovalUrl: Text; SendMail: Boolean)
    var
        RequestHeader: Record "Request Header";
        Attachements: Record Attachements;
        ImprestPurpose: Record "Imprest Purpose";
    begin
        if RequestHeader.Get(ApplicationNo) then begin
            IanCheckForRequiredFields(RequestHeader);
            if ApprovalsMgmtCust.CheckRequestHeaderApprovalsWorkflowEnabled(RequestHeader) then
                ApprovalsMgmtCust.OnSendRequestHeaderForApproval(RequestHeader);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanCancelImprestForApproval(ApplicationNo: Code[50])
    var
        RequestHeader: Record "Request Header";
    begin
        if RequestHeader.Get(ApplicationNo) then begin
            if ApprovalsMgmtCust.CheckRequestHeaderApprovalsWorkflowEnabled(RequestHeader) then
                ApprovalsMgmtCust.OnCancelRequestHeaderApprovalRequest(RequestHeader);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanApproveImprest(ApplicationNo: Code[50])
    var
        RequestHeader: Record "Request Header";
        ApprovalEntry: Record "Approval Entry";
        RecID: RecordID;
    begin
        RequestHeader.Get(ApplicationNo);
        RecID := RequestHeader.RecordId;
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", ApplicationNo);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        ApprovalEntry.SetRange("Record ID to Approve", RecID);
        if ApprovalEntry.FindFirst() then begin
            ApprovalEntry.SetRecFilter;
            ApprovalsMgmt.ApproveApprovalRequests(ApprovalEntry);
        end;
    end;


    //[Scope('Personalization')]
    procedure IanRejectImprest(ApplicationNo: Code[50])
    var
        RequestHeader: Record "Request Header";
        ApprovalCommentLine: Record "Approval Comment Line";
    begin
        if RequestHeader.Get(ApplicationNo) then begin
            ApprovalCommentLine.Reset();
            ApprovalCommentLine.SetRange("Document No.", ApplicationNo);
            if not ApprovalCommentLine.FindFirst() then
                Error('You have to specify a comment');
            ApprovalsMgmt.RejectRecordApprovalRequest(RequestHeader.RecordId);
        end;
    end;

    local procedure IanCheckForRequiredFields(RequestHeader: Record "Request Header")
    var
        Attachements: Record Attachements;
        ImprestPurpose: Record "Imprest Purpose";
        HumanResourcesSetup: Record "Human Resources Setup";
    begin
        if RequestHeader."Request Type" in [RequestHeader."Request Type"::"Salary Advance"] then begin
            RequestHeader.TestField("Amount Requested");
            RequestHeader.TestField("Purpose Code");
            if ImprestPurpose.Get(RequestHeader."Purpose Code") then
                if ImprestPurpose."Requires Attachment" = true then begin
                    Attachements.Reset();
                    Attachements.SetRange("Document No", RequestHeader."No.");
                    Attachements.SetFilter("File path", '<>%1', '');
                    if not Attachements.FindFirst() then
                        Error('This application requires attachment');
                end;
            //          HumanResourcesSetup.GET;
            //          IF DATE2DMY(TODAY,1)>=HumanResourcesSetup."Cut off Date S Advance" THEN
            //            ERROR('No applications past %1th of the month is allowed',HumanResourcesSetup."Cut off Date S Advance");
        end;
    end;

    local procedure "***********Leave**************"()
    begin
    end;

    //[Scope('Personalization')]
    procedure IanSendLeaveForApproval(ApplicationNo: Code[50]; ApprovalUrl: Text; SendMail: Boolean)
    var
        LeaveApplication: Record "leave Application";
    begin
        if LeaveApplication.Get(ApplicationNo) then begin
            if LeaveApplication."Nature of Application" in [LeaveApplication."Nature of Application"::"Leave Appliction"] then begin
                LeaveApplication.TestField(Days);
                LeaveApplication.TestField("Start Date");
            end;
            if ApprovalsMgmtCust.CheckLeaveAppApprovalsWorkflowEnabled(LeaveApplication) then
                ApprovalsMgmtCust.OnSendLeaveAppForApproval(LeaveApplication);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanCancelLeaveApprovalRequest(ApplicationNo: Code[50])
    var
        LeaveApplication: Record "leave Application";
    begin
        if LeaveApplication.Get(ApplicationNo) then begin
            if ApprovalsMgmtCust.CheckLeaveAppApprovalsWorkflowEnabled(LeaveApplication) then
                ApprovalsMgmtCust.OnCancelLeaveAppApprovalRequest(LeaveApplication);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanApproveLeave(ApplicationNo: Code[50])
    var
        LeaveApplication: Record "leave Application";
        ApprovalEntry: Record "Approval Entry";
    begin
        LeaveApplication.Get(ApplicationNo);
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", ApplicationNo);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        ApprovalEntry.SetRange("Record ID to Approve", LeaveApplication.RecordId);
        if ApprovalEntry.FindFirst() then begin
            ApprovalEntry.SetRecFilter;
            ApprovalsMgmt.ApproveApprovalRequests(ApprovalEntry);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanRejectLeave(ApplicationNo: Code[50])
    var
        LeaveApplication: Record "leave Application";
        ApprovalEntry: Record "Approval Entry";
    begin
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", ApplicationNo);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        if ApprovalEntry.FindFirst() then begin
            ApprovalEntry.SetRecFilter;
            ApprovalsMgmt.RejectApprovalRequests(ApprovalEntry);
        end
    end;

    local procedure "***********Leave Recall**************"()
    begin
    end;

    //[Scope('Personalization')]
    procedure IanSendLeaveRecallForApproval(ApplicationNo: Code[50]; ApprovalUrl: Text; SendMail: Boolean)
    var
        LeaveApplication: Record "leave Recall";
    begin
        if LeaveApplication.Get(ApplicationNo) then begin
            if ApprovalsMgmtCust.CheckLeaveRecallApprovalsWorkflowEnabled(LeaveApplication) then
                ApprovalsMgmtCust.OnSendLeaveRecallForApproval(LeaveApplication);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanCancelLeaveRecallApprovalRequest(ApplicationNo: Code[50])
    var
        LeaveApplication: Record "leave Recall";
    begin
        if LeaveApplication.Get(ApplicationNo) then begin
            if ApprovalsMgmtCUst.CheckLeaveRecallApprovalsWorkflowEnabled(LeaveApplication) then
                ApprovalsMgmtCUst.OnCancelLeaveRecallApprovalRequest(LeaveApplication);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanApproveLeaveRecall(ApplicationNo: Code[50])
    var
        LeaveApplication: Record "leave Recall";
        ApprovalEntry: Record "Approval Entry";
    begin
        LeaveApplication.Get(ApplicationNo);
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", ApplicationNo);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        ApprovalEntry.SetRange("Record ID to Approve", LeaveApplication.RecordId);
        if ApprovalEntry.FindFirst() then begin
            ApprovalEntry.SetRecFilter;
            ApprovalsMgmt.ApproveApprovalRequests(ApprovalEntry);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanRejectLeaveRecall(ApplicationNo: Code[50])
    var
        LeaveApplication: Record "leave Recall";
        ApprovalEntry: Record "Approval Entry";
    begin
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", ApplicationNo);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        if ApprovalEntry.FindFirst() then begin
            ApprovalEntry.SetRecFilter;
            ApprovalsMgmt.RejectApprovalRequests(ApprovalEntry);
        end;
    end;

    local procedure "***********Medical**************"()
    begin
    end;

    local procedure "***********OverTime**************"()
    begin
    end;

    //[Scope('Personalization')]
    procedure IanSendOverTimeForApproval(ApplicationNo: Code[50]; ApprovalUrl: Text; SendMail: Boolean)
    var
        OverTime: Record "Employee Overtime Application";
    begin
        if OverTime.Get(ApplicationNo) then begin
            IanCheckForLines(ApplicationNo);

            if ApprovalsMgmtCust.CheckOvertimeApplicationApprovalsWorkflowEnabled(OverTime) then
                ApprovalsMgmtCust.OnSendOvertimeApplicationForApproval(OverTime);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanCancelOverTimeApprovalRequest(ApplicationNo: Code[50])
    var
        OverTime: Record "Employee Overtime Application";
    begin
        if OverTime.Get(ApplicationNo) then begin
            if ApprovalsMgmtCust.CheckOvertimeApplicationApprovalsWorkflowEnabled(OverTime) then
                ApprovalsMgmtCust.OnCancelOvertimeApplicationApprovalRequest(OverTime);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanApproveOverTime(ApplicationNo: Code[20])
    var
        OverTime: Record "Employee Overtime Application";
        ApprovalEntry: Record "Approval Entry";
        RecID: RecordId;
    begin
        OverTime.Get(ApplicationNo);
        RecID := OverTime.RecordId;
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", ApplicationNo);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        ApprovalEntry.SetRange("Record ID to Approve", RecID);
        if ApprovalEntry.FindFirst() then begin
            ApprovalEntry.SetRecFilter;
            ApprovalsMgmt.ApproveApprovalRequests(ApprovalEntry);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanRejectOverTime(ApplicationNo: Code[50])
    var
        OverTime: Record "Employee Overtime Application";
        ApprovalEntry: Record "Approval Entry";
    begin
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", ApplicationNo);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        if ApprovalEntry.FindFirst() then begin
            ApprovalEntry.SetRecFilter;
            ApprovalsMgmt.RejectApprovalRequests(ApprovalEntry);
        end;
    end;

    local procedure IanCheckForLines(OTNo: Code[20])
    var
        OvertimeLines: Record "Overtime Lines";
        EmployeeOvertimeApplication: Record "Employee Overtime Application";
        HumanResourcesSetup: Record "Human Resources Setup";
    begin
        if EmployeeOvertimeApplication.Get(OTNo) then begin
            HumanResourcesSetup.Get;
            EmployeeOvertimeApplication.CalcFields("Hours Worked");
            if EmployeeOvertimeApplication."Hours Worked" > HumanResourcesSetup."Maximum Overtime Hours" then
                Error('Total hours cannot exceed', HumanResourcesSetup."Maximum Overtime Hours");
            OvertimeLines.Reset();
            OvertimeLines.SetRange("Application No", OTNo);
            OvertimeLines.SetRange("Employee No", EmployeeOvertimeApplication."Employee No");
            OvertimeLines.SetFilter("Hours Worked", '<>%1', 0);
            if not OvertimeLines.FindFirst() then
                Error('You have to specify atleast one line');
        end;
    end;

    local procedure "***********Leave Plan**************"()
    begin
    end;

    //[Scope('Personalization')]
    procedure IanSendLeavePlanForApproval(ApplicationNo: Code[50]; ApprovalUrl: Text; SendMail: Boolean)
    var
        LeavePlan: Record "Leave Plan";
    begin
        if LeavePlan.Get(ApplicationNo) then begin
            if ApprovalsMgmtCust.CheckLeavePlanApprovalsWorkflowEnabled(LeavePlan) then
                ApprovalsMgmtCust.OnSendLeavePlanForApproval(LeavePlan);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanCancelLeavePlanApprovalRequest(ApplicationNo: Code[50])
    var
        LeavePlan: Record "Leave Plan";
    begin
        if LeavePlan.Get(ApplicationNo) then begin
            if ApprovalsMgmtCust.CheckLeavePlanApprovalsWorkflowEnabled(LeavePlan) then
                ApprovalsMgmtCust.OnCancelLeavePlanApprovalRequest(LeavePlan);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanApproveLeavePlan(ApplicationNo: Code[50])
    var
        LeavePlan: Record "Leave Plan";
        ApprovalEntry: Record "Approval Entry";
    begin
        LeavePlan.Get(ApplicationNo);
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", ApplicationNo);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        ApprovalEntry.SetRange("Record ID to Approve", LeavePlan.RecordId);
        if ApprovalEntry.FindFirst() then begin
            ApprovalEntry.SetRecFilter;
            ApprovalsMgmt.ApproveApprovalRequests(ApprovalEntry);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanRejectLeavePlan(ApplicationNo: Code[50])
    var
        LeavePlan: Record "Leave Plan";
        ApprovalEntry: Record "Approval Entry";
    begin
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", ApplicationNo);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        if ApprovalEntry.FindFirst() then begin
            ApprovalEntry.SetRecFilter;
            ApprovalsMgmt.RejectApprovalRequests(ApprovalEntry);
        end;
    end;

    local procedure "***********Poratl Boolean Functions**************"()
    begin
    end;

    //[Scope('Personalization')]
    procedure IanCanViewProbationAppraisalModule(EmpNo: Code[20]): Boolean
    var
        Employee: Record Employee;
    begin
        if Employee.Get(EmpNo) then begin
            if Employee."Long Term" then begin
                if Employee."Probation Status" in [Employee."Probation Status"::"On Probation", Employee."Probation Status"::Extended] then
                    exit(true)
                else
                    exit(false);
            end else
                exit(false);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanCanViewShorTermAppraisalModule(EmpNo: Code[20]): Boolean
    var
        Employee: Record Employee;
        AppraisalCalender: Record "Appraisal Calender";
    begin
        if Employee.Get(EmpNo) then begin
            if (not Employee."Long Term") and (not IanCanViewProbationAppraisalModule(EmpNo)) then
                exit(true)
            else begin
                AppraisalCalender.Reset();
                AppraisalCalender.SetRange("Current Calender", true);
                AppraisalCalender.findfirst();

                if (Employee."End of Probation Period" >= AppraisalCalender."Long Term Objective End Date") or
                     (Employee."New Probation Period End Date" > AppraisalCalender."Long Term Objective End Date") then
                    exit(true)
                else
                    exit(false);
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanCanViewShortTermAppraisalModuleWhenLongTerm(EmpNo: Code[20]): Boolean
    var
        Employee: Record Employee;
        AppraisalCalender: Record "Appraisal Calender";
    begin
        if Employee.Get(EmpNo) then begin
            AppraisalCalender.Reset();
            AppraisalCalender.SetRange("Current Calender", true);
            AppraisalCalender.findfirst();

            if (Employee."End of Probation Period" >= AppraisalCalender."Long Term Objective End Date") or
                 (Employee."New Probation Period End Date" > AppraisalCalender."Long Term Objective End Date") then
                exit(true)
            else
                exit(false);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanGetAppraisalStatus(EmpNo: Code[20]): Text
    var
        AppraisalHeader: Record "Appraisal Header";
    begin
        AppraisalHeader.Reset();
        AppraisalHeader.SetRange("Employee No", EmpNo);
        AppraisalHeader.SetCurrentKey("Appraisal No");
        AppraisalHeader.SetAscending("Appraisal No", true);
        if AppraisalHeader.FindLast then begin
            if AppraisalHeader."New Employee" then begin
                if not (AppraisalHeader."Goal Setting Status" in [AppraisalHeader."Goal Setting Status"::Closed]) then
                    exit('Probation Appraisal : Objective Setting ' + Format(AppraisalHeader."Goal Setting Status"));
                if not (AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::Closed]) then
                    exit('Probation Appraisal : Status ' + Format(AppraisalHeader."EY Appraisal Status"));
            end;
            if AppraisalHeader."Is Short Term" then begin
                if not (AppraisalHeader."Goal Setting Status" in [AppraisalHeader."Goal Setting Status"::Closed]) then
                    exit('Short Term Appraisal : Objective Setting ' + Format(AppraisalHeader."Goal Setting Status"));
                if not (AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::Closed]) then
                    exit('Short Term Appraisal : End Year Appraisal ' + Format(AppraisalHeader."EY Appraisal Status"));
            end;
            if AppraisalHeader."Is Long Term" then begin
                if not (AppraisalHeader."Goal Setting Status" in [AppraisalHeader."Goal Setting Status"::Closed]) then
                    exit('Annual Objective Setting : ' + Format(AppraisalHeader."Goal Setting Status"));
                if not (AppraisalHeader."MY Appraisal Status" in [AppraisalHeader."MY Appraisal Status"::Closed]) then
                    exit('Mid Year Assesment : ' + Format(AppraisalHeader."MY Appraisal Status"));
                if (AppraisalHeader."MY Appraisal Status" in [AppraisalHeader."MY Appraisal Status"::Closed])
                    and (AppraisalHeader."MY Appraisal Status" in [AppraisalHeader."MY Appraisal Status"::Closed]) then
                    exit('End Year Assesment : ' + Format(AppraisalHeader."EY Appraisal Status"));
            end;
            if AppraisalHeader."Is Perfomance Improvement" then begin
                exit('Perfomance Improvement Assesment : ' + Format(AppraisalHeader."EY Appraisal Status"));
            end;
        end else
            exit('You have no appraisal in progress');
    end;

    local procedure "***********Change Request************"()
    begin
    end;

    //[Scope('Personalization')]
    procedure IanSendEmployeeChangeRequestForApproval(ApplicationNo: Code[50]; ApprovalUrl: Text; SendMail: Boolean)
    var
        EmpChangeReq: Record "Employee Change Request";
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        if EmpChangeReq.Get(ApplicationNo) then begin
            ChangeRequestManagement.IanOnBeforeCreateNewEmployeeContract(EmpChangeReq);
            IanSoftFactory.IanValidateBeneficiaryPercentageAllocation(EmpChangeReq);
            if ApprovalsMgmtCust.CheckEmployeeChangeRequestApprovalPossible(EmpChangeReq) then
                ApprovalsMgmtCust.OnSendEmployeeChangeRequestForApproval(EmpChangeReq);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanCancelChangeRequestApprovalRequest(ApplicationNo: Code[50])
    var
        EmpChangeReq: Record "Employee Change Request";
    begin
        if EmpChangeReq.Get(ApplicationNo) then begin
            if ApprovalsMgmtCust.CheckEmployeeChangeRequestApprovalPossible(EmpChangeReq) then
                ApprovalsMgmtCust.OnCancelEmployeeChangeRequestApprovalRequest(EmpChangeReq);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanApproveChangeRequest(ApplicationNo: Code[50])
    var
        EmpChangeReq: Record "Employee Change Request";
        ApprovalEntry: Record "Approval Entry";
    begin
        EmpChangeReq.Get(ApplicationNo);
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", ApplicationNo);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        ApprovalEntry.SetRange("Record ID to Approve", EmpChangeReq.RecordId);
        if ApprovalEntry.FindFirst() then begin
            ApprovalEntry.SetRecFilter;
            ApprovalsMgmt.ApproveApprovalRequests(ApprovalEntry);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanRejectChangeRequest(ApplicationNo: Code[50])
    var
        EmpChangeReq: Record "Employee Change Request";
        ApprovalEntry: Record "Approval Entry";
    begin
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", ApplicationNo);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        if ApprovalEntry.FindFirst() then begin
            ApprovalEntry.SetRecFilter;
            ApprovalsMgmt.RejectApprovalRequests(ApprovalEntry);
        end
    end;

    local procedure "***********Employee Exit*************"()
    begin
    end;

    //[Scope('Personalization')]
    procedure IanSendEmployeeExitForApproval(ApplicationNo: Code[50]; ApprovalUrl: Text; SendMail: Boolean)
    var
        EmployeeExit: Record "Employee Exit";
    begin
        if EmployeeExit.Get(ApplicationNo) then begin
            EmployeeExit.TestField("Date of Exit");
            EmployeeExit.TestField("Date Of Notice");
            EmployeeExit.TestField("Reason For Exit");
            if ApprovalsMgmtCust.CheckEmployeeExitApprovalsWorkflowEnabled(EmployeeExit) then
                ApprovalsMgmtCust.OnSendEmployeeExitForApproval(EmployeeExit);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanCancelEmployeeExitApprovalRequest(ApplicationNo: Code[50])
    var
        EmployeeExit: Record "Employee Exit";
    begin
        if EmployeeExit.Get(ApplicationNo) then begin
            if ApprovalsMgmtCust.CheckEmployeeExitApprovalsWorkflowEnabled(EmployeeExit) then
                ApprovalsMgmtCust.OnCancelEmployeeExitApprovalRequest(EmployeeExit);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanApproveEmployeeExit(ApplicationNo: Code[20])
    var
        EmployeeExit: Record "Employee Exit";
        ApprovalEntry: Record "Approval Entry";
    begin
        EmployeeExit.Get(ApplicationNo);
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", ApplicationNo);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        ApprovalEntry.SetRange("Record ID to Approve", EmployeeExit.RecordId);
        if ApprovalEntry.FindFirst() then begin
            ApprovalEntry.SetRecFilter;
            ApprovalsMgmt.ApproveApprovalRequests(ApprovalEntry);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanRejectEmployeeExit(ApplicationNo: Code[50])
    var
        EmployeeExit: Record "Employee Exit";
        ApprovalEntry: Record "Approval Entry";
    begin
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", ApplicationNo);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        if ApprovalEntry.FindFirst() then begin
            ApprovalEntry.SetRecFilter;
            ApprovalsMgmt.RejectApprovalRequests(ApprovalEntry);
        end;
    end;

    local procedure "************Contract Renewal*************"()
    begin
    end;

    //[Scope('Personalization')]
    procedure IanRejectContractRenewal(ChangeNo: Code[20])
    var
        EmployeeChangeRequest: Record "Employee Change Request";
        EndofContractLetter: Report "End of Contract Letter";
        Employee: array[3] of Record Employee;
        FileName: Text;
        SenderName: Text;
        SenderAddress: Text;
        Recipient: list of [Text];
        subject: Text;
        Body: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        AttachementFilePaths: Record "Attachement File Paths";
        PortalReports: Codeunit "Portal Reports";
        UserSetup: Record "User Setup";
        EmployeeExit: Record "Employee Exit";
        ExitNo: Code[20];
        ContractChangeLine: Record "Contract Change Lines";
        NoSeriesManagement: Codeunit "No. Series";
        HumanResourcesSetup: Record "Human Resources Setup";
        ExitReasons: Record "Exit Reasons";
        TempBlob: Codeunit "Temp Blob";
        Outs: OutStream;
        Instr: InStream;
        RecRef: RecordRef;
        Mail: Codeunit "Email Message";
        Email: Codeunit Email;
        ContractDetails: Record "Employee Contract Details";
    begin
        if EmployeeChangeRequest.Get(ChangeNo) then begin
            EmployeeChangeRequest.TestField("Approval Status", EmployeeChangeRequest."Approval Status"::New);
            ContractChangeLine.Reset();
            ContractChangeLine.SetRange("Change No", EmployeeChangeRequest."No.");
            ContractChangeLine.SetRange(Status, ContractChangeLine.Status::New);
            if ContractChangeLine.FindFirst() then
                Error('You have already created a new contract');

            EmployeeChangeRequest."Approval Status" := EmployeeChangeRequest."Approval Status"::Rejected;
            EmployeeChangeRequest.Modify(true);

            // AttachementFilePaths.Get;
            // AttachementFilePaths.TestField("Contract Documents");

            ContractChangeLine.Reset();
            ContractChangeLine.SetRange("Change No", EmployeeChangeRequest."No.");
            ContractChangeLine.SetRange(Status, ContractChangeLine.Status::Current);
            if ContractChangeLine.FindFirst() then begin
                Employee[3].Get(EmployeeChangeRequest."Employee No");
                Employee[3]."Serving Notice" := true;
                if Employee[3]."Long Term" then
                    Employee[3]."Start of Notice" := CalcDate('-3M+1D', ContractChangeLine."Contract End Date");
                if not Employee[3]."Long Term" then
                    Employee[3]."Start of Notice" := CalcDate('-1M', ContractChangeLine."Contract End Date");
                Employee[3]."End of Notice" := ContractChangeLine."Contract End Date";
                Employee[3].Modify;
                EmployeeExit.Reset();
                HumanResourcesSetup.Get;
                EmployeeExit."Exit No" := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Exit Nos", Today, true);
                EmployeeExit.Validate("Employee No", EmployeeChangeRequest."Employee No");
                ExitReasons.Reset();
                ExitReasons.SetRange("End of Contract", true);
                ExitReasons.findfirst();
                EmployeeExit.Validate("Reason For Exit", ExitReasons."Reason Code");
                EmployeeExit.Validate(Status, EmployeeExit.Status::Approved);
                EmployeeExit.Validate("Date Of Notice", Today);
                EmployeeExit.Validate("Notice Period");
                EmployeeExit."Date of Exit" := ContractChangeLine."Contract End Date";
                EmployeeExit.Insert;
            end;




            Employee[1].Reset();
            Employee[1].SetRange("No.", EmployeeChangeRequest."Employee No");
            if Employee[1].FindFirst() then begin
                ContractDetails.Reset();
                ContractDetails.SetRange("Employee No", Employee[1]."No.");
                ContractDetails.SetRange("Contract Status", ContractDetails."Contract Status"::Active);
                if ContractDetails.FindFirst() then begin
                    //FileName := //PortalReports.IanCreatePathWithVariable(AttachementFilePaths."Contract Documents") +
                    FileName := Employee[1]."No." + '' + 'End of contract Letter' + '.PDF';

                    RecRef.GetTable(ContractDetails);
                    TempBlob.CreateOutStream(Outs);
                    Report.SaveAs(Report::"End of Contract Letter", '', ReportFormat::Pdf, Outs, RecRef);
                    TempBlob.CreateInStream(Instr);
                end;

            end;

            Recipient.add(Employee[1]."Company E-Mail");
            subject := 'End of Contract Notification';
            Body := 'Hello ' + Format(Employee[1]."Full Name") +
                  '<br>Further to the earlier communication, please find attached your end of contract letter. <br>' +
                  '<br>Kindly acknowledge receipt and return a signed copy of the letter to HR within the next 7 days.<br><br>' +
                  'For further clarification, kindly contact HR.<br>' +
                  'Regards,<br>' +
                  'HR Department';
            UserSetup.Reset();
            UserSetup.SetRange("Notify on Contract Renewal", true);
            if UserSetup.FindFirst() then begin
                repeat
                    if Employee[2].Get(UserSetup."Employee No.") then begin
                        Recipient.Add(Employee[2]."Company E-Mail");
                    end;
                until UserSetup.Next = 0;
            end;

        end;
        Mail.Create(Recipient, subject, Body, true);
        Mail.AddAttachment(FileName, 'pdf', Instr);
        Email.Send(Mail);
        //IanSoftFactory.IanSendEmailWithoutAttachement(Recipient, subject, Body);
    end;


    local procedure "***********Training**************"()
    begin
    end;

    //[Scope('Personalization')]
    procedure IanSendTrainingForApproval(ApplicationNo: Code[50]; ApprovalUrl: Text; SendMail: Boolean)
    var
        TrainingApplication: Record "Training Application";
    begin
        if TrainingApplication.Get(ApplicationNo) then begin
            TrainingApplication.CalcFields("CPD Approved Cost", "Total Cost");
            if TrainingApplication."CPD Approved Cost" < (TrainingApplication."Expected Cost" + TrainingApplication."Total Cost")   then
                if not TrainingApplication."Allowed To Exceed Amount" then
                    Error('Total cost must be less or equal to %1', TrainingApplication."CPD Approved Cost") else begin
                    //   if   (1.2 * TrainingApplication."Expected Cost" ) < TrainingApplication."CPD Approved Cost" then
                    //   Error('Training Cost %1 cannot exceed the CPD Approved cost %2 by more than 20 percent',TrainingApplication."Expected Cost",TrainingApplication."CPD Approved Cost");
                    end;
            if ApprovalsMgmtCust.CheckTrainingApplicationApprovalsWorkflowEnabled(TrainingApplication) then
                ApprovalsMgmtCust.OnSendTrainingApplicationForApproval(TrainingApplication);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanCancelTrainingApprovalRequest(ApplicationNo: Code[50])
    var
        TrainingApplication: Record "Training Application";
    begin
        if TrainingApplication.Get(ApplicationNo) then begin
            if ApprovalsMgmtCust.CheckTrainingApplicationApprovalsWorkflowEnabled(TrainingApplication) then
                ApprovalsMgmtCust.OnCancelTrainingApplicationApprovalRequest(TrainingApplication);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanApproveTraining(ApplicationNo: Code[50])
    var
        LeaveApplication: Record "Training Application";
        ApprovalEntry: Record "Approval Entry";
    begin
        LeaveApplication.Get(ApplicationNo);
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", ApplicationNo);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        ApprovalEntry.SetRange("Record ID to Approve", LeaveApplication.RecordId);
        if ApprovalEntry.FindFirst() then begin
            ApprovalEntry.SetRecFilter;
            ApprovalsMgmt.ApproveApprovalRequests(ApprovalEntry);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanRejectTraining(ApplicationNo: Code[50])
    var
        LeaveApplication: Record "leave Application";
        ApprovalEntry: Record "Approval Entry";
    begin
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", ApplicationNo);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        if ApprovalEntry.FindFirst() then begin
            ApprovalEntry.SetRecFilter;
            ApprovalsMgmt.RejectApprovalRequests(ApprovalEntry);
        end
    end;

    local procedure "***********Employee requisition**************"()
    begin
    end;

    //[Scope('Personalization')]
    procedure IanSendEmployeeRequisitionForApproval(ApplicationNo: Code[50]; ApprovalUrl: Text; SendMail: Boolean)
    var
        JobRequisition: Record "Job Requisition";
        RequisitionDonors: Record "Requisition Donors";
        EmploymentContract: Record "Employment Contract";
    begin
        if JobRequisition.Get(ApplicationNo) then begin
            RequisitionDonors.Reset();
            RequisitionDonors.SetRange("Requisition No", ApplicationNo);
            RequisitionDonors.SetFilter("Donor Code", '<>%1', '');
            if RequisitionDonors.FindSet then begin
                RequisitionDonors.CalcSums(Percentage);
                if RequisitionDonors.Percentage <> 100 then
                    Error('Percentage must be 100%');
            end else
                Error('You have to select atleast one grant');
            JobRequisition.TestField(Location);
            JobRequisition.TestField("Contract Type");
            JobRequisition.TestField("Contract Period");
            JobRequisition.TestField("Job Id");
            JobRequisition.TestField("Start Date");
            JobRequisition.TestField("Requisition Type");
            //JobRequisition.TESTFIELD("Reasons For Requisition");
            if Format(JobRequisition."Contract Period") <> ' ' then begin
                EmploymentContract.Get(JobRequisition."Contract Type");
                if EmploymentContract."Contract Type" in [EmploymentContract."Contract Type"::"Long Term"] then
                    if CalcDate(JobRequisition."Contract Period", Today) < CalcDate('1Y', Today) then
                        Error('Should be more than one year');

                if EmploymentContract."Contract Type" in [EmploymentContract."Contract Type"::"Short Term"] then
                    if CalcDate(JobRequisition."Contract Period", Today) >= CalcDate('1Y', Today) then
                        Error('Should be less than one year');
            end;
            if ApprovalsMgmtCust.CheckJobRequisitionApprovalsWorkflowEnabled(JobRequisition) then
                ApprovalsMgmtCust.OnSendJobRequisitionForApproval(JobRequisition);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanCancelEmployeeRequisitionApprovalRequest(ApplicationNo: Code[50])
    var
        JobRequisition: Record "Job Requisition";
    begin
        if JobRequisition.Get(ApplicationNo) then begin
            if ApprovalsMgmtCust.CheckJobRequisitionApprovalsWorkflowEnabled(JobRequisition) then
                ApprovalsMgmtCust.OnCancelJobRequisitionApprovalRequest(JobRequisition);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanApproveEmployeeRequisition(ApplicationNo: Code[50])
    var
        JobRequisition: Record "Job Requisition";
        ApprovalEntry: Record "Approval Entry";
    begin
        JobRequisition.Get(ApplicationNo);
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", ApplicationNo);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        ApprovalEntry.SetRange("Record ID to Approve", JobRequisition.RecordId);
        if ApprovalEntry.FindFirst() then begin
            ApprovalEntry.SetRecFilter;
            ApprovalsMgmt.ApproveApprovalRequests(ApprovalEntry);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanRejectEmployeeRequisition(ApplicationNo: Code[50])
    var
        LeaveApplication: Record "leave Application";
        ApprovalEntry: Record "Approval Entry";
    begin
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", ApplicationNo);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        if ApprovalEntry.FindFirst() then begin
            ApprovalEntry.SetRecFilter;
            ApprovalsMgmt.RejectApprovalRequests(ApprovalEntry);
        end
    end;

    local procedure "********Appraisal***********"()
    begin
    end;

    //[Scope('Personalization')]
    procedure IanCanViewShortTerm(EmployeeNo: Code[20]): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
    begin
        AppraisalHeader.Reset();
        AppraisalHeader.SetRange("Employee No", EmployeeNo);
        AppraisalHeader.SetRange("Is Short Term", true);
        AppraisalHeader.SetFilter("EY Appraisal Status", '<>%1|<>%2', AppraisalHeader."EY Appraisal Status"::Closed, AppraisalHeader."EY Appraisal Status"::Nullified);
        if AppraisalHeader.FindFirst() then
            exit(true)
        else
            exit(false);
    end;

    //[Scope('Personalization')]
    procedure IanGetEmployeeImage(EmpNo: Code[20]; responseCode: Text; var responseMessage: BigText; errorMessage: Text)
    var
        Employee: Record Employee;
        FilePath: BigText;
        fileName: Text;
        exportFile: File;
        dataOutStream: OutStream;
        FileManagement: Codeunit "File Management";
        //IOFile: DotNet File;
        imageArray: Text;
        MediaResourcesMgt: Codeunit "Media Resources Mgt.";
        iStream: InStream;
    //MemoryStream: DotNet MemoryStream;
    //Bytes: DotNet Array;
    //Convert: DotNet Convert;
    begin
        Clear(responseCode);
        Clear(responseMessage);
        Clear(errorMessage);
        if Employee.Get(EmpNo) then begin
            responseCode := '00';
            //responseMessage.ADDTEXT('{"Image":"');
            if Employee.Image.HasValue then begin
                fileName := Text0001 + Format(Employee."No.") + '.jpg';
                // if Employee.Image.ExportFile(fileName) then begin
                //     if exportFile.Open(fileName) then begin
                //         exportFile.CreateInStream(iStream);
                //         //MemoryStream := MemoryStream.MemoryStream();
                //         //CopyStream(MemoryStream, iStream);
                //         //Bytes := MemoryStream.GetBuffer();
                //         //responseMessage.AddText(Convert.ToBase64String(Bytes));
                //         //exportFile.Close;
                //     end;
                // end;
            end;
            //responseMessage.ADDTEXT('"}"');
            // if FILE.Exists(fileName) then
            //     FILE.Erase(fileName);
        end else begin
            responseCode := '01';
            responseMessage.AddText('{"Response":"The employee Does Not Exist"}');
        end;
    end;

    //[Scope('Personalization')]
    procedure GetEmployeeProfile(EmpNo: Code[20]; var ResponseCode: Code[10]; var ResponseMessage: BigText)
    var
        LoanApplication: Record "Work Permits";
        Statistics: array[10] of Decimal;
        AccName: Text[100];
        Employee: Record Employee;
        DependantsWorkPermit: Record "Dependants Work Permit";
        EmployeeDepandants: Record "Employee Depandants";
        EmployeeBeneficiaries: Record "Employee Beneficiaries";
        TempResponse: BigText;
        EmployeeRelative: Record "Employee Relative";
        EmployeeQualification: Record "Employee Qualification";
    begin
        Clear(ResponseMessage);
        Clear(TempResponse);
        Clear(ResponseCode);
        if Employee.Get(EmpNo) then begin
            Clear(Statistics);
            ResponseMessage.AddText('{"No":"' + Employee."No." + '",');
            ResponseMessage.AddText('"First_Name":"' + Employee."First Name" + '",');
            ResponseMessage.AddText('"Middle_Name":"' + Employee."Middle Name" + '",');
            ResponseMessage.AddText('"Last_Name":"' + Employee."Last Name" + '",');
            ResponseMessage.AddText('"Full_Name":"' + Employee."Full Name" + '",');
            ResponseMessage.AddText('"Gender":"' + Format(Employee.Gender) + '",');
            ResponseMessage.AddText('"County_of_Origin":"' + Employee."County of Origin" + '",');
            ResponseMessage.AddText('"Sub_County":"' + Employee."Sub-County" + '",');
            ResponseMessage.AddText('"Location":"' + Employee.Location + '",');
            ResponseMessage.AddText('"Sub_Location":"' + Employee."Sub-Location" + '",');
            ResponseMessage.AddText('"Village":"' + Employee.Village + '",');
            ResponseMessage.AddText('"National_ID":"' + Employee."National ID" + '",');
            ResponseMessage.AddText('"Passport_Number":"' + Employee."Passport Number" + '",');
            ResponseMessage.AddText('"Marital_Status":"' + Format(Employee."Marital Status") + '",');
            ResponseMessage.AddText('"Ethnic_Origin":"' + Employee."Ethnic Origin" + '",');
            ResponseMessage.AddText('"Religion":"' + Employee.Religion + '",');
            ResponseMessage.AddText('"Driving_License":"' + Employee."Driving License" + '",');
            ResponseMessage.AddText('"Health_Conditions":"' + Employee."Health Conditions" + '",');
            ResponseMessage.AddText('"Phone_No":"' + Employee."Phone No." + '",');
            ResponseMessage.AddText('"Alternative_Phone_No":"' + Employee."Alternative Phone No." + '",');
            ResponseMessage.AddText('"E_Mail":"' + Employee."E-Mail" + '",');
            ResponseMessage.AddText('"Company_E_Mail":"' + Employee."Company E-Mail" + '",');
            ResponseMessage.AddText('"City":"' + Employee.City + '",');
            ResponseMessage.AddText('"Address":"' + Employee.Address + '",');
            ResponseMessage.AddText('"Post_Code":"' + Employee."Post Code" + '",');
            ResponseMessage.AddText('"Address_2":"' + Employee."Address 2" + '",');
            ResponseMessage.AddText('"Alt_Address_Code":"' + Employee."Alt. Address Code" + '",');
            ResponseMessage.AddText('"Birth_Date":"' + Format(Employee."Birth Date") + '",');
            ResponseMessage.AddText('"Age":"' + Employee.GetEmployeeAge + '",');
            ResponseMessage.AddText('"Employment_Date":"' + Format(Employee."Employment Date") + '",');
            ResponseMessage.AddText('"Service_Period":"' + Employee.GetServicePeriod + '",');
            ResponseMessage.AddText('"Period_To_Retirement":"' + Employee.GetPeriodToRetirement + '",');
            ResponseMessage.AddText('"End_of_Probation_Period":"' + Format(Employee."End of Probation Period") + '",');
            ResponseMessage.AddText('"Probabtion_Extended_By":"' + Format(Employee."Probabtion Extended By") + '",');
            ResponseMessage.AddText('"New_Probation_Period_End_Date":"' + Format(Employee."New Probation Period End Date") + '",');
            ResponseMessage.AddText('"Reasons_For_Extension":"' + Employee."Reasons For Extension" + '",');
            ResponseMessage.AddText('"Contract_Start_Date":"' + Format(Employee."Contract Start Date") + '",');
            ResponseMessage.AddText('"Contract_End_Date":"' + Format(Employee."Contract End Date") + '",');
            ResponseMessage.AddText('"Date_of_joining_Medical_Scheme":"' + Format(Employee."Date of joining Medical Scheme") + '",');
            ResponseMessage.AddText('"Grade":"' + Employee.Grade + '",');
            ResponseMessage.AddText('"Pointer":"' + Employee.Pointer + '",');
            ResponseMessage.AddText('"Job_Title":"' + Employee."Job Title" + '",');
            ResponseMessage.AddText('"Job_Description":"' + Employee."Job Description" + '",');
            ResponseMessage.AddText('"Global_Dimension_1_Code":"' + Employee."Global Dimension 1 Code" + '",');
            ResponseMessage.AddText('"Global_Dimension_2_Code":"' + Employee."Global Dimension 2 Code" + '",');
            ResponseMessage.AddText('"Global_Dimension_3_Code":"' + Employee."Global Dimension 3 Code" + '",');
            ResponseMessage.AddText('"Global_Dimension_4_Code":"' + Employee."Global Dimension 4 Code" + '",');
            ResponseMessage.AddText('"Division_Name":"' + Employee."Division Name" + '",');
            ResponseMessage.AddText('"Department_Name":"' + Employee."Department Name" + '",');
            ResponseMessage.AddText('"Section_Name":"' + Employee."Section Name" + '",');
            ResponseMessage.AddText('"Unit_Name":"' + Employee."Unit Name" + '",');
            ResponseMessage.AddText('"Probation_Period_Extended":"' + Format(Employee."Probation Period Extended") + '",');
            ResponseMessage.AddText('"Notice_Period":"' + Format(Employee."Notice Period") + '",');
            ResponseMessage.AddText('"Probation_Status":"' + Format(Employee."Probation Status") + '",');
            ResponseMessage.AddText('"Line_Manager_Name":"' + Employee."Line Manager Name" + '",');
            ResponseMessage.AddText('"Overview_Manager_Name":"' + Employee."Overview Manager Name" + '",');
            ResponseMessage.AddText('"Grant_Approver_Name":"' + Employee."Grant Approver Name" + '",');
            ResponseMessage.AddText('"Long_Term":"' + Format(Employee."Long Term") + '",');
            ResponseMessage.AddText('"Cause_of_Inactivity_Code":"' + Employee."Cause of Inactivity Code" + '",');
            ResponseMessage.AddText('"Termination_Date":"' + Format(Employee."Termination Date") + '",');
            ResponseMessage.AddText('"Grounds_for_Term_Code":"' + Employee."Grounds for Term. Code" + '",');
            ResponseMessage.AddText('"Suspend_Leave_Application":"' + Format(Employee."Suspend Leave Application") + '",');
            ResponseMessage.AddText('"Nature_Of_Employment":"' + Format(Employee."Nature Of Employment") + '",');
            ResponseMessage.AddText('"Disabled":"' + Format(Employee.Disabled) + '",');
            ResponseMessage.AddText('"Line_Manager_Name":"' + Employee."Line Manager Name" + '",');
            ResponseMessage.AddText('"Grant_Approver_Name":"' + Employee."Grant Approver Name" + '",');
            ResponseMessage.AddText('"Disability_Id":"' + Employee."Disability Id" + '",');
            ResponseMessage.AddText('"Status":"' + Format(Employee.Status) + '",');
            ResponseMessage.AddText('"Covered_Medically":"' + Format(Employee."Covered Medically") + '",');
            ResponseMessage.AddText('"Overview_Manager_Name":"' + Employee."Overview Manager Name" + '",');
            ResponseMessage.AddText('"Payment_Methods":"' + Employee."Payment Methods" + '",');
            ResponseMessage.AddText('"Currency":"' + Employee.Currency + '",');
            ResponseMessage.AddText('"KRA_Number":"' + Employee."KRA Number" + '",');
            ResponseMessage.AddText('"NHIF_Number":"' + Employee."NHIF Number" + '",');
            ResponseMessage.AddText('"NSSF_Number":"' + Employee."NSSF Number" + '",');
            ResponseMessage.AddText('"Employee_Posting_Group":"' + Employee."Employee Posting Group" + '",');
            ResponseMessage.AddText('"Bank_Code":"' + Employee."Bank Code" + '",');
            ResponseMessage.AddText('"Bank_Name":"' + Employee."Bank Name" + '",');
            ResponseMessage.AddText('"Bank_Branch_No":"' + Employee."Bank Branch No." + '",');
            ResponseMessage.AddText('"Branch_Name":"' + Employee."Branch Name" + '",');
            ResponseMessage.AddText('"Bank_Account_No":"' + Employee."Bank Account No." + '",');
            ResponseMessage.AddText('"Type_of_Employee":"' + Format(Employee."Type of Employee") + '",');
            ResponseMessage.AddText('"Under_Disciplinary":"' + Format(Employee."Under Disciplinary") + '",');
            ResponseMessage.AddText('"Employee_Dependants":[');
            EmployeeDepandants.Reset();
            EmployeeDepandants.SetRange("Employee No.", Employee."No.");
            if EmployeeDepandants.FindSet then begin
                ResponseCode := '00';
                repeat
                    TempResponse.AddText('{"Employee_No":"' + Employee."No."
                    + '","Full_Name":"' + EmployeeDepandants."Full Name"
                    + '","ID_Birth_Certificate_No":"' + Format(EmployeeDepandants."ID/Birth Certificate No.")
                    + '","Date_of_Birth":"' + Format(EmployeeDepandants."Date of Birth")
                    + '","Age":"' + Format(EmployeeDepandants.Age)
                    + '","Relationship":"' + Format(EmployeeDepandants.Relationship)
                    + '","Gender":"' + Format(EmployeeDepandants.Gender)
                    + '","Is_Student":"' + Format(EmployeeDepandants."Is Student")
                    + '","Status":"' + Format(EmployeeDepandants.Status)
                    + '"}');
                    TempResponse.AddText(',');
                until EmployeeDepandants.Next = 0;
                ResponseMessage.AddText(CopyStr(Format(TempResponse), 1, StrLen(Format(TempResponse)) - 1));
            end;
            ResponseMessage.AddText(']');
            ResponseMessage.AddText(',"Employee_Relatives":[');
            Clear(TempResponse);
            EmployeeRelative.Reset();
            EmployeeRelative.SetRange("Employee No.", Employee."No.");
            if EmployeeRelative.FindSet then begin
                ResponseCode := '00';
                repeat
                    TempResponse.AddText('{"Employee_No":"' + Employee."No."
                    + '","Full_Name":"' + EmployeeRelative."First Name" + ' ' + EmployeeRelative."Middle Name" + ' ' + EmployeeRelative."Last Name"
                    + '","ID_Birth_Certificate_No":"' + Format(EmployeeRelative."ID/Birth Certificate No.")
                    + '","Date_of_Birth":"' + Format(EmployeeRelative."Date of Birth")
                    + '","Age":"' + Format(EmployeeRelative.Age)
                    + '","Relative_Code":"' + Format(EmployeeRelative."Relative Code")
                    + '","Gender":"' + Format(EmployeeRelative.Gender)
                    + '","Phone_No":"' + Format(EmployeeRelative."Phone No.")
                    + '"}');
                    TempResponse.AddText(',');
                until EmployeeRelative.Next = 0;
                ResponseMessage.AddText(CopyStr(Format(TempResponse), 1, StrLen(Format(TempResponse)) - 1));
            end;
            ResponseMessage.AddText(']');
            ResponseMessage.AddText(',"Employee_Qualifications":[');
            Clear(TempResponse);
            EmployeeQualification.Reset();
            EmployeeQualification.SetRange("Employee No.", Employee."No.");
            if EmployeeQualification.FindSet then begin
                ResponseCode := '00';
                repeat
                    TempResponse.AddText('{"Employee_No":"' + Employee."No."
                    + '","Description":"' + EmployeeQualification.Description
                    + '","From_Date":"' + Format(EmployeeQualification."From Date")
                    + '","To_Date":"' + Format(EmployeeQualification."To Date")
                    + '","Institution_Company":"' + Format(EmployeeQualification."Institution/Company")
                    + '","Specialization":"' + Format(EmployeeQualification.Specialization)
                    + '"}');
                    TempResponse.AddText(',');
                until EmployeeQualification.Next = 0;
                ResponseMessage.AddText(CopyStr(Format(TempResponse), 1, StrLen(Format(TempResponse)) - 1));
            end;
            ResponseMessage.AddText(']');
            ResponseMessage.AddText(',"Employee_Beneficiaries":[');
            Clear(TempResponse);
            EmployeeBeneficiaries.Reset();
            EmployeeBeneficiaries.SetRange("Employee No.", Employee."No.");
            if EmployeeBeneficiaries.FindSet then begin
                repeat
                    TempResponse.AddText('{"Employee_No":"' + EmployeeBeneficiaries."Employee No."
                    + '","Full_Names":"' + EmployeeBeneficiaries."Full Names"
                    + '","ID_Birth_Certificate_No":"' + Format(EmployeeBeneficiaries."ID/Birth Certificate No.")
                    + '","Date_of_Birth":"' + Format(EmployeeBeneficiaries."Date of Birth")
                    + '","Age":"' + Format(EmployeeBeneficiaries.Age)
                    + '","Phone_No":"' + Format(EmployeeBeneficiaries."Phone No.")
                    + '","Email_Address":"' + Format(EmployeeBeneficiaries."Email Address")
                    + '","Gender":"' + Format(EmployeeBeneficiaries.Gender)
                    + '","Percentage":"' + Format(EmployeeBeneficiaries.Percentage)
                    + '"}');
                    TempResponse.AddText(',');
                until EmployeeBeneficiaries.Next = 0;
                ResponseMessage.AddText(CopyStr(Format(TempResponse), 1, StrLen(Format(TempResponse)) - 1));
            end;
            ResponseMessage.AddText(']}');
        end else begin
            ResponseMessage.AddText('{"Error":"The Employee Does Not Exist"}');
            ResponseCode := '01';
        end;
    end;
    

    Procedure UploadAttachment(RecId: RecordId; Base64: Text; FileName: Text)
    var
        DocumentAttachment: Record "Document Attachment";
        DocumentAttachmentb: Record "Document Attachment";
        RecRef: RecordRef;
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        varInstream: InStream;
        varOutstream: OutStream;
        FieldRef: FieldRef;
        RecNo: Code[20];
    begin
        RecRef := RecId.GetRecord;
        FieldRef := RecRef.Field(1);
        RecNo := FieldRef.Value;
        DocumentAttachment.Reset();
        DocumentAttachment.SetRange("Table ID", RecRef.Number);
        DocumentAttachment.SetRange("No.", RecNo);
        DocumentAttachment.SetRange("File Name", FileName);
        if DocumentAttachment.FindFirst() then
         DocumentAttachment.Delete(true);
        TempBlob.CreateOutStream(varOutstream);
        TempBlob.CreateInStream(varInstream);
        Base64Convert.FromBase64(Base64, varOutStream);
        DocumentAttachmentb.InitFieldsFromRecRef(RecRef);
        DocumentAttachmentb."Document Type" := DocumentAttachmentb."Document Type"::Quote;
        DocumentAttachmentb.SaveAttachmentFromStream(varInstream, RecRef, StrSubstNo('%1.pdf', FileName));
    end;

     procedure GetDocumentAttachments(RecordID: RecordID;
    var ResponseMessage: BigText)
    var
        RecRef: RecordRef;
        FieldRef: FieldRef;
        RecNo: Code[20];
        TempBlob: Codeunit "Temp Blob";
        DocAttachment: Record "Document Attachment";
        varOutstream: OutStream;
        varInstream: InStream;
        TempResponse: BigText;
        Base64Convert: Codeunit "Base64 Convert";
        Obj: JsonObject;
        Arr: JsonArray;
    begin
        RecRef := RecordID.GetRecord;
        FieldRef := RecRef.Field(1);
        RecNo := FieldRef.Value;
        Clear(TempResponse);
        Clear(ResponseMessage);
        ResponseMessage.AddText('{ "Attachments": [');
        DocAttachment.Reset();
        DocAttachment.SetRange("Table ID", RecRef.Number);
        DocAttachment.SetRange("No.", RecNo);
        DocAttachment.SetAscending("Line No.", false);
        if DocAttachment.FindSet() then begin
            repeat
                TempBlob.CreateOutStream(varOutstream);
                DocAttachment."Document Reference ID".ExportStream(varOutstream);
                TempBlob.CreateInStream(varInstream);
                TempResponse.AddText('{"Name": "' + DocAttachment."File Name" + '",');
                TempResponse.AddText(' "Attachment": "' + Base64Convert.ToBase64(varInstream) + '" ,');
                TempResponse.AddText(' "Extension": "' + DocAttachment."File Extension" + '"},');
            until DocAttachment.Next() = 0;
        end;
        if STRLEN(FORMAT(TempResponse)) > 1 then ResponseMessage.ADDTEXT(COPYSTR(FORMAT(TempResponse), 1, STRLEN(FORMAT(TempResponse)) - 1));
        ResponseMessage.AddText(']}');
    end;

    Procedure returnDate():Text
    begin
        exit(format(Today, 0, '<Day,2>/<Month,2>/<Year4>'));
    end;
}

