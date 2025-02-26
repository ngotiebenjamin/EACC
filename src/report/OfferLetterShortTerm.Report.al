report 52203531 "Offer Letter- Short Term"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Offer Letter- Short Term.rdl';

    dataset
    {
        dataitem("Job Applications"; "Job Applications")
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
            column(FirstName_HrJobApplication; "Job Applications"."First Name")
            {
            }
            column(MiddleName_HrJobApplication; "Job Applications"."Middle Name")
            {
            }
            column(LastName_HrJobApplication; "Job Applications"."Last Name")
            {
            }
            column(Address;Address)
            {

            }
            column(Address_2;"Address 2")
            {
                
            }
            column(City_HrJobApplication; "Job Applications".City)
            {
            }
            column(PostCode_HrJobApplication; "Job Applications"."Post Code")
            {
            }
            column(County_HrJobApplication; "Job Applications".County)
            {
            }
            column(FullName_JobApplications; "Job Applications"."Full Name")
            {
            }
            column(Grade_JobApplications; "Job Applications".Grade)
            {
            }
            column(JobDescription_JobApplications; "Job Applications"."Job Description")
            {
            }
            dataitem("Job Requisition"; "Job Requisition")
            {
                DataItemLink = "Requisition No" = FIELD("Requisition No");
                column(DepartmentName_JobRequisition; "Job Requisition"."Department Name")
                {
                }
                column(Grade_JobRequisition; "Job Requisition".Grade)
                {
                }
                column(Pointer;Pointer)
                {

                }
                column(RequisitionPeriod_JobRequisition; "Job Requisition"."Requisition Period")
                {
                }
                column(Salary; Salary)
                {
                }
                trigger OnAfterGetRecord()
                begin
                        if SalaryScalePointers.Get("Job Requisition".Grade, "Job Requisition".Pointer) then
                        Salary := SalaryScalePointers."Basic Pay";
                end;
            }
             dataitem(HRM;"User Setup")
            {
                column(HRMName;HRMName)
                {

                }
                column(HRMSignature;"User Signature")
                {
                    
                }
                trigger OnAfterGetRecord()
                begin
                    HRMName := '';
                    CalcFields("User Signature");
                    IF Emp.Get(HRM."Employee No.") then
                    HRMName := Emp.FullName();
                end;
                trigger OnPreDataItem()
                begin
                    HRSetup.Get();
                    SetRange("Employee No.",HRSetup.HOH);
                end;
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
        Salary: Decimal;
        SalaryScalePointers: Record "Salary Scale Pointers";
        HRSetup: Record "Human Resources Setup";
        Emp: Record Employee;
        HRMName: Text;
}

