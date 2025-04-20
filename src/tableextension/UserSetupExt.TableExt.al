tableextension 52203435 "User Setup Ext" extends "User Setup"
{
    fields
    {
        field(70000; "Employee No."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            var
                Employee: Record Employee;
                UserSetUp: Record "User Setup";
            begin
                UserSetUp.Reset();
                UserSetUp.SetRange("Employee No.",Rec."Employee No.");
                UserSetUp.SetFilter("User ID", '<>%1', Rec."User ID");
                if UserSetUp.FindFirst then
                    Error('User ID %1 already assigned to Employee No. %2', UserSetUp."User ID", Rec."Employee No.");
                if Employee.Get("Employee No.") then begin
                    Employee."User ID" := "User ID";
                    Employee.Modify;
                    "E-Mail" := Employee."Company E-Mail";
                    "Global Dimension 1 Code" := Employee."Global Dimension 1 Code";
                    "Global Dimension 2 Code" := Employee."Global Dimension 2 Code";
                end;
            end;
        }
        field(70001; "Is HR Admin"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70002; "Global Dimension 1 Code"; Code[50])
        {
            CaptionClass = '1,1,1';
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(70003; "Global Dimension 2 Code"; Code[50])
        {
            CaptionClass = '1,1,2';
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(70004; "Head of Department"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2),
                                                          Blocked = CONST(false));
        }
        field(70005; "Supervisor Id"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "User Setup";

            trigger OnValidate()
            begin

                /*IF "Supervisor Id"="User ID" THEN
                  ERROR('You cannot be your own supervisor');*/

            end;
        }
        field(70006; "User Signature"; Blob)
        {  
            DataClassification = CustomerContent;
            Caption = 'Signature';
            Subtype = Bitmap;
        }
        field(70007; "Does Payment Voucher"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70008; "Global Dimension 3 Code"; Code[20])
        {
            CaptionClass = '1,1,3';
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1),
                                                          Blocked = CONST(false));
        }
        field(70009; "Apply Leave Later Dater"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70010; "Finance Admin"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70011; "Multiple LogIns Allowed?"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70012; "Number Of Sessions"; Integer)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Number Of Sessions" > 1 then
                    Rec.TestField("Multiple LogIns Allowed?", true);
            end;
        }
        field(70013; "Allow LogIn From"; Time)
        {
            DataClassification = CustomerContent;
        }
        field(70014; "Allow LogIn To"; Time)
        {
            DataClassification = CustomerContent;
        }
        field(70015; "Allow Time Restriction"; Boolean)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Allow Time Restriction" = true then begin
                    TestField("Allow LogIn From");
                    TestField("Allow LogIn To");
                end;
            end;
        }
        field(70016; "Petty Cash Manager"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70017; "Petty Cash Book"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(70018; "Is System Admin"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70019; "Contract Management"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70020; "Perfomance Management"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70021; "Is Payroll Admin"; Boolean)
        {
            Editable = TRUE;
        }
        field(70022; "View Power PI"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70023; "Head of Division"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1),
                                                          Blocked = CONST(false));
        }
        field(70024; "Notify on Contract Renewal"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70025; "Head of Section"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(70026; "Executive Director"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70027; "Retirement Notification"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70028; "Clearance Notification"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70029; "Job Req Notification"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70030; "Employment notification"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70031; "Payroll Notification"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(70032; "Work Permit Expiry"; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }
}

