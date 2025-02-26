page 52203481 "CoC Delegation Dialog"
{
    PageType = StandardDialog;

    layout
    {
        area(content)
        {
            field("Employee No";EmployeeNo)
            {
                TableRelation = Employee."No.";
            }
        }
    }

    actions
    {
    }

    var
        EmployeeNo: Code[20];

    procedure IanGetEmployeeNo(): Code[20]
    begin
        exit(EmployeeNo);
    end;
}

