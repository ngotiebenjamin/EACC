table 52203609 "Leave Ledger Entries"
{


    DrillDownPageID = "HR Leave Ledger Entries";
    LookupPageID = "HR Leave Ledger Entries";

    fields
    {
        field(5; "Start Date"; Date)
        {
        }
        field(6; "End Date"; Date)
        {
        }
        field(10; "Entry No."; Integer)
        {
        }
        field(20; "Application No."; Code[20])
        {
        }
        field(25; Description; Text[100])
        {
        }
        field(30; "Employee No."; Code[20])
        {
            TableRelation = Employee;
            trigger OnValidate()
            var
            Emp: Record Employee;
            begin
                if Emp.Get(Rec."Employee No.") then begin
                    Rec."Employee Name" := Emp.FullName();
                    Rec."Department Code" := Emp."Global Dimension 2 Code";
                    Rec."Global Dimension 1 Code" := Emp."Global Dimension 1 Code";
                    Rec."Global Dimension 2 Code" := Emp."Global Dimension 2 Code";
                end;
            end;
        }
        field(40; "Leave Type"; Code[20])
        {
            TableRelation = "Leave Types".Code;
        }
        field(50; "Posting Date"; Date)
        {
        }
        field(60; "Employee Name"; Text[250])
        {
        }
        field(70; Quantity; Decimal)
        {
        }
        field(80; "Department Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(122; "Entered By"; Code[70])
        {
        }
        field(123; "Leave Year Code"; Code[30])
        {
            TableRelation = "Leave Calendar";
        }
        field(124; "Leave Entry Type"; Enum "Leave Entry Type")
        {
            Caption = 'Leave Entry Type';
            Editable = true;;
           trigger OnValidate()
           begin
            case Rec."Leave Entry Type" of
                "Leave Entry Type"::Negative:
                    begin
                        if Rec.Quantity > 0 then
                            Rec.Quantity := Rec.Quantity * -1;
                    end;
               
            end;
           end;
        }
        field(125; "Leave Approval Date"; Date)
        {
            Caption = 'Leave Approval Date';
            Editable = false;
        }
        field(126; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(128; "Global Dimension 1 Code"; Code[70])
        {
            CaptionClass = '1,2,1';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));

            trigger OnValidate()
            begin
                /*ValidateShortcutDimCode(1,"Shortcut Dimension 1 Code");
                MODIFY;
                */

            end;
        }
        field(129; "Global Dimension 2 Code"; Code[70])
        {
            CalcFormula = Lookup(Employee."Department Name" WHERE("No." = FIELD("Employee No.")));
            CaptionClass = '1,2,2';
            FieldClass = FlowField;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));

            trigger OnValidate()
            begin
                /*ValidateShortcutDimCode(2,"Shortcut Dimension 2 Code");
                MODIFY;*/

            end;
        }
        field(137; "Leave Application No."; Code[20])
        {
            Caption = 'Leave Application No.';
            TableRelation = "leave Application"."Application No";
        }
        field(138; "Journal Batch Name"; Code[50])
        {
        }
        field(140; Closed; Boolean)
        {
        }
        field(141; "Supervisor One"; Code[20])
        {
            CalcFormula = Lookup(Employee."Manager No." WHERE("No." = FIELD("Employee No.")));
            FieldClass = FlowField;
            TableRelation = Employee."No.";
        }
        field(142; "Leave Action"; Enum "Leave Action")
        {
            Caption = 'Leave Action';
            trigger OnValidate()
            var
            HRLeaveJnlManagement: Codeunit "HR Leave Jnl Management";
            begin
                Rec.Validate("Leave Entry Type",HRLeaveJnlManagement.GetLeaveEntryType(Rec."Leave Action"));
            end;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
        }
        key(Key2; "Employee No.", "Leave Type")
        {
        }
    }

     procedure GetLastEntryNo(): Integer;
    var
        FindRecordManagement: Codeunit "Find Record Management";
    begin
        exit(FindRecordManagement.GetLastEntryIntFieldValue(Rec, FieldNo("Entry No.")))
    end;
    trigger OnDelete()
    begin
        error('You cannot delete this document');
    end;
}

