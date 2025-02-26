page 52203707 "Medical Adjustment Matrix"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Medical Adjustment Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                Caption = 'Group';
                field("Employee No."; Rec."Employee No.")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field(Amount; Rec.Amount)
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
            action("Load From Excel")
            {
                Image = ImportExcel;
                ApplicationArea = all;
                ///RunObject = XMLport "Import Medical Expense";
            }
        }
    }

    trigger OnDeleteRecord(): Boolean
    var
        i: Integer;
    begin
    end;
}

