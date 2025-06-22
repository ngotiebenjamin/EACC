pageextension 52203442 "Employee Qualifications Ext" extends "Employee Qualifications"
{
    layout{
        addafter("Qualification Code")
        {
            
            field(Level; Rec.Level)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the level of the qualification.';
            }
            field("Academic Qualification"; Rec."Academic Qualification")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the academic qualification.';
            }
            field("Level/Examiner Description"; Rec."Level/Examiner Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the description of the level or examiner.';
            }
           
            field("Professional Examiner"; Rec."Professional Examiner")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the professional examiner associated with the qualification.';
            }
            field(Sector; Rec.Sector)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the sector related to the qualification.';
            }
            field(Attainment; Rec.Attainment)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the attainment level of the qualification.';
            }
             field("Attachment path"; Rec."Attachment path")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the path to any attachments related to the qualification.';
            }
            field("Specialization"; Rec.Specialization)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the specialization of the qualification.';
            }
            field(Nature; Rec.Nature)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies whether the qualification is academic or professional.';
            }
        }
    }
}
