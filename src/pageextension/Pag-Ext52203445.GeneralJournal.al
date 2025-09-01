pageextension 52203445 GeneralJournal extends "General Journal"
{
    layout
    {
        // Add changes to page layout here
    }

    actions
    {
        // Add changes to page actions here
        addafter("Apply Entries")
        {
            action("Journal Voucher")
            {
                ApplicationArea = all;
                Image = PrintCheck;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                begin
                    Report.Run(Report::"New General Journal", true, true, Rec);
                end;
            }
        }
    }

    var
        myInt: Integer;
}