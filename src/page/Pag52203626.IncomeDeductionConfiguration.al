page 52203626 "Income/Deduction Configuration"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Income/Deduction Configuration";
    DataCaptionFields = Scale,Step,"Employee Posting group","Transaction Code";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee Posting group";Rec."Employee Posting group")
                {
                    Applicationarea = all;
                }
                field("Transaction Code"; Rec."Transaction Code")
                {
                    Applicationarea = all;
                }
                field("Transaction Description"; Rec."Transaction Description")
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
    }
}

