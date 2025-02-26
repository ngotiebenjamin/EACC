table 52203460 "Contract Change Request"
{

    fields
    {
        field(1; "Change No"; Code[20])
        {
        }
        field(2; "Employee No"; Code[20])
        {
            TableRelation = Employee."No." WHERE(Status = FILTER(Active));

            trigger OnValidate()
            begin
                if xRec."Employee No" <> Rec."Employee No" then begin

                    "Employee Name" := '';
                    CDonorAllocationDetails.Reset();
                    CDonorAllocationDetails.SetRange("Change No", Rec."Change No");
                    if CDonorAllocationDetails.FindSet then
                        CDonorAllocationDetails.DeleteAll;

                    CEmployeeContractDetails.Reset();
                    CEmployeeContractDetails.SetRange("Change No.", Rec."Change No");
                    if CEmployeeContractDetails.FindSet then
                        CEmployeeContractDetails.DeleteAll;

                end;
                if EmployeesHR.Get("Employee No") then begin
                    "Employee Name" := EmployeesHR."Full Name";
                    EmployeeContractDetails.Reset();
                    EmployeeContractDetails.SetRange("Employee No", Rec."Employee No");
                    EmployeeContractDetails.SetRange("Current Contract", true);
                    if EmployeeContractDetails.FindFirst() then begin
                        CEmployeeContractDetails.Init;
                        CEmployeeContractDetails.TransferFields(EmployeeContractDetails);
                        CEmployeeContractDetails."Change No." := Rec."Change No";
                        CEmployeeContractDetails.Insert;
                    end;

                    DonorAllocationDetails.Reset();
                    DonorAllocationDetails.SetRange("Employee No", Rec."Employee No");
                    DonorAllocationDetails.SetRange("Current Donor Details", true);
                    if DonorAllocationDetails.FindSet then begin
                        repeat
                            CDonorAllocationDetails.Init;
                            CDonorAllocationDetails.TransferFields(DonorAllocationDetails);
                            CDonorAllocationDetails."Change No" := Rec."Change No";
                            CDonorAllocationDetails."C. Line No" := CDonorAllocationDetails.Count + 1;
                            CDonorAllocationDetails.Insert;
                        until DonorAllocationDetails.Next = 0;
                    end;
                end;
            end;
        }
        field(3; "Employee Name"; Text[70])
        {
        }
        field(4; Status; Option)
        {
            OptionCaption = 'New,Pending Apprroval,Approved,Rejected';
            OptionMembers = New,"Pending Apprroval",Approved,Rejected;

            trigger OnValidate()
            begin
                if Status <> Status::Approved then
                    exit;
                CEmployeeContractDetails.Reset();
                CEmployeeContractDetails.SetRange("Employee No", "Employee No");
                CEmployeeContractDetails.SetRange("Change No.", "Change No");
                CEmployeeContractDetails.SetRange("Current Contract", true);
                if CEmployeeContractDetails.FindFirst() then begin
                    CDonorAllocationDetails.Reset();
                    CDonorAllocationDetails.SetRange("Employee No", "Employee No");
                    CDonorAllocationDetails.SetRange("Change No", "Change No");
                    CDonorAllocationDetails.SetRange("Current Donor Details", false);
                    if CDonorAllocationDetails.FindSet then begin
                        DonorAllocationDetails.Reset();
                        DonorAllocationDetails.SetRange("Employee No", "Employee No");
                        DonorAllocationDetails.SetRange("Current Donor Details", true);
                        if DonorAllocationDetails.FindSet then begin
                            repeat
                                DonorAllocationDetails."Current Donor Details" := false;
                                DonorAllocationDetails.Modify(true);
                            until DonorAllocationDetails.Next = 0;
                        end;
                        repeat
                            DonorAllocationDetails.Init;
                            DonorAllocationDetails."Line No." := DonorAllocationDetails.Count + 1;
                            DonorAllocationDetails."Employee No" := CDonorAllocationDetails."Employee No";
                            DonorAllocationDetails.Donor := CDonorAllocationDetails.Donor;
                            DonorAllocationDetails."Donor Name" := CDonorAllocationDetails."Donor Name";
                            DonorAllocationDetails."End Date of grant" := CDonorAllocationDetails."End Date of grant";
                            DonorAllocationDetails."Donor Name" := CDonorAllocationDetails."Donor Name";
                            DonorAllocationDetails.Percentage := CDonorAllocationDetails.Percentage;
                            DonorAllocationDetails."Contract Line No" := CEmployeeContractDetails."Line No";
                            DonorAllocationDetails."Current Donor Details" := true;
                            if DonorAllocationDetails.Insert then begin
                                //SMTPMailSetup.Get;
                                UserSetup.Reset();
                                UserSetup.SetRange("Is HR Admin", true);
                                if UserSetup.FindFirst() then begin
                                    Recipient.add(UserSetup."E-Mail");
                                    //SenderAddress := SMTPMailSetup."User ID";
                                    //SenderName := SMTPMailSetup."Send As";
                                    Subject := 'Contract Change';
                                    Body := 'Hello ' + Format(UserSetup."User ID") + '<br> The contract details of employee :' + Format("Employee Name") +
                                           'has changed , please check on his employee card for further details ' +
                                           '<br> Regards';
                                    IanSoftFactory.IanSendEmailWithoutAttachement(Recipient, Subject, Body);
                                end;
                            end;
                        until CDonorAllocationDetails.Next = 0;
                    end;
                end;
            end;
        }
        field(5; "No. Series"; Code[10])
        {
        }
        field(6; "Created on"; Date)
        {
        }
        field(7; "Current Contract"; Integer)
        {
        }
        field(8; "Contract Code"; Code[10])
        {
        }
        field(9; "Contract Description"; Text[30])
        {
        }
        field(10; "Contract Start Date"; Date)
        {
        }
        field(11; "Contract End Date"; Date)
        {
        }
        field(12; "Contract Period"; DateFormula)
        {
        }
    }

    keys
    {
        key(Key1; "Change No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if "Change No" = '' then begin
            HumanResourcesSetup.Get;
            HumanResourcesSetup.TestField("Profile Nos");
            "Change No" := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Profile Nos", Today, true);
        end;

        "Created on" := Today;
    end;

    var
        EmployeesHR: Record Employee;
        NoSeriesManagement: Codeunit "No. Series";
        UserSetup: Record "User Setup";
        EmployeeContractDetails: Record "Employee Contract Details";
        DonorAllocationDetails: Record "Donor Allocation Details";
        CEmployeeContractDetails: Record "C.Employee Contract Details";
        CDonorAllocationDetails: Record "C.Donor Allocation Details";
        ContractCode: Code[20];
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAddress: Text;
        Body: Text;
        Recipient: list of [Text];
        Subject: Text;
        HumanResourcesSetup: Record "Human Resources Setup";
}

