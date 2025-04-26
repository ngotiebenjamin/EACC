page 52203512 "Employee Appraisal Behaviors"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Appraisal Behaviour";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                    Visible = isSoap;
                }
                field("Category Line No"; Rec."Category Line No")
                {
                    Applicationarea = all;
                    Visible = isSoap;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Appraisal Code"; Rec."Appraisal Code")
                {
                    Applicationarea = all;
                    Visible = isSoap;
                }
                field("Behaviour Name"; Rec."Behaviour Name")
                {
                    Applicationarea = all;
                }
                field(Applicable; rec.Applicable)
                {
                    Applicationarea = all;
                }
                field("Current Proficiency Level"; Rec."Current Proficiency Level")
                {
                    Applicationarea = all;
                }
                field("Expected Proficiency Level"; Rec."Expected Proficiency Level")
                {
                    Applicationarea = all;
                }
                field("Behaviour Description"; Rec."Behaviour Description")
                {
                    Applicationarea = all;
                }
                field("Appraisee Score";Rec."Appraisee Score")
                {
                    Applicationarea = All;
                }
                field("Self Rating"; Rec."Self Rating")
                {
                    Applicationarea = all;
                }
                field("Agreed Rating"; Rec."Agreed Rating")
                {
                    Applicationarea = all;
                }
                field("Appraiser Rating"; Rec."Appraiser Rating")
                {
                    Applicationarea = all;
                }
                field("Peer 1"; Rec."Peer 1")
                {
                    Applicationarea = all;
                }
                field("Peer 2"; Rec."Peer 2")
                {
                    Applicationarea = all;
                }
                
                field("Overall Remarks"; Rec."Overall Remarks")
                {
                    Applicationarea = all;
                }
                field("Appraisee Remark"; Rec."Appraisee Remark")
                {
                    Applicationarea = all;
                }
                field("Peer 1 Remark"; Rec."Peer 1 Remark")
                {
                    Applicationarea = all;
                }
                field("Peer 2 Remark"; Rec."Peer 2 Remark")
                {
                    Applicationarea = all;
                }
                field(Weight; rec.Weight)
                {
                    Applicationarea = all;
                }
                field(Agree; rec.Agree)
                {
                    Applicationarea = all;
                }
                field("Disagreement Comments"; Rec."Disagreement Comments")
                {
                    Applicationarea = all;
                }
                field("Mid Year Agreement"; Rec."Mid Year Agreement")
                {
                    Applicationarea = all;
                }
                field("Mid Year Disagreement Comments"; Rec."Mid Year Disagreement Comments")
                {
                    Applicationarea = all;
                }
                field("Mid Year Appraisee Score";Rec."Mid Year Appraisee Score")
                {
                    Applicationarea = All;
                }
                field("Mid Year Employee Rating"; Rec."Mid Year Employee Rating")
                {
                    Applicationarea = all;
                }
                field("Mid Year Score"; Rec."Mid Year Score")
                {
                    Applicationarea = all;
                }
                field("Mid Year Supervisor Rating"; Rec."Mid Year Supervisor Rating")
                {
                    Applicationarea = all;
                }
                field("Mid Year Employee Comments"; Rec."Mid Year Employee Comments")
                {
                    Applicationarea = all;
                }
                field("Mid Year Supervisor Comments"; Rec."Mid Year Supervisor Comments")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }
    var
        isSoap: Boolean;

    trigger OnOpenPage()
    begin
        isSoap := (GuiAllowed = false);
    end;
}

