table 52203818 "Dimension Income Configuration"
{
    Caption = 'Dimension Income Configuration';
   LookupPageId ="Dimension Income Configuration";
   DrillDownPageId ="Dimension Income Configuration";
    
    fields
    {
        field(1; Grade; Code[10])
        {
            TableRelation = "Employee Payroll Scales".Scale;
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
                Employee.SetRange(Grade, Rec.Grade);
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
                Employee.SetRange(Grade, Rec.Grade);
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
        }
        field(8;"Dimension Code"; Code[20])
        {
            Caption = 'Dimension Code';
            TableRelation = Dimension WHERE(Blocked=const(false));
        }
        field(9;"Dimension Value"; Code[20])
        {
            Caption = 'Dimension Value';
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = field("Dimension Code"), Blocked = const(false));
        }
    }

    keys
    {
        key(Key1; "Dimension Code", "Dimension Value",Grade,"Employee Posting group","Transaction Code")
        {
        }
      
       

    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        Employee.Reset();
        Employee.SetRange(Grade, Rec.Grade);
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
