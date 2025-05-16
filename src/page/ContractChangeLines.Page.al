page 52203489 "Contract Change Lines"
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
                    Editable = false;
                }
                field("Notice Period"; Rec."Notice Period")
                {
                    Editable = true;
                }
                field("Employee Title"; Rec."Employee Title")
                {
                    Applicationarea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                   Editable = false;
                }
                field("Supervisor One"; Rec."Supervisor One")
                {
                    Editable = false;
                }
                field("Manager Name"; Rec."Manager Name")
                {
                    Editable = false;
                }
                field(Department; rec.Department)
                {
                    Editable = false;
                }
                field(Pointer; rec.Pointer)
                {
                    Editable = true;
                }
                field(Grade; rec.Grade)
                {
                    Editable = true;
                }
                field(Salary; rec.Salary)
                {
                    Editable = false;
                }
                field("New Salary"; Rec."New Salary")
                {
                    Applicationarea = all;
                }
                field(Status; rec.Status)
                {
                    Editable = false;
                }
                field("Change No"; Rec."Change No")
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Job Code"; Rec."Job Code")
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
            group("History Conditions")
            {
                //Enabled = OldGrantEnabled;
               // Enabled =false;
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
                //Enabled = GrantEnabled;
                action("New Grant Details")
                {
                    Image = Hierarchy;
                    ApplicationArea = all;
                    RunObject = Page "New Employee Donors";
                    RunPageLink = "Employee No" = FIELD("Employee No"),
                                  "Contract Line No" = FIELD("Line No"),
                                  //"Contract Code" = FIELD("Contract Code"),
                                  "Change No" =field("Change No");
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
    end;
}

