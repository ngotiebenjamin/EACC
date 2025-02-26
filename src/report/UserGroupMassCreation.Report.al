report 52203594 "User Group Mass Creation"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/User Group Mass Creation.rdlc';

    dataset
    {
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("User Group"; UserGroup)
                {
                    TableRelation = "Workflow User Group".Code;
                }
                field("Nature of Creation"; NatureofCreation)
                {
                }
                field("Employee To Replace"; EmployeeToReplace)
                {
                    TableRelation = Employee."No.";
                }
                field("Replace With"; ReplaceWith)
                {
                    TableRelation = Employee."No.";
                }
                field("Approver 1"; Approver1)
                {
                    TableRelation = Employee."No.";
                }
                field("Approver 2"; Approver2)
                {
                    TableRelation = Employee."No.";
                }
                field("Approver 3"; Approver3)
                {
                    TableRelation = Employee."No.";
                }
                field("Approver 4"; Approver4)
                {
                    TableRelation = Employee."No.";
                }
                field("Approver 5"; Approver5)
                {
                    TableRelation = Employee."No.";
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPostReport()
    begin
        if WorkflowUserGroup.Get(UserGroup) then begin
            if NatureofCreation in [NatureofCreation::Replace] then begin
                if EmployeeToReplace = '' then
                    Error('Ypu must select employee to replace');
                if ReplaceWith = '' then
                    Error('You have to select the employee to replace with');
                WorkflowUserGroupMemberESS.Reset();
                WorkflowUserGroupMemberESS.SetRange("Approver No.", EmployeeToReplace);
                WorkflowUserGroupMemberESS.SetRange("Workflow User Group Code", UserGroup);
                if WorkflowUserGroupMemberESS.FindSet then begin
                    ProgressWindow.Open('Processing for : #1#######################################');
                    repeat
                        ProgressWindow.Update(1, WorkflowUserGroupMemberESS."Sender No.");
                        if WorkflowUserGroupMemberESSCopy.Get(WorkflowUserGroupMemberESS."Workflow User Group Code", EmployeeToReplace, WorkflowUserGroupMemberESS."Sender No.") then
                            WorkflowUserGroupMemberESSCopy.Rename(WorkflowUserGroupMemberESS."Workflow User Group Code", ReplaceWith, WorkflowUserGroupMemberESS."Sender No.");
                    until WorkflowUserGroupMemberESS.Next = 0;
                    ProgressWindow.Close;
                end;
            end;
            if NatureofCreation in [NatureofCreation::New] then begin
                Employee.Reset();
                Employee.SetRange(Status, Employee.Status::Active);
                if Employee.FindFirst() then begin
                    ProgressWindow.Open('Processing for : #1#######################################');
                    repeat
                        ProgressWindow.Update(1, Employee."Full Name");
                        if Approver1 <> '' then begin
                            WorkflowUserGroupMemberESS.Init;
                            WorkflowUserGroupMemberESS."Workflow User Group Code" := WorkflowUserGroup.Code;
                            WorkflowUserGroupMemberESS.Validate("Approver No.", Approver1);
                            WorkflowUserGroupMemberESS.Validate("Sender No.", Employee."No.");
                            WorkflowUserGroupMemberESS."Sequence No." := 1;
                            if not WorkflowUserGroupMemberESS.Get(UserGroup, Approver1, Employee."No.") then
                                WorkflowUserGroupMemberESS.Insert;
                        end;
                        if Approver2 <> '' then begin
                            WorkflowUserGroupMemberESS.Init;
                            WorkflowUserGroupMemberESS."Workflow User Group Code" := WorkflowUserGroup.Code;
                            WorkflowUserGroupMemberESS.Validate("Approver No.", Approver2);
                            WorkflowUserGroupMemberESS.Validate("Sender No.", Employee."No.");
                            WorkflowUserGroupMemberESS."Sequence No." := 2;
                            if not WorkflowUserGroupMemberESS.Get(UserGroup, Approver2, Employee."No.") then
                                WorkflowUserGroupMemberESS.Insert;
                        end;
                        if Approver3 <> '' then begin
                            WorkflowUserGroupMemberESS.Init;
                            WorkflowUserGroupMemberESS."Workflow User Group Code" := WorkflowUserGroup.Code;
                            WorkflowUserGroupMemberESS.Validate("Approver No.", Approver3);
                            WorkflowUserGroupMemberESS.Validate("Sender No.", Employee."No.");
                            WorkflowUserGroupMemberESS."Sequence No." := 3;
                            if not WorkflowUserGroupMemberESS.Get(UserGroup, Approver5, Employee."No.") then
                                WorkflowUserGroupMemberESS.Insert;
                        end;
                        if Approver4 <> '' then begin
                            WorkflowUserGroupMemberESS.Init;
                            WorkflowUserGroupMemberESS."Workflow User Group Code" := WorkflowUserGroup.Code;
                            WorkflowUserGroupMemberESS.Validate("Approver No.", Approver4);
                            WorkflowUserGroupMemberESS.Validate("Sender No.", Employee."No.");
                            WorkflowUserGroupMemberESS."Sequence No." := 4;
                            if not WorkflowUserGroupMemberESS.Get(UserGroup, Approver4, Employee."No.") then
                                WorkflowUserGroupMemberESS.Insert;
                        end;
                        if Approver5 <> '' then begin
                            WorkflowUserGroupMemberESS.Init;
                            WorkflowUserGroupMemberESS."Workflow User Group Code" := WorkflowUserGroup.Code;
                            WorkflowUserGroupMemberESS.Validate("Approver No.", Approver5);
                            WorkflowUserGroupMemberESS.Validate("Sender No.", Employee."No.");
                            WorkflowUserGroupMemberESS."Sequence No." := 5;
                            if not WorkflowUserGroupMemberESS.Get(UserGroup, Approver5, Employee."No.") then
                                WorkflowUserGroupMemberESS.Insert;
                        end;
                    until Employee.Next = 0;
                    ProgressWindow.Close();
                end;
            end;
            if NatureofCreation in [NatureofCreation::Addition] then begin
                WorkflowUserGroupMemberESS.Reset();
                WorkflowUserGroupMemberESS.SetRange("Workflow User Group Code", UserGroup);
                if WorkflowUserGroupMemberESS.FindFirst() then begin
                    Employee.Reset();
                    Employee.SetRange(Status, Employee.Status::Active);
                    if Employee.FindFirst() then begin
                        ProgressWindow.Open('Processing for #1##########################');
                        repeat
                            ProgressWindow.Update(1, Employee."Full Name");
                            if Approver1 <> '' then begin
                                WorkflowUserGroupMemberESS.Init;
                                WorkflowUserGroupMemberESS."Workflow User Group Code" := WorkflowUserGroup.Code;
                                WorkflowUserGroupMemberESS.Validate("Approver No.", Approver1);
                                WorkflowUserGroupMemberESS.Validate("Sender No.", Employee."No.");
                                WorkflowUserGroupMemberESS."Sequence No." := 1;
                                if not WorkflowUserGroupMemberESS.Get(UserGroup, Approver1, Employee."No.") then
                                    WorkflowUserGroupMemberESS.Insert;
                            end;
                            if Approver2 <> '' then begin
                                WorkflowUserGroupMemberESS.Init;
                                WorkflowUserGroupMemberESS."Workflow User Group Code" := WorkflowUserGroup.Code;
                                WorkflowUserGroupMemberESS.Validate("Approver No.", Approver2);
                                WorkflowUserGroupMemberESS.Validate("Sender No.", Employee."No.");
                                WorkflowUserGroupMemberESS."Sequence No." := 2;
                                if not WorkflowUserGroupMemberESS.Get(UserGroup, Approver2, Employee."No.") then
                                    WorkflowUserGroupMemberESS.Insert;
                            end;
                            if Approver3 <> '' then begin
                                WorkflowUserGroupMemberESS.Init;
                                WorkflowUserGroupMemberESS."Workflow User Group Code" := WorkflowUserGroup.Code;
                                WorkflowUserGroupMemberESS.Validate("Approver No.", Approver3);
                                WorkflowUserGroupMemberESS.Validate("Sender No.", Employee."No.");
                                WorkflowUserGroupMemberESS."Sequence No." := 3;
                                if not WorkflowUserGroupMemberESS.Get(UserGroup, Approver3, Employee."No.") then
                                    WorkflowUserGroupMemberESS.Insert;
                            end;
                            if Approver4 <> '' then begin
                                WorkflowUserGroupMemberESS.Init;
                                WorkflowUserGroupMemberESS."Workflow User Group Code" := WorkflowUserGroup.Code;
                                WorkflowUserGroupMemberESS.Validate("Approver No.", Approver4);
                                WorkflowUserGroupMemberESS.Validate("Sender No.", Employee."No.");
                                WorkflowUserGroupMemberESS."Sequence No." := 4;
                                if not WorkflowUserGroupMemberESS.Get(UserGroup, Approver4, Employee."No.") then
                                    WorkflowUserGroupMemberESS.Insert;
                            end;
                            if Approver5 <> '' then begin
                                WorkflowUserGroupMemberESS.Init;
                                WorkflowUserGroupMemberESS."Workflow User Group Code" := WorkflowUserGroup.Code;
                                WorkflowUserGroupMemberESS.Validate("Approver No.", Approver5);
                                WorkflowUserGroupMemberESS.Validate("Sender No.", Employee."No.");
                                WorkflowUserGroupMemberESS."Sequence No." := 5;
                                if not WorkflowUserGroupMemberESS.Get(UserGroup, Approver5, Employee."No.") then
                                    WorkflowUserGroupMemberESS.Insert;
                            end;
                        until Employee.Next = 0;
                        ProgressWindow.Close;
                    end;
                end;
            end;
        end;
    end;

    var
        Approver1: Code[20];
        Approver2: Code[20];
        Approver3: Code[20];
        Approver4: Code[20];
        Approver5: Code[20];
        NatureofCreation: Option New,Addition,Replace;
        WorkflowUserGroup: Record "Workflow User Group";
        UserGroup: Code[50];
        WorkflowUserGroupMemberESS: Record "Workflow User Group Member ESS";
        Employee: Record Employee;
        ProgressWindow: Dialog;
        EmployeeToReplace: Code[20];
        ReplaceWith: Code[20];
        WorkflowUserGroupMemberESSCopy: Record "Workflow User Group Member ESS";
}

