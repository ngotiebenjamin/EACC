page 52203514 "Employee Appraisal KPI's"
{
    DeleteAllowed = true;
    InsertAllowed = true;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    Caption = 'Employee Appraisal Key Performance Indicators';
    DataCaptionFields = "Appraisal No", "Employee No",Objective;
    SourceTable = "Employee Appraisal KPIs";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Appraisal No"; Rec."Appraisal No")
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field(Objective; Rec.Objective)
                {
                    Applicationarea = all;
                }
                field(Weight; Rec.Weight)
                {
                    Applicationarea = all;
                }
                field("Start Date";Rec."Start Date")
                {
                    Applicationarea = all;
                }
                field("End Date";Rec."End Date")
                {
                    Applicationarea = all;
                }
                field("Mid Year Appraisee Score";Rec."Mid Year Appraisee Score")
                {
                    Applicationarea = all;
                }
                field("Mid Year Appraisee Assesment"; Rec."Mid Year Appraisee Assesment")
                {
                    Applicationarea = all;
                }
                field("Mid Year Score"; Rec."Mid Year Score")
                {
                    Applicationarea = all;
                }
                 field("Mid Year Supervisor Assesment"; Rec."Mid Year Supervisor Assesment")
                {
                    Applicationarea = all;
                }
                field("Mid Year Appraisee Comments"; Rec."Mid Year Appraisee Comments")
                {
                    Applicationarea = all;
                }
               
                field("Mid Year Supervisor Comments"; Rec."Mid Year Supervisor Comments")
                {
                    Applicationarea = all;
                }
                field("Appraisee Score";Rec."Appraisee Score")
                {
                    Applicationarea = all;
                }
                field("Appraisee Self Rating"; Rec."Appraisee Self Rating")
                {
                    Applicationarea = all;
                }
                field("Employee Comments"; Rec."Employee Comments")
                {
                    Applicationarea = all;
                }
                field("KPI Score";Rec."KPI Score")
                {
                    Applicationarea = all;
                }
                field("Appraiser Rating"; Rec."Appraiser Rating")
                {
                    Applicationarea = all;
                }
                field("End Year Supervisor Comments"; Rec."End Year Supervisor Comments")
                {
                    Applicationarea = all;
                }
                field(Agree; Rec.Agreement)
                {
                    Applicationarea = all;
                }
                field("Disagreement Comments"; Rec."Disagreement Comments")
                {
                    Applicationarea = all;
                }
                field("KRA Line No"; Rec."KRA Line No")
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
                field("Due Date"; Rec."Due Date")
                {
                    Applicationarea = all;
                }
                field("Move To PIP"; Rec."Move To PIP")
                {
                    Applicationarea = all;
                }
                field(Target; Rec.Target)
                {
                    Applicationarea = all;
                }
                field("Non Achievement Reasons"; Rec."Non Achievement Reasons")
                {
                    Applicationarea = all;
                }
                field("Target Status"; Rec."Target Status")
                {
                    Applicationarea = all;
                }
                field("Mid Year Agreement"; Rec."Mid Year Agreement")
                {
                    Applicationarea = all;
                }
                field("Mid Year Disagreement Comment"; Rec."Mid Year Disagreement Comment")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IanCOntrolAppearance;
    end;

    trigger OnAfterGetRecord()
    begin
        IanCOntrolAppearance;
    end;

    trigger OnOpenPage()
    begin
        IanCOntrolAppearance();
    end;

    var
        Text0001: Label 'Are you sure you want to Re Open?';
        Text0002: Label 'Are you sure you want to Submit?';
        IsSubmitted: Boolean;
        EmployeeAppraisalKPIs: Record "Employee Appraisal KPIs";
        ObjEditable: Boolean;
        MYUserEditable: Boolean;
        MyVisible: Boolean;
        EyUserVisible: Boolean;
        MySupEditable: Boolean;
        EySupEditable: Boolean;
        AgreementEditable: Boolean;
        MYUserVisible: Boolean;
        EyUserEditable: Boolean;
        MySupVisible: Boolean;
        EySupVisible: Boolean;
        AgreementVisible: Boolean;

    local procedure IanCOntrolAppearance()
    var
        AppraisalHeader: Record "Appraisal Header";
    begin
        MYUserVisible := true;
        EyUserVisible := true;
        MySupVisible := true;
        EySupVisible := true;
        AgreementVisible := true;
        EyUserVisible := true;
        EySupVisible := true;
        AgreementVisible := true;
        if AppraisalHeader.Get(Rec."Appraisal No", Rec."Employee No") then begin
            if AppraisalHeader."Goal Setting Status" in [AppraisalHeader."Goal Setting Status"::New] then
                ObjEditable := true
            else
                ObjEditable := false;

            if AppraisalHeader."MY Appraisal Status" in [AppraisalHeader."MY Appraisal Status"::"Appraisee Level"] then
                MYUserEditable := true
            else
                MYUserEditable := false;

            if AppraisalHeader."MY Appraisal Status" in [AppraisalHeader."MY Appraisal Status"::"Supervisor Level", AppraisalHeader."MY Appraisal Status"::"Supervisor Two"] then
                MySupEditable := true
            else
                MySupEditable := false;

            if AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::"Appraisee Level"] then
                EyUserEditable := true
            else
                EyUserEditable := false;

            if AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::"Supervisor Level", AppraisalHeader."EY Appraisal Status"::"Supervisor Two"] then
                EySupEditable := true
            else
                EySupEditable := false;

            if AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::"Agreement Level"] then
                AgreementEditable := true
            else
                AgreementEditable := false;

            if not (AppraisalHeader."Goal Setting Status" in [AppraisalHeader."Goal Setting Status"::Approved]) then begin
                MYUserVisible := false;
                EyUserVisible := false;
                MySupVisible := false;
                EySupVisible := false;
                AgreementVisible := false;
            end;

            if not (AppraisalHeader."MY Appraisal Status" in [AppraisalHeader."MY Appraisal Status"::Closed]) then begin
                EyUserVisible := false;
                EySupVisible := false;
                AgreementVisible := false;
            end;

            if not (AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::"Agreement Level", AppraisalHeader."EY Appraisal Status"::Closed,
                                                                AppraisalHeader."EY Appraisal Status"::"Supervisor Level", AppraisalHeader."EY Appraisal Status"::"Supervisor Two"]) then begin
                AgreementVisible := false;
            end;
        end;
    end;
}

