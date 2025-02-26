page 52203611 "HR Medical Jnl. Template List"
{
    Caption = 'Medical Jnl. Template List';
    Editable = true;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    PromotedActionCategories = 'New,Process,Report,Template';
    SourceTable = "Medical Journal Template";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Name; Rec.Name)
                {
                    Applicationarea = all;
                }
                field(Description; Rec.Description)
                {
                    Applicationarea = all;
                }
                field("Form ID"; Rec."Form ID")
                {
                    Applicationarea = all;
                }
                field("Form Name"; Rec."Form Name")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
        }
    }
}

