codeunit 52203451 "Get Staff on Leave"
{

    trigger OnRun()
    begin
        StaffonLeave.Reset();
        StaffonLeave.DeleteAll;

        leaveApplication.Reset();
        leaveApplication.SetRange(Status, leaveApplication.Status::Approved);
        leaveApplication.SetRange(Posted, true);
        if leaveApplication.FindSet then begin
            repeat
                if (Today >= leaveApplication."Start Date") and (Today <= leaveApplication."End Date") then begin
                    StaffonLeave.Init;
                    StaffonLeave."Employee No" := leaveApplication."Employee No";
                    StaffonLeave."Employee Name" := leaveApplication."Employee Name";
                    StaffonLeave."Leave Type" := leaveApplication."Leave Type Decription";
                    StaffonLeave."Start Date" := leaveApplication."Start Date";
                    StaffonLeave."End Date" := leaveApplication."End Date";
                    Employee.Get(leaveApplication."Employee No");
                    StaffonLeave."Supervisor No" := Employee."Manager No.";
                    StaffonLeave.Department := Employee."Department Name";
                    StaffonLeave.Reliever := leaveApplication."Reliever Name";
                    StaffonLeave.Section := Employee."Global Dimension 3 Code";
                    StaffonLeave.Insert;
                end;
            until leaveApplication.Next = 0;
        end;
    end;

    var
        leaveApplication: Record "leave Application";
        Employee: Record Employee;
        StaffonLeave: Record "Staff on Leave";
}

