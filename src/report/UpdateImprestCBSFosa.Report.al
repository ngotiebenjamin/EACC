report 52203593 "Update Imprest CBS Fosa"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Update Imprest CBS Fosa.rdlc';

    dataset
    {
        dataitem("Imprest CBS"; "Imprest CBS")
        {

            trigger OnAfterGetRecord()
            begin
                ImprestCBS.Reset();
                ImprestCBS.SetRange(Status, ImprestCBS.Status::Failed);
                if ImprestCBS.FindSet then
                    repeat
                        ImprestCBS.Comments := '';
                        ImprestCBS.Status := ImprestCBS.Status::Pending;
                        ImprestCBS.Modify;
                    until ImprestCBS.Next = 0;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        ImprestCBS: Record "Imprest CBS";
}

