page 52203922 "InsuranceList"
{
    ApplicationArea = All;
    Caption = 'Insurance List';
    PageType = List;
    SourceTable = "Insurance Header";
    CardPageId = InsuranceCard;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {

                field("Employee No."; Rec."Employee No.")
                {
                    ToolTip = 'Specifies the value of the Employee No. field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ToolTip = 'Specifies the value of the Employee Name field.', Comment = '%';
                    ApplicationArea = All;
                }
             
                field("Payroll Grade"; Rec."Payroll Grade")
                {
                    ToolTip = 'Specifies the value of the Payroll Grade field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Job Title"; Rec."Job Title")
                {
                    ToolTip = 'Specifies the value of the Job Title field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Policy Type"; Rec."Policy Type")
                {
                    ToolTip = 'Specifies the value of the Policy Type field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Policy Class";Rec."Policy Class")
                {
                    ToolTip = 'Specifies the value of the Policy Class field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Policy Status"; Rec."Policy Status")
                {
                    ToolTip = 'Specifies the value of the Policy Status field.', Comment = '%';
                    ApplicationArea = All;
                }
            }
        }
    }
}
