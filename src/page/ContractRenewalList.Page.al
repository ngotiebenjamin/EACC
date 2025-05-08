page 52203495 "Contract Renewal List"
{
    CardPageID = "Contract Renewal Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Change Request";
    SourceTableView = WHERE("Nature of Change" = FILTER("Contract Renewal"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Approval Status"; Rec."Approval Status")
                {
                    Applicationarea = all;
                }
                field("Created By"; Rec."Created By")
                {
                    Applicationarea = all;
                }
                field("Approval Details"; ApprovalDetails)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(Delegate)
            {
                Image = Delegate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.TestField("Approval Status", Rec."Approval Status"::New);
                    if not Confirm('Are you sure you want to delegate the selected COC') then
                        exit;

                    Clear(CoCDelegationDialog);
                    CoCDelegationDialog.LookupMode(true);
                    CoCDelegationDialog.RunModal;
                    if CoCDelegationDialog.IanGetEmployeeNo() <> '' then begin
                        Rec."Created By" := CoCDelegationDialog.IanGetEmployeeNo();
                        Rec.Modify(true);
                    end else
                        Message('you selected no employee');
                end;
            }
        }
    }

    var
        CoCDelegationDialog: Page "CoC Delegation Dialog";
        ApprovalDetails: Text;
}

