page 52203522 "Employee Beneficiaries"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Beneficiaries";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Full Names"; Rec."Full Names")
                {
                    ApplicationArea = all;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = all;
                }
                field(Relationship; Rec.Relationship)
                {
                    ApplicationArea = all;
                }
                field("ID/Birth Certificate No."; Rec."ID/Birth Certificate No.")
                {
                    ApplicationArea = all;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = all;
                }
                field("Email Address"; Rec."Email Address")
                {
                    ApplicationArea = all;
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = all;
                }
                field(Age; Rec.Age)
                {
                    ApplicationArea = all;
                }
                field(Gender; Rec.Gender)
                {
                    ApplicationArea = all;
                }
                field(Comments; Rec.Comments)
                {
                    ApplicationArea = all;
                }
                field(Percentage; Rec.Percentage)
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        EmployeeBeneficiaries.Reset();
        EmployeeBeneficiaries.SetRange("Employee No.", Rec."Employee No.");
        if EmployeeBeneficiaries.FindSet then begin
            EmployeeBeneficiaries.CalcSums(Percentage);
            if EmployeeBeneficiaries.Percentage > 100 then
                Error('Percentage cannot be higher than 100%');
        end;


        EmployeeBeneficiaries.Reset();
        EmployeeBeneficiaries.SetRange("Employee No.", Rec."Employee No.");
        if EmployeeBeneficiaries.FindSet then begin
            EmployeeBeneficiaries.CalcSums(Percentage);
            if EmployeeBeneficiaries.Percentage < 100 then
                Error('Percentage does not add up to 100%');
        end;

        EmployeeBeneficiaries.Reset();
        EmployeeBeneficiaries.SetRange("Employee No.", Rec."Employee No.");
        EmployeeBeneficiaries.SetRange(Type, EmployeeBeneficiaries.Type::Adult);
        if EmployeeBeneficiaries.FindSet then begin
            repeat
                EmployeeBeneficiaries.TestField("ID/Birth Certificate No.");
            until EmployeeBeneficiaries.Next = 0;
        end;


        EmployeeBeneficiaries.Reset();
        EmployeeBeneficiaries.SetRange("Employee No.", Rec."Employee No.");
        EmployeeBeneficiaries.SetRange(Type, EmployeeBeneficiaries.Type::Minor);
        if EmployeeBeneficiaries.FindSet then begin
            repeat
                EmployeeBeneficiaries.TestField(Comments);
            until EmployeeBeneficiaries.Next = 0;
        end;

        EmployeeBeneficiaries.Reset();
        EmployeeBeneficiaries.SetRange("Employee No.", Rec."Employee No.");
        if EmployeeBeneficiaries.FindSet then begin
            repeat
                EmployeeBeneficiaries.TestField(Percentage);
            until EmployeeBeneficiaries.Next = 0;
        end;
    end;

    var
        EmployeeBeneficiaries: Record "Employee Beneficiaries";
}

