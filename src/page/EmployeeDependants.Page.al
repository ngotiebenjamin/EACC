page 52203527 "Employee Dependants"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Depandants";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Full Name"; Rec."Full Name")
                {
                    Applicationarea = all;
                    ShowMandatory = true;
                }
                field("ID/Birth Certificate No."; Rec."ID/Birth Certificate No.")
                {
                    Applicationarea = all;
                    ShowMandatory = true;
                }
                field("Is Student"; Rec."Is Student")
                {
                    Applicationarea = all;
                    ShowMandatory = true;
                }
                field(Relationship; Rec.Relationship)
                {
                    Applicationarea = all;
                    ShowMandatory = true;
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    Applicationarea = all;
                    ShowMandatory = true;
                }
                field(Age; Rec.Age)
                {
                    Applicationarea = all;
                    ShowMandatory = true;
                }
                field(Ward;Rec.Ward)
                {
                    ApplicationArea = Basic;
                }
                field(Gender; Rec.Gender)
                {
                    Applicationarea = all;
                    ShowMandatory = true;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                    ShowMandatory = true;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    Applicationarea = all;
                    ShowMandatory = true;
                    Visible = isSoap;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Dependants Work Permits")
            {
                Image = Workdays;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Dependants Work Permit";
                RunPageLink = "Dependant Name" = FIELD("Full Name"),
                              "Employee No" = FIELD("Employee No."),
                              "Dependant Line No" = FIELD("Line No.");
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if Rec."Date of Birth" <> 0D then begin
            Rec.Age := HRDates.DetermineAge(Rec."Date of Birth", Today);
            Rec.Modify;
        end;
    end;

    trigger OnAfterGetRecord()
    begin
        if Rec."Date of Birth" <> 0D then begin
            Rec.Age := HRDates.DetermineAge(Rec."Date of Birth", Today);
            Rec.Modify;
        end;
    end;

    trigger OnOpenPage()
    begin
        if Rec."Date of Birth" <> 0D then begin
            Rec.Age := HRDates.DetermineAge(Rec."Date of Birth", Today);
            Rec.Modify;
        end;
        isSoap := (GuiAllowed = false);
    end;

    var
        EmployeeDepandants: Record "Employee Depandants";
        HRDates: Codeunit "HR Dates";
        isSoap: Boolean;
}

