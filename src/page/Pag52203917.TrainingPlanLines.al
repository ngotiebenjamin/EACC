page 52203917 "Training Plan Lines"
{
    ApplicationArea = All;
    Caption = 'Training Plan Lines';
    PageType = ListPart;
    SourceTable = "Academic Training";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Group Training No"; Rec."Group Training No")
                {
                    Applicationarea = all;
                }
                field(Trainer; Rec.Trainer)
                {
                    Applicationarea = all;
                }
                field(Institution;Rec.Institution)
                {
                    Applicationarea = all;
                }
                field("Training Title";Rec."Training Title")
                {
                    ApplicationArea = All;
                }
                field("Nature of training"; Rec."Nature of training")
                {
                    Visible = false;
                    Applicationarea = all;
                }
                field("Training Type"; Rec."Training Type")
                {
                    Applicationarea = all;
                }
                field("Training Type Name"; Rec."Training Type Name")
                {
                    Applicationarea = all;
                }
                field("Training Category"; Rec."Training Category")
                {
                    Applicationarea = all;
                }
                field("Training Category Name"; Rec."Training Category Name")
                {
                    Applicationarea = all;
                }
                field("Training Source";Rec."Training Source")
                {
                    Applicationarea = all;
                }
                field("Training Need Category"; Rec."Training Need Category")
                {
                    Applicationarea = all;
                }
                field("Training Need Category Name"; Rec."Need Category Description")
                {
                    Applicationarea = all;
                }
                field("Training Need"; Rec."Training Need")
                {
                    Applicationarea = all;
                }
                field("Training Need Description"; Rec."Training Need Description")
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
                field(Venue; Rec.Venue)
                {
                    Applicationarea = all;
                }
                field("Training Calender"; Rec."Training Calender")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field(Department;Rec.Department)
                {
                    Applicationarea = all;
                }
                field("Approved Cost"; Rec."Approved Cost")
                {
                    Applicationarea = all;
                }

            }
        }
    }
}
