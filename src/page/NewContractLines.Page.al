page 52203729 "New Contract Lines"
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
                    Applicationarea = all;
                }
                field("Contract Description"; Rec."Contract Description")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Contract Start Date"; Rec."Contract Start Date")
                {
                    Applicationarea = all;
                }
                field("Contract Period"; Rec."Contract Period")
                {
                    Editable = true;
                    ApplicationArea = all;
                }
                field("Contract End Date"; Rec."Contract End Date")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Probation Period"; Rec."Probation Period")
                {
                    Applicationarea = all;
                }
                field("Notice Period"; Rec."Notice Period")
                {
                    Editable = true;
                    ApplicationArea = all;
                }
                field("Probation Notice Period"; Rec."Probation Notice Period")
                {
                    Applicationarea = all;
                }
                field("Employee Title"; Rec."Employee Title")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Supervisor One"; Rec."Supervisor One")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Manager Name"; Rec."Manager Name")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field(Department; Rec.Department)
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field(Grade; Rec.Grade)
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field(Pointer; Rec.Pointer)
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field(Salary; Rec.Salary)
                {
                    Editable = false;
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Conditions)
            {
                action("Contract Grants")
                {
                    Visible =false;
                    Enabled = GrantEnabled;
                    Image = Bank;
                    ApplicationArea = all;
                    RunObject = Page "New Employee Donors";
                    RunPageLink = "Employee No" = FIELD("Employee No"),
                                  "Contract Line No" = FIELD("Line No"),
                                  "Contract Code" = FIELD("Contract Code"),
                                  "Change No" = FIELD("Change No");
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IanControlAppearance;
    end;

    trigger OnAfterGetRecord()
    begin
        IanControlAppearance;
    end;

    trigger OnOpenPage()
    begin
        IanControlAppearance;
    end;

    var
        GrantEnabled: Boolean;

    local procedure IanControlAppearance()
    begin
        if Rec."Contract End Date" <> 0D then
            GrantEnabled := true
        else
            GrantEnabled := false;
    end;
}

