page 52203629 "Induction Calender Periods"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Induction Calender Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Start Date"; Rec."Start Date")
                {
                    Applicationarea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Initialize)
            {
                Image = Start;
                ApplicationArea = all;

                trigger OnAction()
                begin
                    //TESTFIELD(Status,Status::New);
                    if not Confirm('Are you sure you want to initialize for ' + Format(Rec."Start Date") + ' to ' + Format(rec."End Date") + ' ?') then
                        exit;

                    HrAppraisalManagement.IanInitializeInduction(Rec);
                    Rec.Status := Rec.Status::Initialized;
                    if Rec.Modify then
                        Message('successfully initialized');
                end;
            }
        }
    }

    var
        HrAppraisalManagement: Codeunit "Hr Induction Management";
}

