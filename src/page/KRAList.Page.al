page 52203667 "KRA List"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "KRA List";
    Caption = 'Key Result Areas';
    PopulateAllFields = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                 field("Entry No"; Rec."Entry No")
                {
                    Applicationarea = all;
                    Visible = false;
                }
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
                    Visible = false;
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

    actions
    {
        area(Processing)
        {
            action("Departmental KRAs")
            {
                ApplicationArea = All;
                Caption = 'Departmental KRAs';
                Image = OneNote;                
                trigger OnAction()
                var
                KRAList: Page "Departmental KRAs";
                KRARec: Record "KRA List";
                begin
                    KRARec.FilterGroup(2);
                    KRARec.SetRange("Appraisal Calendar", Rec."Appraisal Calendar");
                    KRARec.SetRange("Global Dimension 1 Code", Rec."Global Dimension 1 Code");
                    KRARec.Setfilter(Department,'<>%1','');
                    KRARec.FilterGroup(0);
                    KRAList.SetTableView(KRARec);
                   // KRAList.SetSelectionFilter(KRARec);
                    KRAList.Editable := true;
                    KRAList.Run;
                end;
            }
        }
    }
    trigger OnOpenPage()
    begin
        Rec.filtergroup(2);
        Rec.SetRange(Department,'');
        Rec.FilterGroup(0);
    end;
}

