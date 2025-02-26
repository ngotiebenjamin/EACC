page 52203517 "Employee Appraisal KRAs NE"
{
    DeleteAllowed = true;
    InsertAllowed = true;
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Employee Appraisal KRAs";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No"; Rec."Line No")
                {
                    Editable = false;
                    Visible = isSoap;
                }
                field("Appraisal No"; Rec."Appraisal No")
                {
                    Applicationarea = all;
                    Visible = isSoap;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field(KRA; rec.KRA)
                {
                    Applicationarea = all;
                }
                field("Overall Rating"; Rec."Agreed Rating")
                {
                    Editable = false;
                }
                field("Total Weigth"; Rec."Total Weigth")
                {
                    Editable = false;
                }
                field("Maximum Weight"; Rec."Maximum Weight")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("KPI's")
            {
                action("&KPI's")
                {
                    Image = Add;
                    ApplicationArea = all;
                    RunObject = Page "Employee Appraisal KPI's NE";
                    RunPageLink = "KRA Line No" = FIELD("Line No"),
                                  "Appraisal No" = FIELD("Appraisal No"),
                                  "Employee No" = FIELD("Employee No");
                }
                action("Overview Manager Comments")
                {
                    Image = Comment;
                    ApplicationArea = all;
                    RunObject = Page "OverView Manager Comments";
                    RunPageLink = "Employee No" = FIELD("Employee No"),
                                  "Appraisal No" = FIELD("Appraisal No");
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IanControlAppearance
    end;

    trigger OnAfterGetRecord()
    begin
        IanControlAppearance
    end;

    trigger OnOpenPage()
    begin
        IanControlAppearance;
        isSoap := (GuiAllowed = false);
    end;

    var
        KraEditable: Boolean;
        PIPVisible: Boolean;
        PIPEditable, isSoap : Boolean;

    local procedure IanControlAppearance()
    var
        AppraisalHeader: Record "Appraisal Header";
    begin
        if AppraisalHeader.Get(Rec."Appraisal No", Rec."Employee No") then begin
            if AppraisalHeader."Goal Setting Status" in [AppraisalHeader."Goal Setting Status"::New] then
                KraEditable := true
            else
                KraEditable := false;

            if AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::"Agreement Level"] then
                PIPEditable := true
            else
                PIPEditable := false;


            if not (AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::"Agreement Level",
                                                              AppraisalHeader."EY Appraisal Status"::Closed]) then
                PIPVisible := false
            else
                PIPVisible := true;
        end;
    end;
}

