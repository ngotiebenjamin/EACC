report 52203633 "Employee Dimensions"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employee Dimensions.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = sorting("Global Dimension 1 Code", "Global Dimension 2 Code");
            RequestFilterFields = Status, "Type of Employee";
            column(CompanyPicture; CompanyInfo.Picture) { }
            column(CompanyName; CompanyInfo.Name) { }
            column(CompanyAddress; CompanyInfo.Address) { }
            column(CompanyPhoneNo; CompanyInfo."Phone No.") { }
            column(CompanyEmail; CompanyInfo."E-Mail") { }
            column(CompanyCity; CompanyInfo.City) { }
            column(CompanyLocation; CompanyInfo."Location Code") { }
            column(CompanyVATReg; CompanyInfo."VAT Registration No.") { }
            column(CompanyPostCode; CompanyInfo."Post Code") { }
            column(No_; "No.") { }
            column(FullName; FullName) { }
            column(Global_Dimension_1_Code; "Global Dimension 1 Code") { }
            column(Directorate_Name; "Directorate Name") { }
            column(Global_Dimension_2_Code; "Global Dimension 2 Code") { }
            column(Department_Name; "Department Name") { }
            column(Division_Name; "Division Name") { }
            column(Type_of_Employee; "Type of Employee") { }
            column(Status; Status) { }
            trigger OnPreDataItem()
            var
                myInt: Integer;
            begin

            end;

            trigger OnAfterGetRecord()
            var
                myInt: Integer;
            begin
                // Employee.SetCurrentKey("Global Dimension 1 Code", "Global Dimension 2 Code");
                // Employee.SetAscending("Global Dimension 1 Code", true);
                // Employee.SetAscending("Global Dimension 2 Code", true);
            end;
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
        CompanyInfo: Record "Company Information";
}