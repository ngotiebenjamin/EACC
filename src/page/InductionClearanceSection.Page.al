page 52203630 "Induction Clearance Section"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Induction Clearance Section";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("HOD No"; Rec."HOD No")
                {
                    Applicationarea = all;
                }
                field("HOD Name"; Rec."HOD Name")
                {
                    Applicationarea = all;
                }
                field(Department; Rec.Department)
                {
                    Applicationarea = all;
                }
                field(Sequence; Rec.Sequence)
                {
                    Applicationarea = all;
                }
                field("Induction No"; Rec."Induction No")
                {
                    Applicationarea = all;
                }
                field(Status; rec.Status)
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
                    ClearingStaff.SetRange(Department, Rec.Department);
                    ClearingStaff.findfirst();
                    ClearingStaff.TestField(Substitute);
                    Employee.Get(ClearingStaff.Substitute);
                    Rec."HOD No" := Employee."No.";
                    Rec."HOD Name" := Employee."Full Name";
                    Rec.Modify;
                    ExitClearanceForm.Reset();
                    ExitClearanceForm.SetRange("Employee No", Rec."Employee No");
                    if ExitClearanceForm.FindFirst() then begin
                        ExitClearanceForm."Action ID" := ClearingStaff.Substitute;
                        ExitClearanceForm.Modify(true);
                    end;
                    //Rec.MODIFY(TRUE);

                    Message('Successfully done');
                end;
            }
        }
    }

    var
        ClearingStaff: Record "Induction Departments";
        Employee: Record Employee;
        ExitClearanceForm: Record "Employee Induction Header";
}

