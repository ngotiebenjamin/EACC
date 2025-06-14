page 52204007 Departments
{
    ApplicationArea = All;
    Caption = 'Departments';
    PageType = List;
    SourceTable = "Dimension Value";
    Editable = false;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                 field("Dimension Code"; Rec."Dimension Code")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field("Code"; Rec.Code)
                {
                    ApplicationArea = Dimensions;
                    
                    ToolTip = 'Specifies the code for the dimension value.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = Dimensions;
                    
                    ToolTip = 'Specifies a descriptive name for the dimension value.';
                }
                field("Global Dimension No."; Rec."Global Dimension No.")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = Dimensions;
                    ToolTip = 'Specifies that the related record is blocked from being posted in transactions, for example a customer that is declared insolvent or an item that is placed in quarantine.';
                }
               
            }
        }
    }
     actions
    {
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
              action("Key Result Areas")
                {
                    Promoted = true;
                    PromotedCategory = Process;
                    ApplicationArea = All;
                    Caption = 'Key Result Areas';
                    Image = CheckList;
                    RunObject = page "Departmental KRAs";
                   RunPageLink = "Appraisal Calendar" = field("Appraisal Calendar"),"Global Dimension 1 Code"=field("Dimension 1 Link Code"),Department = field("Code");
                    // trigger OnAction()
                    // var
                    //     KRAList: Page "KRA List";
                    //     KRARec: Record "KRA List";
                    // begin
                    //     KRARec.FilterGroup(2);
                    //     KRARec.SetRange("Appraisal Calendar", Rec."Appraisal Calendar");
                    //     KRARec.SetRange("Global Dimension 1 Code", Rec."Dimension 1 Link Code");
                    //     KRARec.SetRange(Department, Rec.Code);
                    //     KRARec.FilterGroup(0);
                    //     KRAList.SetTableView(KRARec);
                    //     KRAList.Run();
                    // end;

                }
            }
        }
    }
}
