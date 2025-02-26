page 52203898 "Workflow User Group Members ES"
{
    Caption = 'Workflow User Group Members';
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Workflow User Group Member ESS";


    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Sender; Rec."Sender No.")
                {
                    Applicationarea = all;
                }
                field("Sender Name"; Rec."Sender Name")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field(Approver; Rec."Approver No.")
                {
                    Caption = 'Approver';
                    LookupPageID = "Employee List All";
                    ToolTip = 'Specifies the name of the workflow user.';
                    ApplicationArea = all;
                }
                field("Approver Name"; Rec."Approver Name")
                {
                    ApplicationArea = all;
                    Editable = false;
                    ToolTip = 'Specifies the order of approvers when an approval workflow involves more than one approver.';
                }
                field("Sequence No."; Rec."Sequence No.")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Get From Employee Data")
            {
                Image = CopyWorksheet;
                ApplicationArea = all;
                ToolTip = 'Get From Employee';
                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to create approval user group members from employee records?') then
                        exit;
                    UserGroup.Get(Rec."Workflow User Group Code");
                    Factory.GenerateESSWorkflowUserGroupMember(UserGroup);


                end;
            }
        }
    }

    var
        UserGroup: Record "Workflow User Group";
        Employee: Record Employee;
        WorkflowUserGroupMemberESS: Record "Workflow User Group Member ESS";
        Factory: Codeunit IanSoftFactory;
}

