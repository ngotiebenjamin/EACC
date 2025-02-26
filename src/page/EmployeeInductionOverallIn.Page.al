page 52203543 "Employee Induction Overall In"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Employee Induction Overall";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Induction No"; Rec."Induction No")
                {
                    Applicationarea = all;
                }
                field(Section; rec.Section)
                {
                    Applicationarea = all;
                }
                field(Attended; rec.Attended)
                {
                    Applicationarea = all;
                }
                field("Reason for Failure"; Rec."Reason for Failure")
                {
                    Applicationarea = all;
                }
                field("Expected Start Time"; Rec."Expected Start Time")
                {
                    Visible = false;
                }
                field("Expected End Time"; Rec."Expected End Time")
                {
                    Visible = false;
                }
                field("Expected Start Date"; Rec."Expected Start Date")
                {
                    Applicationarea = all;
                }
                field("Expected End Date"; Rec."Expected End Date")
                {
                    Applicationarea = all;
                }
                field("Employee comments"; Rec."Employee comments")
                {
                    Visible = false;
                }
                field("Inductor Comments"; Rec."Inductor Comments")
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Induction Items")
            {
                Image = Add;
                ApplicationArea = all;
                RunObject = Page "Employee Induction Subform";
                RunPageLink = "Induction No" = FIELD("Induction No"),
                              "Overall Line No" = FIELD("Line No");
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        // EmployeeInductionHeader.Reset();
        //  EmployeeInductionHeader.SETRANGE(No,Rec."Induction No");
        //  IF NOT EmployeeInductionHeader.FindFirst() then
        //   EXIT;
        //
        //  SETRANGE(Section,EmployeeInductionHeader."Action Section");
    end;

    trigger OnOpenPage()
    begin
        if IanSoftFactory.IanIsWebServiceUser(UserId) then
            PageEditable := true
        else
            PageEditable := false;
    end;

    var
        EmployeeInductionHeader: Record "Employee Induction Header";
        PageEditable: Boolean;
        IanSoftFactory: Codeunit IanSoftFactory;
}

