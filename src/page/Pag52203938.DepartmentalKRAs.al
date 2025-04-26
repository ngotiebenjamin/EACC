page 52203938 "Departmental KRAs"
{
    ApplicationArea = All;
    Caption = 'Departmental KRAs';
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
                }
               
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                }
                field(Department; Rec.Department)
                {
                    Applicationarea = all;
                }
                field("KRA Description"; Rec."KRA Description")
                {
                    Applicationarea = all;
                }
            }
        }
    }
}
