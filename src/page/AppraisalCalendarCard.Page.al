page 52203436 "Appraisal Calendar Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Appraisal Calender";

    layout
    {
        area(content)
        {
            group("Calendar Details")
            {
                Editable = PageEditable;
                field("Calendar Code"; Rec."Calendar Code")
                {
                    Applicationarea = all;
                }
                field("Calendar Description"; Rec."Calendar Description")
                {
                    Applicationarea = all;
                }
                field("Period Start Date"; Rec."Period Start Date")
                {
                    Applicationarea = all;
                }
                field("Period End Date"; Rec."Period End Date")
                {
                    Applicationarea = all;
                }
                field("Appraisal Frequency"; Rec."Appraisal Frequency")
                {
                    Applicationarea = all;
                    trigger OnValidate()
                    begin
                        if Rec."Appraisal Frequency" = Rec."Appraisal Frequency"::Annually then begin
                            Rec."Mid Year Appraisal Start Date" := 0D;
                            Rec."Mid Year Appraisal End Date" := 0D;
                        end else begin
                            // Rec."Mid Year Appraisal Start Date" := Rec."Period Start Date";
                            // Rec."Mid Year Appraisal End Date" := Rec."Period End Date";
                        end;
                        CurrPage.Update();
                    end;
                }
                field("Mid Year Appraisal Start Date"; Rec."Mid Year Appraisal Start Date")
                {
                    Applicationarea = all;
                    Visible = MidYearAvailable;
                }
                field("Mid Year Appraisal End Date"; Rec."Mid Year Appraisal End Date")
                {
                    Applicationarea = all;
                    Visible = MidYearAvailable;
                }
                field("Goal Setting Start Date"; Rec."Goal Setting Start Date")
                {
                    Applicationarea = all;
                }
                field("Goal Setting End Date"; Rec."Goal Setting End Date")
                {
                    Applicationarea = all;
                }
                field("EY Appraisal Start Date"; Rec."EY Appraisal Start Date")
                {
                    Applicationarea = all;
                }
                field("EY Appraisal End Date"; Rec."EY Appraisal End Date")
                {
                    Applicationarea = all;
                }
                field("Current Calender"; Rec."Current Calender")
                {
                    Applicationarea = all;
                }
                field("Long Term Objective End Date"; Rec."Long Term Objective End Date")
                {
                    Applicationarea = all;
                }
                field(Closed; Rec.Closed)
                {
                    Editable = false;
                    Applicationarea = all;
                }
                field("Strategic Plan"; Rec."Strategic Plan")
                {
                    Applicationarea = all;
                }
            }
            part(Direcorates; "Appraisal Dimension Values")
            {
                Editable =false;
                ApplicationArea = All;
                Caption = 'Directorates';
                SubPageLink = "Global Dimension No." = const(1),"Appraisal Calendar" = field("Calendar Code"),Blocked = const(false);
            }
            part(StrategicObjectives; "Strategic Objectives Subform")
            {
                Editable = false;
                ApplicationArea = All;
                Caption = 'Strategic Objectives';
                SubPageLink = "Strategic Objective Code" = field("Strategic Plan");
            }
            group(TargetSettingGuideGrp)
            {
                Caption = 'Target Setting Guide';
                ShowCaption =false;
                field("Target Setting Guide";TargetSettingGuide)
                {
                    Applicationarea = all;
                    ToolTip = 'This is a guide for setting targets for the appraisal period.';
                  ExtendedDatatype = RichContent;
                  MultiLine = true;
                  trigger OnValidate()
                  begin
                    Rec.SetTargetSettingGuide(TargetSettingGuide);
                  end;
                }
            }
        }

    }

    actions
    {
        area(Navigation)
        {
            action("Close Period")
            {
                Caption = 'Close Period & Open New';
                Image = ClosePeriod;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Applicationarea = all;
                trigger OnAction()
                begin
                    Rec.TestField(Closed, false);

                    if not Confirm('Are you sure you want to close appraisal period?') then
                        exit;

                    HrAppraisalManagement.IanOnCloseAppraisalCalender(Rec);
                end;
            }
            action("Key Result Areas")
            {
                Image = CheckList;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Applicationarea = all;
                RunObject = page "KRA List";
                RunPageLink = "Appraisal Calendar" = field("Calendar Code");
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IanControlPageAppearance();
    end;

    trigger OnAfterGetRecord()
    begin
        TargetSettingGuide := Rec.GetTargetSettingGuide();
        IanControlPageAppearance();
    end;

    trigger OnOpenPage()
    begin
         TargetSettingGuide := Rec.GetTargetSettingGuide();
        IanControlPageAppearance();
    end;

    var
        PageEditable: Boolean;
        AppraisalPeriodEditable: Boolean;
        HrAppraisalManagement: Codeunit "Hr Appraisal Management";
        MidYearAvailable: Boolean;
        TargetSettingGuide: Text;

    local procedure IanControlPageAppearance()
    begin
        if Rec.Closed then
            PageEditable := false
        else
            PageEditable := true;
            MidYearAvailable := true;
            if Rec."Appraisal Frequency" = Rec."Appraisal Frequency"::Annually then
            MidYearAvailable := false;
        if Rec."Calendar Type" in [Rec."Calendar Type"::Predifined] then
            AppraisalPeriodEditable := true
        else
            AppraisalPeriodEditable := false
    end;
}

