codeunit 52203505 "Portal Approvals"
{
    trigger OnRun()
    begin

    end;
      Procedure SendApproval(RecId: RecordId; EmployeeNo: Code[20]) status: Text
    var
        ApprovalEntry: Record "Approval Entry";
        Factory: Codeunit IanSoftFactory;
        PortalUser: Code[50];
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        begin
            PortalUser := Factory.GetUserId(EmployeeNo);
            
        end;
}
