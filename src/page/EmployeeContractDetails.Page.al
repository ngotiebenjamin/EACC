page 52203526 "Employee Contract Details"
{
    DeleteAllowed = true;
    Editable = true;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    PromotedActionCategories = 'Grant,Process';
    SourceTable = "Employee Contract Details";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
               // Editable = false;
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Contract Code"; Rec."Contract Code")
                {
                    Applicationarea = all;
                }
                field("Contract Description"; Rec."Contract Description")
                {
                    Applicationarea = all;
                }
                field("Contract Start Date"; Rec."Contract Start Date")
                {
                    Applicationarea = all;
                }
                field("Contract Period"; Rec."Contract Period")
                {
                    Applicationarea = all;
                }
                field("Contract End Date"; Rec."Contract End Date")
                {
                    Applicationarea = all;
                }
                field("Notice Period"; Rec."Notice Period")
                {
                    Applicationarea = all;
                }
                field("Contract Status"; Rec."Contract Status")
                {
                    Applicationarea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Applicationarea = all;
                }
                field(Grade; rec.Grade)
                {
                    Applicationarea = all;
                }
                field(Salary; rec.Salary)
                {
                    Applicationarea = all;
                }
                field("Manager Name"; Rec."Manager Name")
                {
                    Applicationarea = all;
                }
                field(Department; rec.Department)
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Grant Details")
            {
                Visible =false;
                Image = Hierarchy;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                RunObject = Page "New Employee Donors";
                ApplicationArea = all;
                RunPageLink = "Contract Line No" = FIELD("Line No"),
                              "Employee No" = FIELD("Employee No");
            }
            action(deActivate)
            {
                Image = DeactivateDiscounts;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to deactivate the contract?') then
                        exit;

                    Rec."Contract Status" := Rec."Contract Status"::Inactive;
                    if rec.Modify then
                        Message('Successfully deactivated');
                end;
            }
            action(Activate)
            {
                Image = ActivateDiscounts;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to deactivate the contract?') then
                        exit;

                    rec."Contract Status" := Rec."Contract Status"::Active;
                    if Rec.Modify then
                        Message('Successfully deactivated');
                end;
            }
        }
    }
}

