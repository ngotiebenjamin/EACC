page 52203488 "Contract Change Conditions Lin"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Contract Change Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Contract Code"; Rec."Contract Code")
                {
                    Editable = false;
                }
                field("Contract Description"; Rec."Contract Description")
                {
                    Editable = false;
                }
                field("Contract Start Date"; Rec."Contract Start Date")
                {
                    Editable = false;
                }
                field("Contract Period"; Rec."Contract Period")
                {
                    Editable = false;
                }
                field("Contract End Date"; Rec."Contract End Date")
                {
                    Editable = false;
                }
                field("Notice Period"; Rec."Notice Period")
                {
                    Editable = false;
                }
                field("Employee Title"; Rec."Employee Title")
                {
                    Editable = false;
                }
                field("Job Code"; Rec."Job Code")
                {
                    Editable = IsFieldEditable;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Editable = false;
                }
                field("Supervisor One"; Rec."Supervisor One")
                {
                    Editable = IsFieldEditable;
                }
                field("Manager Name"; Rec."Manager Name")
                {
                    Editable = false;
                }
                field(Department; Rec.Department)
                {
                    Editable = false;
                }
                field(Grade; Rec.Grade)
                {
                    Editable = IsFieldEditable;
                }
                field(Pointer; Rec.Pointer)
                {
                    Editable = IsFieldEditable;
                }
                field(Salary; Rec.Salary)
                {
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                }
                field("Change No"; Rec."Change No")
                {
                    Visible = false;
                }
                field("Line No"; Rec."Line No")
                {
                    Visible = false;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("History Conditions")
            {
                Enabled = OldGrantEnabled;
                action("Grant Details")
                {
                    Image = Hierarchy;
                    ApplicationArea = all;
                    RunObject = Page "Employee Donors";
                    RunPageLink = "Contract Line No" = FIELD("Line No"),
                                  "Employee No" = FIELD("Employee No");
                }
            }
            group("New Conditions")
            {
                Enabled = GrantEnabled;
                action("New Grant Details")
                {
                    Image = Hierarchy;
                    ApplicationArea = all;
                    RunObject = Page "New Employee Donors";
                    RunPageLink = "Employee No" = FIELD("Employee No"),
                                  "Contract Line No" = FIELD("Line No"),
                                  "Contract Code" = FIELD("Contract Code");
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IanControlPageAppearance
    end;

    trigger OnAfterGetRecord()
    begin
        IanControlPageAppearance
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec.Status := Rec.Status::New;
    end;

    trigger OnOpenPage()
    begin
        IanControlPageAppearance
    end;

    var
        GrantEnabled: Boolean;
        OldGrantEnabled: Boolean;
        IsFieldEditable: Boolean;

    local procedure IanControlPageAppearance()
    begin
        if (Rec."Contract End Date" <> 0D) and (Rec.Status in [Rec.Status::New]) then
            GrantEnabled := true
        else
            GrantEnabled := false;

        if (Rec."Contract End Date" <> 0D) and (Rec.Status in [Rec.Status::Current]) then
            OldGrantEnabled := true
        else
            OldGrantEnabled := false;

        if Rec.Status in [Rec.Status::Current] then
            IsFieldEditable := false
        else
            IsFieldEditable := true;
    end;
}

