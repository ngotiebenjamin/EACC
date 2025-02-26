table 52203633 "Medical Ledger Entries"
{
    // =====================================================================
    // TechnoBrain Pvt Ltd.
    // =====================================================================
    // Component   Version  Date       User
    // =====================================================================
    // LM            1.0      04/08/2016 VKP
    //                      - Initial Version
    // =====================================================================

    DrillDownPageID = "HR Medical Ledger Entries";
    LookupPageID = "HR Medical Ledger Entries";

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
        field(25; Description; Text[50])
        {
        }
        field(30; "Employee No."; Code[20])
        {
            TableRelation = Employee;
        }
        field(40; "Cover Type"; Code[20])
        {
            TableRelation = "Leave Types".Code;
        }
        field(50; "Posting Date"; Date)
        {
        }
        field(60; "Employee Name"; Text[250])
        {
        }
        field(70; Amount; Decimal)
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
        field(123; "Medical Year Code"; Code[30])
        {
            TableRelation = "Leave Calendar";
        }
        field(124; "Medical Entry Type"; Option)
        {
            Caption = 'Leave Entry Type';
            Editable = true;
            OptionCaption = 'Positive Adjustment,Negative Entry,Reimbursement,Opening Balance,Accrued';
            OptionMembers = Positive,Negative,Reimbursement,OpeinigBalance,Accrued;
        }
        field(125; "Receipt Approval Date"; Date)
        {
            Caption = 'Leave Approval Date';
            Editable = false;
        }
        field(126; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(128; "Global Dimension 1 Code"; Code[20])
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
        field(129; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));

            trigger OnValidate()
            begin
                /*ValidateShortcutDimCode(2,"Shortcut Dimension 2 Code");
                MODIFY;*/

            end;
        }
        field(137; "Medical Application No."; Code[20])
        {
            Caption = 'Leave Application No.';
            TableRelation = "leave Application"."Application No";

            trigger OnValidate()
            begin
                // IF "Leave Application No." = '' THEN BEGIN
                //  CreateDim(DATABASE::Insurance,"Leave Application No.");
                //  EXIT;
                // END;
                // Insurance.Reset();
                // Insurance.SETRANGE(Insurance."Application Code","Leave Application No.");
                // IF Insurance.FIND('-')THEN BEGIN
                // //Insurance.GET("Leave Application No.");
                // //Insurance.TESTFIELD(Blocked,FALSE);
                // Description := Insurance."Applicant Comments";
                // "Leave Approval Date":=Insurance."Start Date";
                // "No. of Days":=Insurance."Approved days";
                // "Leave Type":=Insurance."Leave Type";
                // END;
                // CreateDim(DATABASE::Insurance,"Leave Application No.");
            end;
        }
        field(138; "Journal Batch Name"; Code[50])
        {
        }
        field(140; Closed; Boolean)
        {
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
        }
        key(Key2; "Employee No.", "Cover Type")
        {
        }
    }

    fieldgroups
    {
    }
}

