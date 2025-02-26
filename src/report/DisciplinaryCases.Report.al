report 52203444 "Disciplinary Cases"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Disciplinary Cases.rdlc';

    dataset
    {
        dataitem("Disciplinary Case Header"; "Disciplinary Case Header")
        {
            column(CompanyName; CompanyInformation.Name)
            {
            }
            column(CompanyPicture; CompanyInformation.Picture)
            {
            }
            column(CompanyAddress; CompanyInformation.Address)
            {
            }
            column(CompanyPhone; CompanyInformation."Phone No.")
            {
            }
            column(CompanyLocation; CompanyInformation.Location)
            {
            }
            column(CompanyEmail; CompanyInformation."E-Mail")
            {
            }
            column(CompanyWebsite; CompanyInformation."E-Mail")
            {
            }
            column(CompanyPostCode; CompanyInformation."Post Code")
            {
            }
            column(No_DisciplinaryCaseHeader; "Disciplinary Case Header".No)
            {
            }
            column(CreatedBy_DisciplinaryCaseHeader; "Disciplinary Case Header"."Created By")
            {
            }
            column(CreatedOn_DisciplinaryCaseHeader; "Disciplinary Case Header"."Created On")
            {
            }
            column(EmployeeNo_DisciplinaryCaseHeader; "Disciplinary Case Header"."Employee No")
            {
            }
            column(EmployeeName_DisciplinaryCaseHeader; "Disciplinary Case Header"."Employee Name")
            {
            }
            column(GlobalDimension1Code_DisciplinaryCaseHeader; "Disciplinary Case Header"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_DisciplinaryCaseHeader; "Disciplinary Case Header"."Global Dimension 2 Code")
            {
            }
            column(NoSeries_DisciplinaryCaseHeader; "Disciplinary Case Header"."No. Series")
            {
            }
            column(Status_DisciplinaryCaseHeader; "Disciplinary Case Header".Status)
            {
            }
            column(Type_DisciplinaryCaseHeader; "Disciplinary Case Header".Type)
            {
            }
            column(Offender_DisciplinaryCaseHeader; "Disciplinary Case Header".Offender)
            {
            }
            column(NameofOffender_DisciplinaryCaseHeader; "Disciplinary Case Header"."Name of Offender")
            {
            }
            column(TypeofOffense_DisciplinaryCaseHeader; "Disciplinary Case Header"."Type of Offense")
            {
            }
            column(OffenseDescription_DisciplinaryCaseHeader; "Disciplinary Case Header"."Offense Description")
            {
            }
            column(Witness_DisciplinaryCaseHeader; "Disciplinary Case Header".Witness)
            {
            }
            column(WitnessName_DisciplinaryCaseHeader; "Disciplinary Case Header"."Witness Name")
            {
            }
            column(WitnessType_DisciplinaryCaseHeader; "Disciplinary Case Header"."Witness Type")
            {
            }
            column(PoliceInvolved_DisciplinaryCaseHeader; "Disciplinary Case Header"."Police Involved")
            {
            }
            column(PolicyViolated_DisciplinaryCaseHeader; "Disciplinary Case Header"."Policy Violated")
            {
            }
            column(DisciplinaryFindings_DisciplinaryCaseHeader; "Disciplinary Case Header"."Disciplinary Findings")
            {
            }
            column(Verdict_DisciplinaryCaseHeader; "Disciplinary Case Header".Verdict)
            {
            }
            column(SurchargeEmployee_DisciplinaryCaseHeader; "Disciplinary Case Header"."Surcharge Employee")
            {
            }
            column(Amount_DisciplinaryCaseHeader; "Disciplinary Case Header".Amount)
            {
            }
            column(HROName_DisciplinaryCaseHeader; "Disciplinary Case Header"."HRO Name")
            {
            }
            column(HROEmpNo_DisciplinaryCaseHeader; "Disciplinary Case Header"."HRO Emp No")
            {
            }
            dataitem(Employee; Employee)
            {
                DataItemLink = "No." = FIELD("Employee No");
                column(JobDescription_Employee; Employee."Job Description")
                {
                }
                column(DepartmentName_Employee; Employee."Department Name")
                {
                }
            }

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        CompanyInformation: Record "Company Information";
        JobGroup: Text;
        JobTitle: Text;
}

