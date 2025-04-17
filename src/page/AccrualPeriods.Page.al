page 52203426 "Accrual Periods"
{
    AdditionalSearchTerms = 'fiscal year,fiscal period';
    ApplicationArea = all;
    Caption = 'Accrual Periods';
    PageType = listPart;
    RefreshOnActivate = true;
    SourceTable = "Accrual Period";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Starting Date"; Rec."Starting Date")
                {
                    ApplicationArea = all;
                    Caption = 'Date';
                    ToolTip = 'Specifies the date that the accounting period will begin.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the name of the accounting period.';
                }
            }
        }
    }

}