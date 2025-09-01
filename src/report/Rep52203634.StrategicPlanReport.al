report 52203634 "Strategic Plan Report"
{
    Caption = 'Strategic Plan Report';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    ApplicationArea = all;
    RDLCLayout = './ssrs/StrategicPlanReport.rdl';

    dataset
    {
        dataitem("Strategic Objective"; "Strategic Objective")
        {
            RequestFilterFields = "Strategic Objective";
            column(Strategic_Objective; "Strategic Objective") { }
            column(Description; Description) { }
            column(CompanyPicture; CompanyInfo.Picture) { }
            column(CompanyName; CompanyInfo.Name) { }
            column(CompanyAddress; CompanyInfo.Address) { }
            column(CompanyPhoneNo; CompanyInfo."Phone No.") { }
            column(CompanyEmail; CompanyInfo."E-Mail") { }
            column(CompanyCity; CompanyInfo.City) { }
            column(CompanyLocation; CompanyInfo."Location Code") { }
            column(CompanyVATReg; CompanyInfo."VAT Registration No.") { }
            column(CompanyPostCode; CompanyInfo."Post Code") { }
            dataitem("Strategic Objectives"; "Strategic Objectives")
            {
                DataItemLinkReference = "Strategic Objective";
                DataItemLink = "Strategic Objective Code" = field("Strategic Objective");
                column(Strategic_ObjectiveText; "Strategic Objectives"."Strategic Objective") { }
                dataitem(Strategies; Strategies)
                {
                    DataItemLinkReference = "Strategic Objectives";
                    DataItemLink = "Strategic Objective" = field("Strategic Objective Code"), "External Line No." = field("Entry No.");
                    column(StrategiesText; Strategies) { }
                    dataitem("Strategies Key Activity"; "Strategies Key Activity")
                    {
                        DataItemLinkReference = Strategies;
                        DataItemLink = "Strategic Objective" = field("Strategic Objective"),"Objective Line No." = field("External Line No."),"Strategy Line No." = field("Line No.");
                        column(Key_ActivityText; "Key Activity") { }
                        dataitem(Activities; Activities)
                        {
                            DataItemLinkReference = "Strategies Key Activity";
                            DataItemLink = "Strategic Objective" = field("Strategic Objective"),"Objective Line No." = field("Objective Line No."),"Strategy Line No." = field("Strategy Line No."),"Key Activity Line No." = field("Line No.");
                            column(ActivityText; Activity) { }
                        }
                    }
                }
            }
        }
    }


    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                // group(GroupName)
                // {
                //     field(Name; SourceExpression)
                //     {

                //     }
                // }
            }
        }

        actions
        {
            area(processing)
            {
                action(LayoutName)
                {

                }
            }
        }
    }
    trigger OnPreReport()
    var
        myInt: Integer;
    begin
        CompanyInfo.Get();
        CompanyInfo.CalcFields(Picture);
    end;
    // rendering
    // {
    //     layout(LayoutName)
    //     {
    //         Type = Excel;
    //         LayoutFile = 'mySpreadsheet.xlsx';
    //     }
    // }

    var
        myInt: Integer;
        CompanyInfo: Record "Company Information";
}