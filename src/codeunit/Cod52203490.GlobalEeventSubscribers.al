codeunit 52203490 GlobalEeventSubscribers
{
    trigger OnRun()
    begin

    end;

    [EventSubscriber(ObjectType::Page, Page::"Requests to Approve", OnOpenPageOnAfterSetUserIdFilter, '', true, true)]
    local procedure OnOpenPageOnAfterSetUserIdFilter(var ApprovalEntry: Record "Approval Entry")
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.get(UserId);
        if UserSetup."Approval Administrator" then begin
            Clear(ApprovalEntry);
            ApprovalEntry.FilterGroup(2);
            ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
            ApprovalEntry.FilterGroup(0);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", OnAfterRejectSelectedApprovalRequest, '', true, true)]
    local procedure UpdateApprovalEntryStatusAfterRejection(var ApprovalEntry: Record "Approval Entry")
    var
        RecRef: RecordRef;
        TrainingNeed: Record "Training Need";
        HRNotificationHandler: Codeunit "HR Notification Handler";
    begin
        //TRAINING NEED
        TrainingNeed.Reset();
        TrainingNeed.SetRange("Document No", ApprovalEntry."Document No.");
        if TrainingNeed.FindFirst() then begin
            TrainingNeed.Status := TrainingNeed.Status::New;
            TrainingNeed.Modify();
        end;
    end;

    var
        myInt: Integer;
}