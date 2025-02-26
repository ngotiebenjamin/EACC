page 52203557 "Employee Relatives Change"
{
    Caption = 'Employee Relatives';
    DataCaptionFields = "Employee No.";
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Employee Relative Change";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Relative Code"; Rec."Relative Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies a relative code for the employee.';
                }
                field("First Name"; Rec."First Name")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the first name of the employee''s relative.';
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the middle name of the employee''s relative.';
                    Visible = false;
                }
                field("Last Name"; Rec."Last Name")
                {
                    Applicationarea = all;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the relative''s telephone number.';
                }
                field("Relative's Employee No."; Rec."Relative's Employee No.")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the relative''s employee number, if the relative also works at the company.';
                    Visible = false;
                }
                field("Birth Date"; Rec."Birth Date")
                {
                    Applicationarea = all;
                }
                field(Age; Rec.Age)
                {
                    Applicationarea = all;
                }
                field("ID/Birth Certificate No."; Rec."ID/Birth Certificate No.")
                {
                    Applicationarea = all;
                }
                field(Gender; Rec.Gender)
                {
                    Applicationarea = all;
                }
                field("Action"; Rec.Action)
                {
                    Applicationarea = all;
                }
                field("Change No"; Rec."Change No")
                {
                    Applicationarea = all;
                    Visible = isSoap;
                }
                field("Line No."; Rec."Line No.")
                {
                    Applicationarea = all;
                    Visible = isSoap;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Rec.Action := Rec.Action::"New Addition";
    end;

    var
        isSoap: Boolean;

    trigger OnOpenPage()
    begin
        isSoap := (GuiAllowed = false);
    end;
}

