page 52203544 "Employee Induction Overall Pe"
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
                Editable = PageEditable;
                field("Induction No"; Rec."Induction No")
                {
                    Applicationarea = all;
                }
                field(Section; Rec.Section)
                {
                    Applicationarea = all;
                }
                field(Attended; Rec.Attended)
                {
                    Applicationarea = all;
                }
                field("Reason for Failure"; Rec."Reason for Failure")
                {
                    Applicationarea = all;
                }
                field("Expected Start Time"; Rec."Expected Start Time")
                {
                    Applicationarea = all;
                }
                field("Expected End Time"; Rec."Expected End Time")
                {
                    Applicationarea = all;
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
                    Applicationarea = all;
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
                RunObject = Page "Periodic Induction Subform";
                RunPageLink = "Induction No" = FIELD("Induction No"),
                              "Overall Line No" = FIELD("Line No");
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if IanSoftFactory.IanIsWebServiceUser(UserId) then
            PageEditable := true
        else
            PageEditable := false;
    end;

    trigger OnAfterGetRecord()
    begin

        if IanSoftFactory.IanIsWebServiceUser(UserId) then
            PageEditable := true
        else
            PageEditable := false;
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

