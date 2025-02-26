page 52203586 "Headlines"
{
    PageType = HeadlinePart;
    ApplicationArea = all;

    layout
    {
        area(Content)
        {
            field(Headline1; Text001)
            {
                ApplicationArea = all;
            }
            field(Headline2; GetAppraisalStatus())
            {
                ApplicationArea = all;
            }
            field(HeadLine5; GetStaffOnLeave())
            {
                ApplicationArea = all;
            }
        }
    }
    trigger OnOpenPage()
    var
        Users: Record User;
        UserSetup: Record "User Setup";
        Employee: Record Employee;
    begin
        if UserSetup.Get(UserId) then begin
            Employee.Reset();
            Employee.SetRange("No.", UserSetup."Employee No.");
            if Employee.FindFirst() then Text001 := 'Hello ' + Employee."First Name"
        end;
    end;

    local procedure GetStaffOnLeave() StaffCount: Text[250]
    var
        StaffonLeave: Record "Staff on Leave";
    begin
        StaffCount := '';
        StaffonLeave.Reset();
        if StaffonLeave.FindSet() then
            StaffCount := 'The total staff on leave are ' + Format(StaffonLeave.Count)
        else
            StaffCount := 'There are no staff on leave';
        exit(StaffCount);
    end;

    local procedure GetAppraisalStatus() StaffCount: Text[250]
    var
        Users: Record User;
        UserSetup: Record "User Setup";
        Employee: Record Employee;
        PortalFactory: Codeunit "Portal Factory";
    begin
        if UserSetup.Get(UserId) then begin
            Employee.Reset();
            Employee.SetRange("No.", UserSetup."Employee No.");
            if Employee.FindFirst() then
                StaffCount := 'Your Appraisal status is :' + PortalFactory.IanGetAppraisalStatus(Employee."No.");
        end;
        exit(StaffCount);
    end;

    var
        UserSetup: Record "User Setup";
        Text001: Text[250];
        StaffonLeave: Record "Staff on Leave";
        loans: Integer;
}
