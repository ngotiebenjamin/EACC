page 52203925 "Employee Depandants"
{
    ApplicationArea = All;
    Caption = 'Employee Dependants';
    PageType = List;
    SourceTable = "Employee Depandants";
    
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
                field("Principal Medical Card";Rec."Principal Medical Card")
                {
                    ApplicationArea = All;
                }
                field("Dependant Medical Card";Rec."Dependant Medical Card")
                {
                    ApplicationArea = All;
                }
                  field("Full Name"; Rec."Full Name")
                {
                    ToolTip = 'Specifies the value of the Full Name field.', Comment = '%';
                    ApplicationArea = All;    
                }
                field("Employment Date"; Rec."Employment Date")
                {
                    ToolTip = 'Specifies the value of the Employment Date field.', Comment = '%';
                    ApplicationArea = All;

                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ToolTip = 'Specifies the value of the Date of Birth field.', Comment = '%';
                    ApplicationArea = All;

                }
                field(Gender; Rec.Gender)
                {
                    ToolTip = 'Specifies the value of the Gender field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Date Joined";Rec."Date Joined")
                {
                    ApplicationArea = All;
                }
                field("ID/Birth Certificate No."; Rec."ID/Birth Certificate No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ID/Birth Certificate No. field.', Comment = '%';
                }
                field(Relationship; Rec.Relationship)
                {  
                   ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Relationship field.', Comment = '%';
                }
                field("Scheme Code";Rec."Scheme Code")
                {
                    ApplicationArea = All;
                }
                field("Scheme Name";Rec."Scheme Name")
                {
                    ApplicationArea = All;
                }
                field("Scheme Category";Rec."Scheme Category")
                {
                    ApplicationArea = All;
                }
                field("Scheme Start Date";Rec."Scheme Start Date")
                {
                    ApplicationArea = All;
                }
                field("Scheme End Date";Rec."Scheme End Date")
                {
                    ApplicationArea = All;
                }
                field(Staff; Rec.Staff)
                {   
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Staff field.', Comment = '%';
                }
                field(Status; Rec.Status)
                {
                    
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }
                field("Is Student"; Rec."Is Student")
                {
                   
                   ApplicationArea = All;
                   ToolTip = 'Specifies the value of the Is Student field.', Comment = '%';
                }
                field(Ward; Rec.Ward)
                {
                   ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Ward field.', Comment = '%';
                }
            }
        }
    }
}
