page 52203980 "Req Requirement Specifications"
{
    ApplicationArea = All;
    Caption = 'Req Requirement Specifications';
    PageType = List;
    SourceTable = "Requisition Req Specification";
    
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No"; Rec."Line No")
                {
                    Editable = false;
                }
                field("Job Id"; Rec."Job Id")
                {
                    Editable = false;
                }
                field("Requirement Line No"; Rec."Requirement Line No")
                {
                    Editable = false;
                }
                field("Requirement Specifiaction"; Rec."Requirement Specifiaction")
                {
                    //Visible = false;
                    Applicationarea = all;
                }
                field(Nature;Rec.Nature)
                {
                     Applicationarea = all;
                }
                field("Level/Examiner"; Rec."Level/Examiner")
                {
                    Applicationarea = all;
                }
                field("Education Level"; Rec."Education Level")
                {
                    Applicationarea = all;
                    Visible =false;
                    
                }
                field("Qualification Sector";Rec."Qualification Sector")
                {
                    Applicationarea = all;
                    Visible = (Rec.Nature = Rec.Nature::Academic);
                    Enabled = (Rec.Nature = Rec.Nature::Academic);
                }
                field("Level/Examiner Description"; Rec."Level/Examiner Description")
                {
                    
                    Caption = 'Qualification';
                    Applicationarea = all;
                    Visible =false;
                    // Visible = (Rec.Nature = Rec.Nature::Academic);
                    // Enabled = (Rec.Nature = Rec.Nature::Academic);
                }
                field(Mandatory;Rec.Mandatory)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }
}

