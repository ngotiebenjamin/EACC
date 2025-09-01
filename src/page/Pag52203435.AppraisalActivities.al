page 52203435 "Appraisal Activities"
{
    Caption = 'Appraisal Activities';
    PageType = CardPart;
    RefreshOnActivate = true;
    ShowFilter = false;
    SourceTable = "Hr Cue";
    Applicationarea = all;
    layout
    {
        area(content)
        {
            cuegroup("Annual Appraisals")
            {
                Caption = 'Annual Appraisals';
                field("Annual Appraisal Goal Setting"; Rec."Annual Appraisal Goal Setting")
                {
                    ApplicationArea = all;
                    DrillDownPageID = "Long Term App. Status List";
                    ToolTip = 'Specifies the number of time sheets that are currently assigned to you and not submitted for approval.';
                }
                field("Annual Appraisal Mid Year"; Rec."Annual Appraisal Mid Year")
                {
                    ApplicationArea = all;
                    DrillDownPageID = "Long Term App. Status List";
                    ToolTip = 'Specifies the number of time sheets that are currently assigned to you and not submitted for approval.';
                }
                field("Annual Appraisal End Year"; Rec."Annual Appraisal End Year")
                {
                    ApplicationArea = all;
                    DrillDownPageID = "Long Term App. Status List";
                    ToolTip = 'Specifies the number of time sheets that are currently assigned to you and not submitted for approval.';
                }
            }
            cuegroup("Short Term Appraisals")
            {
                Caption = 'Short Term Appraisals';
                field("Short Term Goal Setting"; Rec."Short Term Goal Setting")
                {
                    ApplicationArea = all;
                    DrillDownPageID = "Short Term App. Status List";
                    ToolTip = 'Specifies the number of time sheets that you have submitted for approval but are not yet approved.';
                }
                field("Short Temr End Year"; Rec."Short Temr End Year")
                {
                    ApplicationArea = all;
                    DrillDownPageID = "Short Term App. Status List";
                    ToolTip = 'Specifies the number of time sheets that you submitted for approval but were rejected.';
                }
            }

        }
    }

    actions
    {
    }

}

