page 52203604 "HR Leave Jnl. Template List"
{
    Caption = 'Leave Jnl. Template List';
    Editable = true;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    PromotedActionCategories = 'New,Process,Report,Template';
    SourceTable = "Leave Journal Template";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Name; Rec.Name)
                {
                    ApplicationArea = all;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = all;
                }
                field("Form ID"; Rec."Form ID")
                {
                    ApplicationArea = all;
                }
                field("Form Name"; Rec."Form Name")
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {

    }
}

