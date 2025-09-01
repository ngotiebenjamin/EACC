codeunit 52203501 "Portal Functions"
{

    var

        NoReqToApproveErr: Label 'There is no approval request to approve.';
        DelegateOnlyOpenRequestsErr: Label 'You can only delegate open approval requests.';
        ApproveOnlyOpenRequestsErr: Label 'You can only approve open approval requests.';
        RejectOnlyOpenRequestsErr: Label 'You can only reject open approval entries.';
        ApprovalsDelegatedMsg: Label 'The selected approval requests have been delegated.';

        NoReqToRejectErr: Label 'There is no approval request to reject.';
        NoReqToDelegateErr: Label 'There is no approval request to delegate.';

    procedure GetColumns(TimeSheetNo: Code[20]; LineNo: Integer) Details: Text
    var
        Calendar: Record Date;
        TimeSheetMgt: Codeunit "Time Sheet Management";
        TimeSheetHeader: Record "Time Sheet Header";
        NoOfColumns: Integer;
        ColumnCaption: array[32] of Text[1024];
        UnitOfMeasureCode: Code[10];
        ColumnRecords: array[32] of Record Date;
        JObj: JsonObject;
        JArr: JsonArray;
        Hours: Decimal;
        TimeSheetDetail: Record "Time Sheet Detail";
    begin
        Clear(ColumnCaption);
        Clear(ColumnRecords);
        Clear(Calendar);
        Clear(NoOfColumns);
        Clear(JObj);
        Clear(JArr);
        TimeSheetHeader.Get(TimeSheetNo);
        TimeSheetHeader.CalcFields("Unit of Measure");
        UnitOfMeasureCode := TimeSheetHeader."Unit of Measure";

        Calendar.SetRange("Period Type", Calendar."Period Type"::Date);
        Calendar.SetRange("Period Start", TimeSheetHeader."Starting Date", TimeSheetHeader."Ending Date");
        if Calendar.FindSet() then
            repeat
                Hours := 0;
                TimeSheetDetail.Reset();
                TimeSheetDetail.SetRange("Time Sheet No.", TimeSheetNo);
                TimeSheetDetail.SetRange("Time Sheet Line No.", LineNo);
                TimeSheetDetail.SetRange("Date", Calendar."Period Start");
                if TimeSheetDetail.FindFirst() then
                    Hours := TimeSheetDetail.Quantity;
                NoOfColumns += 1;
                Clear(JObj);
                JObj.Add('Column No.', NoOfColumns);
                ColumnRecords[NoOfColumns]."Period Start" := Calendar."Period Start";
                JObj.Add('Column Date', ColumnRecords[NoOfColumns]."Period Start");
                ColumnCaption[NoOfColumns] := TimeSheetMgt.FormatDate(Calendar."Period Start", 1);
                Jobj.Add('Column Caption', ColumnCaption[NoOfColumns]);
                JObj.Add('HoursWorked', Hours);
                JArr.Add(JObj);
            until Calendar.Next() = 0;
        JArr.WriteTo(Details);
        exit(Details);
    end;

    procedure AddTimeSheetLineDetails(TimeSheetNo: Code[20]; EmployeeNo: Code[20]; LineNo: Integer; TimesheetDate: Date; HoursWorked: Decimal)
    var
        TimeSheetLine: Record "Time Sheet Line";
        TimesheetLineSubform: Page "Time Sheet Lines Subform";
    begin
        if TimeSheetLine.Get(TimeSheetNo, LineNo) then begin
            ValidateTimesheetQuantity(TimeSheetLine, TimesheetDate, HoursWorked);
        end else begin
            TimeSheetLine.Init;
            TimeSheetLine."Time Sheet No." := TimeSheetNo;
            TimeSheetLine."Line No." := LineNo;
            TimeSheetLine.Insert;
            ValidateTimesheetQuantity(TimeSheetLine, TimesheetDate, HoursWorked);
        end;
    end;

    local procedure ValidateTimesheetQuantity(TimeSheetLine: Record "Time Sheet Line"; TimesheetDate: Date; HoursWorked: Decimal)
    var
        TimeSheetDetail: Record "Time Sheet Detail";
    begin

        if TimeSheetDetail.Get(
             TimeSheetLine."Time Sheet No.",
             TimeSheetLine."Line No.",
             TimesheetDate)
        then begin
            if HoursWorked <> TimeSheetDetail.Quantity then
                TimeSheetLine.TestStatus();

            if HoursWorked = 0 then
                TimeSheetDetail.Delete()
            else begin
                TimeSheetDetail.Quantity := HoursWorked;
                TimeSheetDetail.Modify(true);
            end;
        end else
            if HoursWorked <> 0 then begin
                TimeSheetLine.TestStatus();

                TimeSheetDetail.Init();
                TimeSheetDetail.CopyFromTimeSheetLine(TimeSheetLine);
                TimeSheetDetail.Date := TimesheetDate;
                TimeSheetDetail.Quantity := HoursWorked;
                TimeSheetDetail.Insert(true);
            end;
    end;

    procedure GetTimesheetLineNo(TimeSheetNo: Code[20]): Integer
    var
        TimeSheetLine: Record "Time Sheet Line";
    begin
        TimeSheetLine.Reset();
        TimeSheetLine.SetRange("Time Sheet No.", TimeSheetNo);
        if TimeSheetLine.FindLast() then
            exit(TimeSheetLine."Line No." + 1)
        else
            exit(1);
    end;


    Procedure GetRequestsToApprove(EmployeeNo: Code[20]; Var ApprovalsCount: Integer) Res: Text
    var
        JObj: JsonObject;
        JArr: JsonArray;
        ApprovalEntry: Record "Approval Entry";
        Factory: Codeunit IanSoftFactory;
        RequestsToApprove: Page "Requests To Approve";
        SenderName: Text;
        ApproverName: Text;

    begin
        Res := '';
        ApprovalsCount := 0;
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Approver ID", Factory.GetUserId(EmployeeNo));
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        if ApprovalEntry.FindSet() then begin
            ApprovalsCount := ApprovalEntry.Count;
            repeat
                Clear(JObj);
                JObj.Add('Entry No.', ApprovalEntry."Entry No.");
                JObj.Add('Document Type', format(ApprovalEntry."Document Type"));
                JObj.Add('Document No.', ApprovalEntry."Document No.");
                JObj.Add('Details', ApprovalEntry.RecordDetails);
                Jobj.Add('Record Id', format(ApprovalEntry."Record ID to Approve"));
                JObj.Add('Sender Id', GetName(ApprovalEntry."Sender ID"));
                JObj.Add('Due Date', ApprovalEntry."Due Date");
                Jobj.Add('Amount', ApprovalEntry.Amount);
                JObj.Add('Approver Id', GetName(ApprovalEntry."Approver ID"));
                JObj.Add('Employee No.', EmployeeNo);
                JArr.Add(JObj);
            until ApprovalEntry.Next() = 0;
            JArr.WriteTo(Res);
        end
        else begin
            Clear(JObj);
            JObj.Add('Message', 'No Requests to Approve');
            JObj.WriteTo(Res);
        end;
        exit(Res);
    end;

    local procedure GetName(UserName: Code[50]): Text
    var
        UserSetup: Record "User Setup";
        Emp: Record Employee;
    begin
        UserSetup.Reset();
        UserSetup.SetRange("User ID", UserName);
        if UserSetup.FindFirst() then begin
            if Emp.Get(UserSetup."Employee No.") then begin
                exit(Emp."Full Name");
            end else begin
                exit(UserSetup."User ID");
            end;
        end
        else
            exit(UserName);
    end;

    Procedure Approve(EntryNo: Integer; EmployeeNo: Code[20]; Comments: Text[80]) status: Text
    var
        ApprovalEntry: Record "Approval Entry";
        Factory: Codeunit IanSoftFactory;
        PortalUser: Code[50];
    begin
        ApprovalEntry.Get(EntryNo);
        PortalUser := Factory.GetUserId(EmployeeNo);
        ApproveRecordApprovalRequest(ApprovalEntry."Record ID to Approve", PortalUser);
        InsertComments(ApprovalEntry."Record ID to Approve", Comments, PortalUser);
        status += 'success*The Record has been approved successfully';
    end;

    Procedure Reject(EntryNo: Integer; EmployeeNo: Code[20]; Comments: Text[80]) status: Text
    var
        ApprovalEntry: Record "Approval Entry";
        Factory: Codeunit IanSoftFactory;
        PortalUser: Code[50];
    begin
        ApprovalEntry.Get(EntryNo);
        PortalUser := Factory.GetUserId(EmployeeNo);
        RejectRecordApprovalRequest(ApprovalEntry."Record ID to Approve", PortalUser, Comments);
        InsertComments(ApprovalEntry."Record ID to Approve", Comments, PortalUser);
        status += 'success*The Record has been rejected successfully';
    end;
    //Not being used, convert to global function to use
    local procedure Approve(PortalDocumentType: Enum "Portal Document Type"; DocumentNo: Code[20]; EmployeeNo: Code[20]) status: Text
    var
        ThisRecordID: RecordId;
        "Portal User": Code[50];
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        "Portal User" := IanSoftFactory.GetUserId(EmployeeNo);
        ThisRecordID := GetRecordID(GetApprovalDocumentType(PortalDocumentType), DocumentNo);
        ApproveRecordApprovalRequest(ThisRecordId, "Portal User");
        status += 'success*The Record has been approved successfully';
    end;
    //Not being used, convert to global function to use
    local Procedure Reject(PortalDocumentType: Enum "Portal Document Type"; DocumentNo: Code[20]; EmployeeNo: Code[20]; Comments: Text[80]) status: Text
    var
        ThisRecordID: RecordId;
        PortalUser: Code[50];
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        PortalUser := IanSoftFactory.GetUserId(EmployeeNo);
        ThisRecordID := GetRecordID(GetApprovalDocumentType(PortalDocumentType), DocumentNo);
        RejectRecordApprovalRequest(ThisRecordID, PortalUser, Comments);
        status += 'success*The Record has been rejected successfully';
    end;

    Local procedure InsertComments(RecordIDs: RecordID; Comment: Text[80]; "Portal User": Code[50])
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalCommentLine: Record "Approval Comment Line";
        FindRecordManagement: Codeunit "Find Record Management";
    begin
        ApprovalEntry.reset();
        ApprovalEntry.SetRange("Record ID to Approve", RecordIDs);
        ApprovalEntry.SetRange("Table ID", RecordIDs.TableNo);
        ApprovalEntry.SetRange("Approver ID", "Portal User");
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        if ApprovalEntry.FindFirst() then begin
            //   repeat
            ApprovalCommentLine.Init();
            //ApprovalCommentLine.TransferFields(ApprovalCommentLine);
            ApprovalCommentLine."Entry No." := FindRecordManagement.GetLastEntryIntFieldValue(ApprovalCommentLine, ApprovalCommentLine.FieldNo("Entry No.")) + 1;
            ApprovalCommentLine.Comment := Comment;
            ApprovalCommentLine."Document Type" := ApprovalEntry."Document Type";
            ApprovalCommentLine."User ID" := ApprovalEntry."Approver ID";
            ApprovalCommentLine."Date and Time" := CurrentDateTime;
            ApprovalCommentLine."Workflow Step Instance ID" := ApprovalEntry."Workflow Step Instance ID";
            ApprovalCommentLine."Table ID" := RecordIDs.TableNo;
            ApprovalCommentLine."Document No." := ApprovalEntry."Document No.";
            ApprovalCommentLine."Record ID to Approve" := RecordIDs;
            ApprovalCommentLine.Insert();
            //until ApprovalEntry.Next() = 0;
        end;
    end;

    local procedure RejectRecordApprovalRequest(RecordID: RecordID; "Portal User": Code[50]; Comments: Text[80])
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        ApprovalCommentLine: Record "Approval Comment Line";
    begin
        if not FindOpenApprovalEntryForCurrUser(ApprovalEntry, RecordID, "Portal User") then
            Error(NoReqToRejectErr);
        if Comments = '' then
            error('Please specify rejection reason on the comments.');
        ApprovalEntry.SetRecFilter;
        InsertComments(RecordID, Comments, "Portal User");
        ApprovalsMgmt.RejectApprovalRequests(ApprovalEntry);
    end;

    Local procedure ApproveRecordApprovalRequest(RecordID: RecordID; "Portal User": Code[50])
    var
        ApprovalEntry: Record "Approval Entry";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        if not FindOpenApprovalEntryForCurrUser(ApprovalEntry, RecordID, "Portal User") then
            Error(NoReqToApproveErr);
        ApprovalEntry.SetRecFilter;
        ApprovalsMgmt.ApproveApprovalRequests(ApprovalEntry);
    end;

    Local procedure FindOpenApprovalEntryForCurrUser(var ApprovalEntry: Record "Approval Entry"; RecordID: RecordID; "Portal User": Code[50]): Boolean
    var
        UserSetup: Record "User Setup";
    begin
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Table ID", RecordID.TableNo);
        ApprovalEntry.SetRange("Record ID to Approve", RecordID);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        if not GuiAllowed then
            ApprovalEntry.SetRange("Approver ID", "Portal User")
        else
            ApprovalEntry.SetRange("Approver ID", UserId);
        ApprovalEntry.SetRange("Related to Change", false);
        exit(ApprovalEntry.FindFirst);
    end;

    procedure GetRecordID(ApprovalDocumentType: Enum "Approval Document Type"; DocumentNo: Code[20]): RecordId
    var
        ApprovalEntry: Record "Approval Entry";
    begin
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", DocumentNo);
        ApprovalEntry.SetRange("Document Type", ApprovalDocumentType);
        if ApprovalEntry.FindFirst() then
            exit(ApprovalEntry."Record ID to Approve")
        else
            Error('Could not find recordid of document type %1, document no %2', ApprovalDocumentType, DocumentNo);
    end;



    local procedure GetApprovalDocumentType(PortalDocumentType: Enum "Portal Document Type"): Enum "Approval Document Type"
    var
        AppDocumenType: Enum "Approval Document Type";
    begin
        case PortalDocumentType of
            PortalDocumentType::"Leave Application":
                exit(AppDocumenType::"Leave Application");
            PortalDocumentType::Appraisal:
                exit(AppDocumenType::Appraisal);
            PortalDocumentType::"Employee Requisition":
                exit(AppDocumenType::"Job Requisition");
            PortalDocumentType::"Training Application":
                exit(AppDocumenType::"Training Application");
            PortalDocumentType::"Leave Recall":
                exit(AppDocumenType::"Leave Recall");
            else
                exit(AppDocumenType::" ");
        end;
    end;

    procedure EmployeeCard(EmpNo: Code[20]) ResponseMessage: BigText
    var
        Statistics: array[10] of Decimal;
        AccName: Text[100];
        Employee: Record Employee;
        EmployeeDepandants: Record "Employee Depandants";
        EmployeeBeneficiaries: Record "Employee Beneficiaries";
        TempResponse: BigText;
        EmployeeRelative: Record "Employee Relative";
        EmployeeQualification: Record "Employee Qualification";
        ResponseCode: Code[10];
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
            ResponseMessage.AddText('"National_ID":"' + Employee."National ID" + '",');
            ResponseMessage.AddText('"Passport_Number":"' + Employee."Passport Number" + '",');
            ResponseMessage.AddText('"Marital_Status":"' + Format(Employee."Marital Status") + '",');
            ResponseMessage.AddText('"Religion":"' + Employee.Religion + '",');
            ResponseMessage.AddText('"Phone_No":"' + Employee."Phone No." + '",');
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
            ResponseMessage.AddText('"Probation_Extended_By":"' + Format(Employee."Probation Extended By") + '",');
            ResponseMessage.AddText('"New_Probation_Period_End_Date":"' + Format(Employee."New Probation Period End Date") + '",');
            ResponseMessage.AddText('"Reasons_For_Extension":"' + Employee."Reasons For Extension" + '",');
            ResponseMessage.AddText('"Contract_Start_Date":"' + Format(Employee."Contract Start Date") + '",');
            ResponseMessage.AddText('"Contract_End_Date":"' + Format(Employee."Contract End Date") + '",');
            ResponseMessage.AddText('"Date_of_joining_Medical_Scheme":"' + Format(Employee."Date of joining Medical Scheme") + '",');
            ResponseMessage.AddText('"Grade":"' + Employee.Grade + '",');
            ResponseMessage.AddText('"Pointer":"' + Employee.Pointer + '",');
            ResponseMessage.AddText('"Job_Title":"' + Employee."Job Title" + '",');
            ResponseMessage.AddText('"Global_Dimension_1_Code":"' + Employee."Global Dimension 1 Code" + '",');
            ResponseMessage.AddText('"Global_Dimension_2_Code":"' + Employee."Global Dimension 2 Code" + '",');
            ResponseMessage.AddText('"Department_Name":"' + Employee."Department Name" + '",');
            ResponseMessage.AddText('"Probation_Period_Extended":"' + Format(Employee."Probation Period Extended") + '",');
            ResponseMessage.AddText('"Notice_Period":"' + Format(Employee."Notice Period") + '",');
            ResponseMessage.AddText('"Probation_Status":"' + Format(Employee."Probation Status") + '",');
            ResponseMessage.AddText('"Line_Manager_Name":"' + Employee."Supervisor One Name" + '",');
            ResponseMessage.AddText('"Overview_Manager_Name":"' + Employee."Supervisor[2] Name" + '",');
            ResponseMessage.AddText('"Cause_of_Inactivity_Code":"' + Employee."Cause of Inactivity Code" + '",');
            ResponseMessage.AddText('"Termination_Date":"' + Format(Employee."Termination Date") + '",');
            ResponseMessage.AddText('"Grounds_for_Term_Code":"' + Employee."Grounds for Term. Code" + '",');
            ResponseMessage.AddText('"Suspend_Leave_Application":"' + Format(Employee."Suspend Leave Application") + '",');
            ResponseMessage.AddText('"Nature_Of_Employment":"' + Format(Employee."Nature Of Employment") + '",');
            ResponseMessage.AddText('"Disabled":"' + Format(Employee.Disabled) + '",');
            ResponseMessage.AddText('"Line_Manager_Name":"' + Employee."Supervisor One Name" + '",');
            ResponseMessage.AddText('"Status":"' + Format(Employee.Status) + '",');
            ResponseMessage.AddText('"Overview_Manager_Name":"' + Employee."Supervisor[2] Name" + '",');
            ResponseMessage.AddText('"KRA_Number":"' + Employee."KRA Number" + '",');
            ResponseMessage.AddText('"SHIF_Number":"' + Employee."SHIF Number" + '",');
            ResponseMessage.AddText('"NSSF_Number":"' + Employee."NSSF Number" + '",');
            ResponseMessage.AddText('"Employee_Posting_Group":"' + Employee."Employee Posting Group" + '",');
            ResponseMessage.AddText('"Bank_Code":"' + Employee."Bank Code" + '",');
            ResponseMessage.AddText('"Bank_Name":"' + Employee."Bank Name" + '",');
            ResponseMessage.AddText('"Bank_Branch_No":"' + Employee."Bank Branch No." + '",');
            ResponseMessage.AddText('"Bank_Account_No":"' + Employee."Bank Account No." + '",');
            ResponseMessage.AddText('"Type_of_Employee":"' + Format(Employee."Type of Employee") + '",');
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

    Procedure UploadDocument(RecId: RecordId; Base64: Text; FileName: Text): Text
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
        exit('Success');
    end;

    local Procedure GetDocumentTypeFromRecId(RecId: RecordId): Enum "Attachment Document Type"
    var
        RecRef: RecordRef;
        FieldRef: FieldRef;
    begin
        RecRef := RecId.GetRecord;
        FieldRef := RecRef.Field(1);
        case RecRef.Number of
            Database::"Training Need":
                exit(Enum::"Attachment Document Type"::"Training Need");
            Database::"Training Application":
                exit(Enum::"Attachment Document Type"::"Training Application");
            Database::"Leave Application":
                exit(Enum::"Attachment Document Type"::"Leave Application");
            Database::"Group Training Header":
                exit(Enum::"Attachment Document Type"::"Training Need");
        end;
    end;

    Procedure RetrieveDocument(RecId: RecordId) ResponseMessage: BigText;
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

    Procedure ApplyLeavePlan(PlanNo: Code[20]; EmployeeNo: Code[20]; LineNo: Integer): Text
    Var
        LeavePlan: Record "Leave Plan Lines";
        HRLeaveJnlManagement: Codeunit "HR Leave Jnl Management";
    begin
        LeavePlan.Reset();
        LeavePlan.SetRange("Plan No.", PlanNo);
        LeavePlan.SetRange("Employee Code.", EmployeeNo);
        LeavePlan.SetRange("Line No", LineNo);
        if not LeavePlan.FindFirst() then
            Error('Leave Plan Not Found');
        HRLeaveJnlManagement.ApplyLeaveFromLeavePlan(LeavePlan);
        exit('success*The Leave Plan has been applied successfully');
    end;

    Procedure GetLeavePlans(Calendar: Code[20]; EmpNo: Code[20]) Res: Text
    var
        OrganisationMgt: Codeunit "Organisation Management";
    begin
        exit(OrganisationMgt.GetLeavePlans(Calendar, EmpNo));
    end;

    Procedure GetLeaveApplications(Calendar: Code[20]; EmpNo: Code[20]) Res: Text
    var
        OrganisationMgt: Codeunit "Organisation Management";
    begin
        exit(OrganisationMgt.GetLeaveApplications(Calendar, EmpNo));
    end;

    procedure CalculateMonthlyPayment(LoanAmount: Decimal; InterestRate: Decimal; MonthsToPay: Integer) MonthlyPayment: Decimal
    var
        MonthlyRate: Decimal;
        NumberOfPayments: Integer;

    begin
        MonthlyRate := (InterestRate / 100) / 12;
        NumberOfPayments := MonthsToPay;

        if MonthlyRate = 0 then
            MonthlyPayment := LoanAmount / NumberOfPayments
        else
            MonthlyPayment := LoanAmount * (MonthlyRate * Power(1 + MonthlyRate, NumberOfPayments)) /
                              (Power(1 + MonthlyRate, NumberOfPayments) - 1);

        exit(MonthlyPayment);
    end;

    procedure UpdateAppraisalComment(AppraisalNo: Code[20]; EmpNo: Code[20]; Comment: Text[300]; goalsettingstatus: Option New,"Supervisor Level","Supervisor Two",Closed,Nullified; mystatus: Option " ","Appraisee Level","Supervisor Level","Supervisor Two",Closed,"Agreement Level",Nullified; eystatus: Option " ","Appraisee Level","Supervisor Level","Supervisor Two","Agreement Level",Closed,Nullified): Text
    var
        AppraisalComment: Record "Appraisal Comment";
        AppraisalHeader: Record "Appraisal Header";
        IanSoftFactory: Codeunit IanSoftFactory;
        PortalUser: Code[50];
    begin
        AppraisalComment.Init();
        AppraisalComment."Appraisal No" := AppraisalNo;
        AppraisalComment.Validate("Employee No", EmpNo);
        AppraisalComment.Validate(Comments, Comment);
        AppraisalComment."Appraisal Status" := GetAppraisalStatus(goalsettingstatus, mystatus, eystatus);
        AppraisalComment.Insert(true);
    end;

    local procedure GetAppraisalStatus(goalsettingstatus: Option New,"Supervisor Level","Supervisor Two",Closed,Nullified; mystatus: Option " ","Appraisee Level","Supervisor Level","Supervisor Two",Closed,"Agreement Level",Nullified; eystatus: Option " ","Appraisee Level","Supervisor Level","Supervisor Two","Agreement Level",Closed,Nullified): Text
    var
        StatusText: Text;
    begin
        StatusText := '';
        if goalsettingstatus <> goalsettingstatus::Closed then begin
            StatusText := 'Goal Setting - ' + format(goalsettingstatus);
            exit(StatusText);
        end;
        if mystatus <> mystatus::Closed then begin
            StatusText += 'Mid year - ' + format(mystatus);
            exit(StatusText);
        end;
        if eystatus <> eystatus::Closed then begin
            StatusText += 'End year - ' + format(eystatus);
            exit(StatusText);
        end;
        statusText := 'Closed';
        exit(StatusText);
    end;

    procedure UploadPortalDocument(DocID: code[100]; FilePath: text; DocType: text): Text
    var
        RecID: RecordId;
        FileName: Text;
        TempFile: File;
        RecRef: RecordRef;
        RecLink: Record "Record Link";
        LineNo: Integer;
        DocName: Text;
        UploadFile: Text[250];
        LeaveApplication: Record "Leave Application";
        TrainingNeeds: Record "Training Need";
        TrainingApplication: Record "Training Application";
    begin
        FilePath := FilePath;
        RecLink.Reset();
        if RecLink.FindLast() then
            LineNo := RecLink."Link ID" + 1
        else
            LineNo := 1;
        Commit();

        //Leave Application
        if (DocType = 'Leave') then begin
            LeaveApplication.Reset();
            LeaveApplication.SetRange("Application No", DocID);
            if LeaveApplication.FindFirst() then
                RecID := LeaveApplication.RecordId;
        end;

        //Training Needs
        if (DocType = 'Training') then begin
            TrainingNeeds.Reset();
            TrainingNeeds.SetRange("Document No", DocID);
            if TrainingNeeds.FindFirst() then
                RecID := TrainingNeeds.RecordId;
        end;

        //Training Application
        if (DocType = 'Training_Applications') then begin
            TrainingApplication.Reset();
            TrainingApplication.SetRange("Application No", DocID);
            if TrainingApplication.FindFirst() then
                RecID := TrainingApplication.RecordId;
        end;


        RecLink.Init();
        RecLink."Link ID" := LineNo;
        RecLink."Record ID" := RecID;
        RecLink.URL1 := FilePath;// + '/' + FileName
        RecLink.Description := FilePath;
        RecLink.Type := RecLink.Type::Link;
        RecLink.Created := CurrentDateTime;
        RecLink.Company := CompanyName;
        RecLink."User ID" := UserId;
        RecLink.Insert();

        exit(FileName);
        FilePath := '';
    end;

    procedure GetDepartmentHead(Department: Code[20]; DepartmentCode: Code[20]; EmployeeNo: Code[20]): Boolean
    var
        DimensionValue: Record "Dimension Value";
        IsHOD: Boolean;
    begin
        IsHOD := false;
        if DimensionValue.Get('DEPARTMENT', DepartmentCode) then begin
            DimensionValue.TestField("Headed By");
            if EmployeeNo = DimensionValue."Headed By" then
                IsHOD := true;
        end;
        exit(IsHOD);
    end;
}
