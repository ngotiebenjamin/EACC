page 52203546 "Employee Induction Subform"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Employee Induction Lines";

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
                field("Induction Item"; Rec."Induction Item")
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
                field("Expected Start Time"; Rec."Expected Start Time")
                {
                    Applicationarea = all;
                }
                field("Expected End Time"; Rec."Expected End Time")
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
                field("Line No"; Rec."Line No")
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
                field(Section; Rec.Section)
                {
                    Applicationarea = all;
                }
                field("Overall Line No"; Rec."Overall Line No")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        //  EmployeeInductionHeader.Reset();
        //  EmployeeInductionHeader.SETRANGE(No,Rec."Induction No");
        //  IF NOT EmployeeInductionHeader.FindFirst() then
        //   EXIT;
        //
        //  SETRANGE(Section,EmployeeInductionHeader."Action Section");
    end;

    var
        EmployeeInductionHeader: Record "Employee Induction Header";
}

