page 52203471 "Clearance Status"
{
    DeleteAllowed = true;
    Editable = true;
    InsertAllowed = true;
    ModifyAllowed = true;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Clearing Staff";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Exit No"; Rec."Exit No")
                {
                    Applicationarea = all;
                }
                field("Form No"; Rec."Form No")
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Clearing Employee"; Rec."Clearing Employee")
                {
                    Applicationarea = all;
                }
                field("Clearing Employee Name"; Rec."Clearing Employee Name")
                {
                    Applicationarea = all;
                }
                field(Section; Rec.Section)
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field(Sequence; Rec.Sequence)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Delegate)
            {
                Image = Delegate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if Rec.Status in [Rec.Status::Cleared] then
                        Error('Cannot delegate a cleared section');
                    if not Confirm('Are you sure you want to delegate for employee ' + Format(Rec."Employee No")) then
                        exit;


                    ClearingStaff.Reset();
                    ClearingStaff.SetRange(Section, Rec.Section);
                    ClearingStaff.findfirst();
                    ClearingStaff.TestField(Substitute);
                    Employee.Get(ClearingStaff.Substitute);
                    if Rec.Rename(Rec."Exit No", Rec."Employee No", ClearingStaff.Substitute, Rec.Sequence) then begin
                        Rec."Clearing Employee Name" := Employee."Full Name";
                        Rec.Modify;
                        ExitClearanceForm.Reset();
                        ExitClearanceForm.SetRange("Employee No", Rec."Employee No");
                        if ExitClearanceForm.FindFirst() then begin
                            ExitClearanceForm."Responsible Employee" := ClearingStaff.Substitute;
                            ExitClearanceForm.Modify(true);
                        end;
                    end;
                    //Rec.MODIFY(TRUE);
                end;
            }
        }
    }

    var
        ExitClearanceForm: Record "Exit Clearance Form";
        EmployeeClearingStaff: Record "Employee Clearing Staff";
        ClearingStaff: Record "Clearing Staff";
        Employee: Record Employee;
}

