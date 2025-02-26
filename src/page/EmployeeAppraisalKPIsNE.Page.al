page 52203515 "Employee Appraisal KPI's NE"
{

    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Employee Appraisal KPIs";
    InsertAllowed = true;
    ModifyAllowed = true;
    DeleteAllowed = true;
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Appraisal No"; Rec."Appraisal No")
                {
                    Applicationarea = all;
                    Visible = isSoap;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field(Objective; rec.Objective)
                {
                    Applicationarea = all;
                }
                field(Weight; Rec.Weight)
                {
                    Applicationarea = all;
                }
                field("Appraisee Self Rating"; Rec."Appraisee Self Rating")
                {
                    Visible = EyUserVisible;
                }
                field("Employee Comments"; Rec."Employee Comments")
                {
                    Applicationarea = all;
                }
                field("Appraiser Rating"; Rec."Appraiser Rating")
                {
                    Applicationarea = all;
                }
                field("Supervisor Comments"; Rec."End Year Supervisor Comments")
                {
                    Applicationarea = all;
                }
                field(Agree; Rec.Agree)
                {
                    Applicationarea = all;
                }
                field("Disagreement Comments"; Rec."Disagreement Comments")
                {
                    Applicationarea = all;
                }
                field("Appraisee Self Rating Ex"; Rec."Appraisee Self Rating Ex")
                {
                    Applicationarea = all;
                }
                field("Appraiser Rating Ex"; Rec."Appraiser Rating Ex")
                {
                    Applicationarea = all;
                }
                field("Agree Ex"; Rec."Agree Ex")
                {
                    Applicationarea = all;
                }
                field("Disagreement Comments Ex"; Rec."Disagreement Comments Ex")
                {
                    Applicationarea = all;
                }
                field("Employee Comments Ex"; Rec."Employee Comments Ex")
                {
                    Applicationarea = all;
                }
                field("End Year Supervisor Comments E"; Rec."End Year Supervisor Comments E")
                {
                    Applicationarea = all;
                }
                field("KRA Line No"; Rec."KRA Line No")
                {
                    Applicationarea = all;
                    Visible = isSoap;
                }
                field("Overview Manager Comments"; Rec."Overview Manager Comments")
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                    Visible = isSoap;
                }
                field(Target; Rec.Target)
                {
                    Applicationarea = all;
                }
                field("Target Status"; Rec."Target Status")
                {
                    Applicationarea = all;
                }
                field("Non Achievement Reasons"; Rec."Non Achievement Reasons")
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

    var
        Text0001: Label 'Are you sure you want to Re Open?';
        Text0002: Label 'Are you sure you want to Submit?';
        EmployeeAppraisalKPIs: Record "Employee Appraisal KPIs";
        MySupEditable, EyUserVisible, MyVisible, MYUserEditable, ObjEditable, IsSubmitted, EySupEditable, AgreementEditable, MYUserVisible, EyUserEditable, MySupVisible, EySupVisible, AgreementVisible, isSoap : Boolean;

    trigger OnOpenPage()
    begin
        isSoap := (GuiAllowed = false);
    end;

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

            if AppraisalHeader."MY Appraisal Status" in [AppraisalHeader."MY Appraisal Status"::"Supervisor Level", AppraisalHeader."MY Appraisal Status"::"Overview Manager"] then
                MySupEditable := true
            else
                MySupEditable := false;

            if AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::"Appraisee Level"] then
                EyUserEditable := true
            else
                EyUserEditable := false;

            if AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::"Supervisor Level", AppraisalHeader."EY Appraisal Status"::"Overview Manager"] then
                EySupEditable := true
            else
                EySupEditable := false;

            if AppraisalHeader."EY Appraisal Status" in [AppraisalHeader."EY Appraisal Status"::"Agreement Level"] then
                AgreementEditable := true
            else
                AgreementEditable := false;

            if not (AppraisalHeader."Goal Setting Status" in [AppraisalHeader."Goal Setting Status"::Closed]) then begin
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
                                                                AppraisalHeader."EY Appraisal Status"::"Supervisor Level", AppraisalHeader."EY Appraisal Status"::"Overview Manager"]) then begin
                AgreementVisible := false;
            end;
        end;
    end;
}

