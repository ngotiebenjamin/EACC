page 52203516 "Employee Appraisal KRAs"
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
                    Visible = isSoap;
                }
                field(KRA; Rec.KRA)
                {
                    Applicationarea = all;
                    trigger OnLookup(VAR Text: Text): Boolean
                    var
                        ActivitiesRec: Record Activities;
                    begin
                        ActivitiesRec.Reset();
                        if Page.RunModal(Page::Activities, ActivitiesRec) = Action::LookupOK then begin
                            Rec.KRA := ActivitiesRec.Activity;
                            Rec."Activity Line No." := ActivitiesRec."Line No.";
                            Rec."Key Activity Line No." := ActivitiesRec."Key Activity Line No.";
                            Rec."Strategy Line No." := ActivitiesRec."Strategy Line No.";
                            Rec."Objective Line No." := ActivitiesRec."Objective Line No.";
                        end;
                    end;
                }
                field("Overall Rating"; Rec."Agreed Rating")
                {
                    Editable = false;
                }
                field("Move To PIP"; Rec."Move To PIP")
                {
                    Applicationarea = all;
                }
                field("Maximum Weight"; Rec."Maximum Weight")
                {
                    Applicationarea = all;
                }
                field("Total Weigth"; Rec."Total Weigth")
                {
                    Applicationarea = all;
                }
                field("Mid Year Overall Rating"; Rec."Mid Year Overall Rating")
                {
                    Applicationarea = all;
                }
                field(Applicable; Rec.Applicable)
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
            // group("KPI's")
            // {
            action("&KPI's")
            {
                Caption = 'Key Performance Indicators';
                Image = Add;
                ApplicationArea = all;
                RunObject = Page "Employee Appraisal KPI's";
                RunPageLink = "KRA Line No" = FIELD("Line No"),
                                  "Appraisal No" = FIELD("Appraisal No"),
                                  "Employee No" = FIELD("Employee No");
            }
            action("Supervisor[2] Comments")
            {
                Image = Comment;
                ApplicationArea = all;
                RunObject = Page "Appraisal Comments";
                RunPageLink = "Employee No" = FIELD("Employee No"),
                                  "Appraisal No" = FIELD("Appraisal No");
            }
            //}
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
        KraEditable, isSoap : Boolean;
        PIPVisible: Boolean;
        PIPEditable: Boolean;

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

