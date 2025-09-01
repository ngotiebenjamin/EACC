page 52203937 "Departmental KRAs"
{
    ApplicationArea = All;
    Caption = 'Departmental Key Result Areas';
    PageType = List;
    SourceTable = "KRA List";
    PopulateAllFields = true;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                  field("Appraisal Calendar";Rec."Appraisal Calendar")
                {
                    Applicationarea = all;
                    Editable = false;
                }
               
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field(Department; Rec.Department)
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("KRA Description"; Rec."KRA Description")
                {
                    Applicationarea = all;
                }
                field(Weight;Rec.Weight)
                {
                    Applicationarea = all;
                    ToolTip = 'Weight of the Key Result Area';
                }
            }
        }
    }
}
