page 52203637 "Induction Schedule Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Induction Schedule Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field(No; Rec.No)
                {
                    Applicationarea = all;
                }
                field("Schedule Start Date"; Rec."Schedule Start Date")
                {
                    Applicationarea = all;
                }
                field("Schedule End Date"; Rec."Schedule End Date")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                part(Control10; "Induction Items")
                {
                    Applicationarea = all;
                }
            }
            part(Control7; "Induction Schedule Subform")
            {
                SubPageLink = "Schedule No" = FIELD(No);
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Assign Employees")
            {
                Image = Add;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Clear(InductionEmployeeLookUp);
                    Rec.TestField("Schedule Start Date");
                    Employee.Reset();
                    Employee.SetRange(Status, Employee.Status::Active);
                    if Employee.FindSet then begin
                        InductionEmployeeLookUp.SetTableView(Employee);
                        InductionEmployeeLookUp.LookupMode := true;
                        InductionEmployeeLookUp.InitializePaarams(Rec.No, 0);
                        InductionEmployeeLookUp.RunModal;
                    end;
                end;
            }
            action(Initialize)
            {
                Image = Start;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    rec.TestField(Status, rec.Status::New);
                    if not Confirm('Are you sure you want to initialize?') then
                        exit;

                    //HrAppraisalManagement.IanInitializeInduction(Rec);
                    rec.Status := Rec.Status::Initiated;
                    if Rec.Modify then
                        Message('successfully initiated');
                end;
            }
        }
    }

    var
        InductionEmployeeLookUp: Page "Induction Employee LookUp";
        Employee: Record Employee;
        HrAppraisalManagement: Codeunit "Hr Induction Management";
}

