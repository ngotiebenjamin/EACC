table 52203557 "Income/Deduction Configuration"
{

    fields
    {
        field(1; Scale; Code[10])
        {
            
        }
        field(2; "Transaction Code"; Code[50])
        {
            
            TableRelation = "Payroll Transaction Code"."Transaction Code" WHERE("Transaction Type" = FILTER(Income | Deduction));

            trigger OnValidate()
            begin
                if PayrollTransactionCode.Get("Transaction Code") then
                    "Transaction Description" := PayrollTransactionCode."Transaction Name"
                else
                    "Transaction Description" := '';


                if "Transaction Code" = '' then
                    exit;

                Employee.Reset();
                Employee.SetRange(Grade, Rec.Scale);
                if Employee.FindSet then begin
                    repeat
                        PayrollEmployeeTransaction.Reset();
                        PayrollEmployeeTransaction.SetRange("Employee Code", Employee."No.");
                        PayrollEmployeeTransaction.SetRange("Transaction Code", Rec."Transaction Code");
                        if not PayrollEmployeeTransaction.FindFirst() then begin
                            PayrollEmployeeTransaction.Init;
                            PayrollEmployeeTransaction.Validate("Employee Code", Employee."No.");
                            PayrollEmployeeTransaction.Validate("Transaction Code", Rec."Transaction Code");
                            PayrollEmployeeTransaction.Insert;
                        end;
                    until Employee.Next = 0;
                end;
            end;
        }
        field(3; "Transaction Description"; Text[100])
        {
            
            Editable = false;
        }
        field(4; Amount; Decimal)
        {
            

            trigger OnValidate()
            begin
                if xRec.Amount = Rec.Amount then
                    exit;
                Employee.Reset();
                Employee.SetRange(Grade, Rec.Scale);
                if Employee.FindSet then begin
                    repeat
                        PayrollEmployeeTransaction.Reset();
                        PayrollEmployeeTransaction.SetRange("Employee Code", Employee."No.");
                        PayrollEmployeeTransaction.SetRange("Transaction Code", Rec."Transaction Code");
                        if PayrollEmployeeTransaction.FindFirst() then begin
                            PayrollEmployeeTransaction.Amount := Rec.Amount;
                            PayrollEmployeeTransaction.Modify(true);
                        end else begin
                            PayrollEmployeeTransaction.Init;
                            PayrollEmployeeTransaction.Validate("Employee Code", Employee."No.");
                            PayrollEmployeeTransaction.Validate("Transaction Code", Rec."Transaction Code");
                            PayrollEmployeeTransaction.Validate(Amount, Rec.Amount);
                            PayrollEmployeeTransaction.Insert;
                        end;
                    until Employee.Next = 0;
                end;
            end;
        }
        field(5; Type; Option)
        {
            
            OptionCaption = 'Income,Deduction';
            OptionMembers = Income,Deduction;
        }
        field(6; Step; Code[20])
        {
            
        }
        field(7; "Employee Posting group"; Code[20])
        {
            Caption ='Employee Category';
            TableRelation = "Employee Posting Group";
            Editable = false;
        }
    }

    keys
    {
        key(Key1; Scale, "Transaction Code", Step, "Employee Posting group")
        {
        }

    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        Employee.Reset();
        Employee.SetRange(Grade, Rec.Scale);
        if Employee.FindSet then begin
            repeat
                PayrollEmployeeTransaction.Reset();
                PayrollEmployeeTransaction.SetRange("Employee Code", Employee."No.");
                PayrollEmployeeTransaction.SetRange("Transaction Code", Rec."Transaction Code");
                if PayrollEmployeeTransaction.FindFirst() then begin
                    PayrollEmployeeTransaction.Delete;
                end
            until Employee.Next = 0;
        end;
    end;

    var
        PayrollTransactionCode: Record "Payroll Transaction Code";
        Employee: Record Employee;
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
}

