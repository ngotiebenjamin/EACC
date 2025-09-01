page 52204021 "Activities"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    SourceTable = Activities;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Activity;Rec.Activity)
                {
                    
                }
                
            }
        }
        area(Factboxes)
        {
            
        }
    }
    
    actions
    {
        area(Processing)
        {
            action(DirectorateDepartment)
            {
                Caption = 'Directorate & Department';
                Image = Add;
                ApplicationArea = all;
                RunObject = Page "Directorate Dept Act";
                RunPageLink = "Strategic Objective" = FIELD("Strategic Objective"),
                              "Objective Line No." = FIELD("Objective Line No."), "Strategy Line No." = field("Strategy Line No."), 
                              "Key Activity Line No." = field("Key Activity Line No."),"Activity Line No." = field("Line No.");
            }
        }
    }
}