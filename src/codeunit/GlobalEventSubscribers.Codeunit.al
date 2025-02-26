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

    var
        myInt: Integer;
}