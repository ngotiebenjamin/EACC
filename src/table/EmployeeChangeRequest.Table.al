table 52203490 "Employee Change Request"
{

    DrillDownPageId = "Employee Change Request";
    LookupPageId = "Employee Change Request";
    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Nature of Change"; Option)
        {
            
            OptionCaption = ' ,Bio Data,Next Of Kin,Asset Assignment,Emergency Contacts,Beneficiaries,Medical Dependants,Qualifications,Proffesional Bodies,Work History,Contract Renewal,New Contract,Payment Terms,Contract Change Condition,Employment Terms,Transfer';
            OptionMembers = " ","Bio Data","Next Of Kin","Asset Assignment","Emergency Contacts",Beneficiaries,"Medical Dependants",Qualifications,"Proffesional Bodies","Work History","Contract Renewal","New Contract","Payment Terms","Contract Change Condition","Employment Terms",Transfer;

            trigger OnValidate()
            begin
                if xRec."Nature of Change" <> Rec."Nature of Change" then begin
                    EmployeeQualificationChange.Reset();
                    EmployeeQualificationChange.SetRange("Change No", Rec."No.");
                    if EmployeeQualificationChange.FindSet then
                        EmployeeQualificationChange.DeleteAll;

                    EmployeeWorkHistoryCH.Reset();
                    EmployeeWorkHistoryCH.SetRange("Change No", Rec."No.");
                    if EmployeeWorkHistoryCH.FindSet then
                        EmployeeWorkHistoryCH.DeleteAll;

                    EmployeeDepandantsChange.Reset();
                    EmployeeDepandantsChange.SetRange("Change No", Rec."No.");
                    if EmployeeDepandantsChange.FindSet then
                        EmployeeDepandantsChange.DeleteAll;

                    EmployeeEmergencyContactsC.Reset();
                    EmployeeEmergencyContactsC.SetRange("Change No", Rec."No.");
                    if EmployeeEmergencyContactsC.FindSet then
                        EmployeeEmergencyContactsC.DeleteAll;

                    EmployeeRelativeChange.Reset();
                    EmployeeRelativeChange.SetRange("Change No", Rec."No.");
                    if EmployeeRelativeChange.FindSet then
                        EmployeeRelativeChange.DeleteAll;

                    EmployeeProffesionalBodiesC.Reset();
                    EmployeeProffesionalBodiesC.SetRange("Change No", Rec."No.");
                    if EmployeeProffesionalBodiesC.FindSet then
                        EmployeeProffesionalBodiesC.DeleteAll;

                    MiscArticleInformationCH.Reset();
                    MiscArticleInformationCH.SetRange("Change No", Rec."No.");
                    if MiscArticleInformationCH.FindSet then
                        MiscArticleInformationCH.DeleteAll;

                    EmployeeBeneficiariesChange.Reset();
                    EmployeeBeneficiariesChange.SetRange("Change No", Rec."No.");
                    if EmployeeBeneficiariesChange.FindSet then
                        EmployeeBeneficiariesChange.DeleteAll;

                    EmployeeBioDataChange.Reset();
                    EmployeeBioDataChange.SetRange("Change No.", Rec."No.");
                    if EmployeeBioDataChange.FindFirst() then
                        EmployeeBioDataChange.DeleteAll;
                end;


                if "Nature of Change" in ["Nature of Change"::Qualifications] then begin
                    EmployeeQualification.Reset();
                    EmployeeQualification.SetRange("Employee No.", Rec."Employee No");
                    if EmployeeQualification.FindSet then begin
                        repeat
                            EmployeeQualificationChange.Init;
                            EmployeeQualificationChange.TransferFields(EmployeeQualification);
                            EmployeeQualificationChange."Change No" := Rec."No.";
                            EmployeeQualificationChange.Action := EmployeeQualificationChange.Action::Existing;
                            EmployeeQualificationChange.Insert;
                        until EmployeeQualification.Next = 0;
                    end;
                end;


                if "Nature of Change" in ["Nature of Change"::"Emergency Contacts"] then begin
                    EmployeeEmergencyContacts.Reset();
                    EmployeeEmergencyContacts.SetRange("Employee No.", Rec."Employee No");
                    if EmployeeEmergencyContacts.FindSet then begin
                        repeat
                            EmployeeEmergencyContactsC.Init;
                            EmployeeEmergencyContactsC.TransferFields(EmployeeEmergencyContacts);
                            EmployeeEmergencyContactsC."Change No" := Rec."No.";
                            EmployeeEmergencyContactsC.Action := EmployeeEmergencyContactsC.Action::Retain;
                            EmployeeEmergencyContactsC.Insert;
                        until EmployeeEmergencyContacts.Next = 0;
                    end;
                end;


                if "Nature of Change" in ["Nature of Change"::"Bio Data"] then begin
                    if Employee.Get("Employee No") then begin
                        EmployeeBioDataChange.Init;
                        EmployeeBioDataChange."Line No." := EmployeeBioDataChange.Count + 1;
                        EmployeeBioDataChange."Employee No." := Employee."No.";
                        EmployeeBioDataChange."Phone Number" := Employee."Phone No.";
                        EmployeeBioDataChange."Change No." := Rec."No.";
                        EmployeeBioDataChange."Passport No" := Employee."Passport Number";
                        EmployeeBioDataChange."Personal E-mail" := Employee."Personal E-mail";
                        EmployeeBioDataChange.Status := EmployeeBioDataChange.Status::Current;
                        EmployeeBioDataChange.Insert;
                    end;
                end;



                if "Nature of Change" in ["Nature of Change"::Beneficiaries] then begin
                    EmployeeBeneficiaries.Reset();
                    EmployeeBeneficiaries.SetRange("Employee No.", Rec."Employee No");
                    if EmployeeBeneficiaries.FindSet then begin
                        repeat
                            EmployeeBeneficiariesChange.Init;
                            EmployeeBeneficiariesChange.TransferFields(EmployeeBeneficiaries);
                            EmployeeBeneficiariesChange."Change No" := Rec."No.";
                            EmployeeBeneficiariesChange.Action := EmployeeBeneficiariesChange.Action::Retain;
                            EmployeeBeneficiariesChange.Insert;
                        until EmployeeBeneficiaries.Next = 0;
                    end;
                end;



                if "Nature of Change" in ["Nature of Change"::"Medical Dependants"] then begin
                    EmployeeDepandants.Reset();
                    EmployeeDepandants.SetRange("Employee No.", Rec."Employee No");
                    if EmployeeDepandants.FindSet then begin
                        repeat
                            EmployeeDepandantsChange.Init;
                            EmployeeDepandantsChange.TransferFields(EmployeeDepandants);
                            EmployeeDepandantsChange."Change No" := Rec."No.";
                            EmployeeDepandantsChange.Action := EmployeeDepandantsChange.Action::Retain;
                            EmployeeDepandantsChange.Insert;
                        until EmployeeDepandants.Next = 0;
                    end;
                end;



                if "Nature of Change" in ["Nature of Change"::"Next Of Kin"] then begin
                    EmployeeRelative.Reset();
                    EmployeeRelative.SetRange("Employee No.", Rec."Employee No");
                    if EmployeeRelative.FindSet then begin
                        repeat
                            EmployeeRelativeChange.Init;
                            EmployeeRelativeChange.TransferFields(EmployeeRelative);
                            EmployeeRelativeChange."Change No" := Rec."No.";
                            EmployeeRelativeChange.Action := EmployeeRelativeChange.Action::Retain;
                            EmployeeRelativeChange.Insert;
                        until EmployeeRelative.Next = 0;
                    end;
                end;



                if "Nature of Change" in ["Nature of Change"::"Proffesional Bodies"] then begin
                    EmployeeProffesionalBodies.Reset();
                    EmployeeProffesionalBodies.SetRange("Employee No.", Rec."Employee No");
                    if EmployeeProffesionalBodies.FindSet then begin
                        repeat
                            EmployeeProffesionalBodiesC.Init;
                            EmployeeProffesionalBodiesC.TransferFields(EmployeeProffesionalBodies);
                            EmployeeProffesionalBodiesC."Change No" := Rec."No.";
                            EmployeeProffesionalBodiesC.Action := EmployeeProffesionalBodiesC.Action::Retain;
                            EmployeeProffesionalBodiesC.Insert;
                        until EmployeeProffesionalBodies.Next = 0;
                    end;
                end;


                if "Nature of Change" in ["Nature of Change"::"Work History"] then begin
                    EmployeeWorkHistory.Reset();
                    EmployeeWorkHistory.SetRange("Employee No.", Rec."Employee No");
                    if EmployeeWorkHistory.FindSet then begin
                        repeat
                            EmployeeWorkHistoryCH.Init;
                            EmployeeWorkHistoryCH.TransferFields(EmployeeWorkHistory);
                            EmployeeWorkHistoryCH."Change No" := Rec."No.";
                            EmployeeWorkHistoryCH.Action := EmployeeWorkHistoryCH.Action::Existing;
                            EmployeeWorkHistoryCH.Insert;
                        until EmployeeWorkHistory.Next = 0;
                    end;
                end;


                /*IF "Nature of Change" IN ["Nature of Change"::"Asset Assignment"] THEN
                  BEGIN
                    MiscArticleInformation.Reset();
                    MiscArticleInformation.SETRANGE("Employee No.",Rec."Employee No");
                    IF MiscArticleInformation.FINDSET THEN
                      BEGIN
                        REPEAT
                          MiscArticleInformationCH.INIT;
                          MiscArticleInformationCH.TRANSFERFIELDS(MiscArticleInformation);
                          MiscArticleInformationCH."Change No":=Rec."No.";
                          MiscArticleInformationCH.Action:=MiscArticleInformationCH.Action::Retain;
                          MiscArticleInformationCH.INSERT;
                        UNTIL MiscArticleInformation.NEXT=0;
                      END;
                  END;*/

            end;
        }
        field(3; "Employee No"; Code[20])
        {
            
            TableRelation = IF ("Nature of Change" = CONST("New Contract")) Employee."No." WHERE("Employee Status" = filter(New|Active))
            ELSE
            IF ("Nature of Change" = FILTER(<> "New Contract")) Employee."No." WHERE("Employee Status" = CONST(Active));

            trigger OnValidate()
            begin
                if Employee.Get("Employee No") then begin
                    Rec."Employee Name" := Employee.FullName();
                    Rec."Employee Posting Group" := Employee."Employee Posting Group";
                    Rec.Validate("Current Department", Employee."Global Dimension 2 Code");
                    //if "Nature of Change" in ["Nature of Change"::"Employment Terms"] then begin
                        "Current Grade" := Employee.Grade;
                        "Current Step" := Employee.Pointer;
                        "Current Salary Grade" := Employee.Grade + '.' + Employee.Pointer;
                    //end;
                end else
                    "Employee Name" := '';
                if xRec."Employee No" <> Rec."Employee No" then begin
                    EmployeeQualificationChange.Reset();
                    EmployeeQualificationChange.SetRange("Change No", Rec."No.");
                    if EmployeeQualificationChange.FindSet then
                        EmployeeQualificationChange.DeleteAll;

                    EmployeeWorkHistoryCH.Reset();
                    EmployeeWorkHistoryCH.SetRange("Change No", Rec."No.");
                    if EmployeeWorkHistoryCH.FindSet then
                        EmployeeWorkHistoryCH.DeleteAll;

                    EmployeeDepandantsChange.Reset();
                    EmployeeDepandantsChange.SetRange("Change No", Rec."No.");
                    if EmployeeDepandantsChange.FindSet then
                        EmployeeDepandantsChange.DeleteAll;

                    EmployeeEmergencyContactsC.Reset();
                    EmployeeEmergencyContactsC.SetRange("Change No", Rec."No.");
                    if EmployeeEmergencyContactsC.FindSet then
                        EmployeeEmergencyContactsC.DeleteAll;

                    EmployeeRelativeChange.Reset();
                    EmployeeRelativeChange.SetRange("Change No", Rec."No.");
                    if EmployeeRelativeChange.FindSet then
                        EmployeeRelativeChange.DeleteAll;

                    EmployeeProffesionalBodiesC.Reset();
                    EmployeeProffesionalBodiesC.SetRange("Change No", Rec."No.");
                    if EmployeeProffesionalBodiesC.FindSet then
                        EmployeeProffesionalBodiesC.DeleteAll;

                    MiscArticleInformationCH.Reset();
                    MiscArticleInformationCH.SetRange("Change No", Rec."No.");
                    if MiscArticleInformationCH.FindSet then
                        MiscArticleInformationCH.DeleteAll;

                    EmployeeBioDataChange.Reset();
                    EmployeeBioDataChange.SetRange("Change No.", Rec."No.");
                    if EmployeeBioDataChange.FindFirst() then
                        EmployeeBioDataChange.DeleteAll;

                end;


                if "Nature of Change" in ["Nature of Change"::Qualifications] then begin
                    EmployeeQualification.Reset();
                    EmployeeQualification.SetRange("Employee No.", Rec."Employee No");
                    if EmployeeQualification.FindSet then begin
                        repeat
                            EmployeeQualificationChange.Init;
                            EmployeeQualificationChange.TransferFields(EmployeeQualification);
                            EmployeeQualificationChange."Change No" := Rec."No.";
                            EmployeeQualificationChange.Action := EmployeeQualificationChange.Action::Existing;
                            EmployeeQualificationChange.Insert;
                        until EmployeeQualification.Next = 0;
                    end;
                end;


                if "Nature of Change" in ["Nature of Change"::"Emergency Contacts"] then begin
                    EmployeeEmergencyContacts.Reset();
                    EmployeeEmergencyContacts.SetRange("Employee No.", Rec."Employee No");
                    if EmployeeEmergencyContacts.FindSet then begin
                        repeat
                            EmployeeEmergencyContactsC.Init;
                            EmployeeEmergencyContactsC.TransferFields(EmployeeEmergencyContacts);
                            EmployeeEmergencyContactsC."Change No" := Rec."No.";
                            EmployeeEmergencyContactsC.Action := EmployeeEmergencyContactsC.Action::Retain;
                            EmployeeEmergencyContactsC.Insert;
                        until EmployeeEmergencyContacts.Next = 0;
                    end;
                end;



                if "Nature of Change" in ["Nature of Change"::Beneficiaries] then begin
                    EmployeeBeneficiaries.Reset();
                    EmployeeBeneficiaries.SetRange("Employee No.", Rec."Employee No");
                    if EmployeeBeneficiaries.FindSet then begin
                        repeat
                            EmployeeBeneficiariesChange.Init;
                            EmployeeBeneficiariesChange.TransferFields(EmployeeBeneficiaries);
                            EmployeeBeneficiariesChange."Change No" := Rec."No.";
                            EmployeeBeneficiariesChange.Action := EmployeeBeneficiariesChange.Action::Retain;
                            EmployeeBeneficiariesChange.Insert;
                        until EmployeeBeneficiaries.Next = 0;
                    end;
                end;



                if "Nature of Change" in ["Nature of Change"::"Medical Dependants"] then begin
                    EmployeeDepandants.Reset();
                    EmployeeDepandants.SetRange("Employee No.", Rec."Employee No");
                    if EmployeeDepandants.FindSet then begin
                        repeat
                            EmployeeDepandantsChange.Init;
                            EmployeeDepandantsChange.TransferFields(EmployeeDepandants);
                            EmployeeDepandantsChange."Change No" := Rec."No.";
                            EmployeeDepandantsChange.Action := EmployeeDepandantsChange.Action::Retain;
                            EmployeeDepandantsChange.Insert;
                        until EmployeeDepandants.Next = 0;
                    end;
                end;



                if "Nature of Change" in ["Nature of Change"::"Next Of Kin"] then begin
                    EmployeeRelative.Reset();
                    EmployeeRelative.SetRange("Employee No.", Rec."Employee No");
                    if EmployeeRelative.FindSet then begin
                        repeat
                            EmployeeRelativeChange.Init;
                            EmployeeRelativeChange.TransferFields(EmployeeRelative);
                            EmployeeRelativeChange."Change No" := Rec."No.";
                            EmployeeRelativeChange.Action := EmployeeRelativeChange.Action::Retain;
                            EmployeeRelativeChange.Insert;
                        until EmployeeRelative.Next = 0;
                    end;
                end;



                if "Nature of Change" in ["Nature of Change"::"Proffesional Bodies"] then begin
                    EmployeeProffesionalBodies.Reset();
                    EmployeeProffesionalBodies.SetRange("Employee No.", Rec."Employee No");
                    if EmployeeProffesionalBodies.FindSet then begin
                        repeat
                            EmployeeProffesionalBodiesC.Init;
                            EmployeeProffesionalBodiesC.TransferFields(EmployeeProffesionalBodies);
                            EmployeeProffesionalBodiesC."Change No" := Rec."No.";
                            EmployeeProffesionalBodiesC.Action := EmployeeProffesionalBodiesC.Action::Retain;
                            EmployeeProffesionalBodiesC.Insert;
                        until EmployeeProffesionalBodies.Next = 0;
                    end;
                end;


                if "Nature of Change" in ["Nature of Change"::"Work History"] then begin
                    EmployeeWorkHistory.Reset();
                    EmployeeWorkHistory.SetRange("Employee No.", Rec."Employee No");
                    if EmployeeWorkHistory.FindSet then begin
                        repeat
                            EmployeeWorkHistoryCH.Init;
                            EmployeeWorkHistoryCH.TransferFields(EmployeeWorkHistory);
                            EmployeeWorkHistoryCH."Change No" := Rec."No.";
                            EmployeeWorkHistoryCH.Action := EmployeeWorkHistoryCH.Action::Existing;
                            EmployeeWorkHistoryCH.Insert;
                        until EmployeeWorkHistory.Next = 0;
                    end;
                end;


                /*IF "Nature of Change" IN ["Nature of Change"::"Asset Assignment"] THEN
                  BEGIN
                    MiscArticleInformation.Reset();
                    MiscArticleInformation.SETRANGE("Employee No.",Rec."Employee No");
                    IF MiscArticleInformation.FINDSET THEN
                      BEGIN
                        REPEAT
                          MiscArticleInformationCH.INIT;
                          MiscArticleInformationCH.TRANSFERFIELDS(MiscArticleInformation);
                          MiscArticleInformationCH."Change No":=Rec."No.";
                          MiscArticleInformationCH.Action:=MiscArticleInformationCH.Action::Retain;
                          MiscArticleInformationCH.INSERT;
                        UNTIL MiscArticleInformation.NEXT=0;
                      END;
                  END;*/


                if "Nature of Change" in ["Nature of Change"::"New Contract"] then begin
                    if Employee.Get("Employee No") then begin
                        Employee.TestField(Grade);
                        Employee.TestField(Pointer);
                        Employee.TestField("Manager No.");
                      //  Employee.TestField("Global Dimension 1 Code");
                        //Employee.TESTFIELD("Job Title");
                    end;
                end;

                if "Nature of Change" in ["Nature of Change"::"Bio Data"] then begin
                    if Employee.Get("Employee No") then begin
                        EmployeeBioDataChange.Init;
                        EmployeeBioDataChange."Line No." := EmployeeBioDataChange.Count + 1;
                        EmployeeBioDataChange."Employee No." := Employee."No.";
                        EmployeeBioDataChange."Phone Number" := Employee."Phone No.";
                        EmployeeBioDataChange."Change No." := Rec."No.";
                        EmployeeBioDataChange."Passport No" := Employee."Passport Number";
                        EmployeeBioDataChange."Personal E-mail" := Employee."Personal E-mail";
                        EmployeeBioDataChange.Status := EmployeeBioDataChange.Status::Current;
                        EmployeeBioDataChange.Insert;
                    end;
                end;

                if "Nature of Change" in ["Nature of Change"::"Contract Renewal", "Nature of Change"::"Employment Terms"] then begin

                    EmployeeChangeRequest.Reset();
                    EmployeeChangeRequest.SetRange("Nature of Change", EmployeeChangeRequest."Nature of Change"::"Contract Renewal");
                    EmployeeChangeRequest.SetFilter("Approval Status", '%1|%2', EmployeeChangeRequest."Approval Status"::"Pending Approval", EmployeeChangeRequest."Approval Status"::New);
                    EmployeeChangeRequest.SetRange("Employee No", "Employee No");
                    if EmployeeChangeRequest.FindFirst() then
                        Error('There is a COC underway for this employee: COC No %1', EmployeeChangeRequest."No.");

                    if Employee.Get("Employee No") then begin
                        "Employee Name" := Employee.FullName();
                    end;


                    if Rec."Employee No" <> xRec."Employee No" then begin
                        ContractChangeLines.Reset();
                        ContractChangeLines.SetRange("Change No", Rec."No.");
                        if ContractChangeLines.FindSet then
                            ContractChangeLines.DeleteAll;
                    end;

                    EmployeeContractDetails.Reset();
                    EmployeeContractDetails.SetRange("Employee No", Rec."Employee No");
                    EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Active);
                    if EmployeeContractDetails.FindFirst() then begin
                        ContractChangeLines.Init;
                        ContractChangeLines.TransferFields(EmployeeContractDetails);
                        Employee.Get("Employee No");
                        ContractChangeLines.Pointer := Employee.Pointer;
                        ContractChangeLines."Change No" := "No.";
                        ContractChangeLines.Department := Employee."Global Dimension 1 Code";
                        ContractChangeLines.Status := ContractChangeLines.Status::Current;
                        ContractChangeLines.Insert;
                    end else begin
                        EmployeeContractDetails.Reset();
                        EmployeeContractDetails.SetRange("Employee No", Rec."Employee No");
                        EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Inactive);
                        EmployeeContractDetails.SetCurrentKey("Contract End Date");
                        EmployeeContractDetails.SetAscending("Contract End Date", true);
                        if EmployeeContractDetails.FindLast then begin
                            ContractChangeLines.Init;
                            ContractChangeLines.TransferFields(EmployeeContractDetails);
                            Employee.Get("Employee No");
                            ContractChangeLines.Pointer := Employee.Pointer;
                            ContractChangeLines."Change No" := "No.";
                            ContractChangeLines.Status := ContractChangeLines.Status::Current;
                            ContractChangeLines.Department := Employee."Global Dimension 1 Code";
                            ContractChangeLines.Insert;
                        end;
                    end;
                end;


                if "Nature of Change" in ["Nature of Change"::"Contract Change Condition"] then begin
                    if Employee.Get("Employee No") then begin
                        "Employee Name" := Employee.FullName();
                    end;


                    if Rec."Employee No" <> xRec."Employee No" then begin
                        ContractChangeLines.Reset();
                        ContractChangeLines.SetRange("Change No", Rec."No.");
                        if ContractChangeLines.FindSet then
                            ContractChangeLines.DeleteAll;
                    end;

                    EmployeeContractDetails.Reset();
                    EmployeeContractDetails.SetRange("Employee No", Rec."Employee No");
                    EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Active);
                    if EmployeeContractDetails.FindFirst() then begin
                        ContractChangeLines.Init;
                        ContractChangeLines.TransferFields(EmployeeContractDetails);
                        Employee.Get("Employee No");
                        ContractChangeLines.Pointer := Employee.Pointer;
                        ContractChangeLines.Department := Employee."Global Dimension 1 Code";
                        ContractChangeLines."Change No" := "No.";
                        ContractChangeLines.Status := ContractChangeLines.Status::Current;
                        ContractChangeLines.Insert;

                        ContractChangeLines.Init;
                        ContractChangeLines.TransferFields(EmployeeContractDetails);
                        Employee.Get("Employee No");
                        ContractChangeLines.Grade := Employee.Grade;
                        ContractChangeLines.Pointer := Employee.Pointer;
                        ContractChangeLines.Department := Employee."Global Dimension 1 Code";
                        ContractChangeLines."Change No" := "No.";
                        ContractChangeLines.Status := ContractChangeLines.Status::New;
                        ContractChangeLines2.Reset();
                        if ContractChangeLines2.FindLast then
                            GeneratedLineNo := ContractChangeLines2.Count + 1
                        else
                            GeneratedLineNo := 1;
                        ContractChangeLines."Line No" := GeneratedLineNo;
                        ContractChangeLines.Insert;

                        EmployeeDonors.Reset();
                        EmployeeDonors.SetRange("Employee No", Rec."Employee No");
                        EmployeeDonors.SetRange("Contract Code", EmployeeContractDetails."Contract Code");
                        EmployeeDonors.SetRange("Contract Line No", EmployeeContractDetails."Line No");
                        if EmployeeDonors.FindSet then begin
                            repeat
                                NewEmployeeDonors.Reset();
                                NewEmployeeDonors.TransferFields(EmployeeDonors);
                                NewEmployeeDonors."Contract Line No" := GeneratedLineNo;
                                NewEmployeeDonors."Change No" := Rec."No.";
                                NewEmployeeDonors.Insert;
                            until EmployeeDonors.Next = 0;
                        end;
                    end;
                end;

            end;
        }
        field(4; "Employee Name"; Text[100])
        {
            
        }
        field(5; "Current Grade"; Code[10])
        {
            
            Editable = false;
            TableRelation = "Employee Payroll Scales".Scale;
        }
        field(6; "New Grade"; Code[10])
        {
            
            TableRelation = "Employee Payroll Scales".Scale;
        }
        field(7; "Current Contract"; Code[20])
        {
            
            Editable = false;
        }
        field(8; "New Contract"; Code[20])
        {
            
        }
        field(9; "Current Location"; Code[20])
        {
            
            Editable = false;
            TableRelation = Location.Code;
        }
        field(10; "New Location"; Code[20])
        {
            
            TableRelation = Location.Code;
        }
        field(11; "Current Department"; Code[20])
        {
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
            trigger OnValidate()
            var
            DimensionValue: Record "Dimension Value";
            begin
                if DimensionValue.Get('DEPARTMENT', "Current Department") then begin
                    "Current Department Name" := DimensionValue.Name;
                end else begin
                    "Current Department Name" := '';
                end;
            end;
        }
        field(12; "Current Basic Pay"; Decimal)
        {
            
            Editable = false;
        }
        field(13; "New Basic Pay"; Decimal)
        {
            
        }
        field(14; Status; Option)
        {
            
            OptionCaption = 'New,Executed';
            OptionMembers = New,Executed;
        }
        field(15; "Created By"; Code[70])
        {
            
        }
        field(16; "Created On"; Date)
        {
            
        }
        field(17; "No. Series"; Code[20])
        {
            
        }
        field(18; "New Department"; Code[20])
        {
            
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
            trigger OnValidate()
            var
            DimensionValue: Record "Dimension Value";
            begin
                if DimensionValue.Get('DEPARTMENT', "New Department") then begin
                    "New Department Name" := DimensionValue.Name;
                end else begin
                    "New Department Name" := '';
                end;
            end;
        }
        field(19; "Current Project"; Code[20])
        {
            
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(20; "New Project"; Code[20])
        {
            
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(21; "Current Job"; Code[20])
        {
            
            Editable = false;
            TableRelation = "HR Jobs"."Job ID";
        }
        field(22; "New Job"; Code[20])
        {
            
            TableRelation = "HR Jobs"."Job ID";
        }
        field(23; "Approval Status"; Option)
        {
            
            OptionCaption = 'New,Pending Approval,Approved,Rejected';
            OptionMembers = New,"Pending Approval",Approved,Rejected;
        }
        field(24; "Approval Entries"; Integer)
        {
            CalcFormula = Count("Approval Entry" WHERE("Document No." = FIELD("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(25; "Current Step"; Code[20])
        {
            
            Editable = false;
            TableRelation = "Salary Scale Pointers".Step WHERE(Scale = FIELD("New Grade"));
        }
        field(26; "New Step"; Code[20])
        {
            
            TableRelation = "Salary Scale Pointers".Step WHERE(Scale = FIELD("New Grade"));

            trigger OnValidate()
            begin
                "New Salary Grade" := "New Grade" + '.' + "New Step";
                ContractChangeLines.Reset();
                ContractChangeLines.SetRange("Change No", "No.");
                if ContractChangeLines.FindFirst() then begin
                    if SalaryScalePointers.Get("New Grade", "New Step") then begin
                        ContractChangeLines."New Salary" := SalaryScalePointers."Basic Pay";
                        ContractChangeLines.Modify(true);
                    end;
                end;
            end;
        }
        field(27; "New Salary Grade"; Code[10])
        {
            
            Editable = false;
        }
        field(28; "Current Salary Grade"; Code[10])
        {
            
            Editable = false;
        }
        field(29; "Last Modified By"; Code[70])
        {
            
        }
        field(30; "Last Date Modified"; DateTime)
        {
            
        }
        field(31; "Approval Date"; Date)
        {
            
        }
        field(32; "Current Approver"; Text[100])
        {
            CalcFormula = Lookup("Approval Entry"."Approver Name" WHERE("Document No." = FIELD("No."),
                                                                         Status = CONST(Open)));
            FieldClass = FlowField;
        }
        field(33;"Effective Date"; Date)
        {
            
            // trigger OnValidate()
            // begin
            //     if "Effective Date" < Today then
            //         Error('Effective date cannot be less than today.');
            // end;
        }
        field(34;"Employee Posting Group"; Code[20])
        {
            TableRelation = "Employee Posting Group".Code;
        }
        field(35;"Current Department Name"; Text[100])
        {
        }
        field(36;"New Department Name"; Text[100])
        {
        }
      
    }

    keys
    {
        key(Key1; "No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if Rec."No." = '' then begin
            HumanResourcesSetup.Get();
            HumanResourcesSetup.TestField("Change Request Nos.");
            Rec."No." := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Change Request Nos.", Today, true);
            Rec."No. Series" := HumanResourcesSetup."Change Request Nos.";
        end;

        Rec."Created On" := Today;
        if not IanSoftFactory.IanIsWebServiceUser(UserId) then
            Rec."Created By" := UserId;

        if Rec."Nature of Change" in ["Nature of Change"::Qualifications] then
            if UserSetup.Get(UserId) then
                Rec.Validate(Rec."Employee No", UserSetup."Employee No.");
    end;

    trigger OnModify()
    begin
        "Last Modified By" := UserId;
        "Last Date Modified" := CreateDateTime(Today, Time);
        ;
    end;

    var
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        UserSetup: Record "User Setup";
        Employee: Record Employee;
        PayrollSalaryCard: Record "Payroll Salary Card";
        ContractChangeLines: Record "Contract Change Lines";
        EmployeeContractDetails: Record "Employee Contract Details";
        EmployeeQualification: Record "Employee Qualification";
        EmployeeQualificationChange: Record "Employee Qualification Change";
        EmployeeRelative: Record "Employee Relative";
        EmployeeRelativeChange: Record "Employee Relative Change";
        EmployeeEmergencyContacts: Record "Employee Emergency Contacts";
        EmployeeEmergencyContactsC: Record "Employee Emergency Contacts C";
        EmployeeProffesionalBodies: Record "Employee Proffesional Bodies";
        EmployeeProffesionalBodiesC: Record "Employee Proffesional Bodies C";
        EmployeeDepandants: Record "Employee Depandants";
        EmployeeDepandantsChange: Record "Employee Depandants Change";
        EmployeeWorkHistory: Record "Employee Work History";
        EmployeeWorkHistoryCH: Record "Employee Work History CH";
        EmployeeBeneficiaries: Record "Employee Beneficiaries";
        EmployeeBeneficiariesChange: Record "Employee Beneficiaries Change";
        MiscArticleInformationCH: Record "Misc. Article Information CH";
        MiscArticleInformation: Record "Misc. Article Information";
        SalaryScalePointers: Record "Salary Scale Pointers";
        IanSoftFactory: Codeunit IanSoftFactory;
        EmployeeChangeRequest: Record "Employee Change Request";
        EmployeeBioDataChange: Record "Employee Bio Data Change";
        ContractChangeLines2: Record "Contract Change Lines";
        EmployeeDonors: Record "Employee Donors";
        NewEmployeeDonors: Record "New Employee Donors";
        GeneratedLineNo: Integer;
        ApprovalEntry: Record "Approval Entry";

    //[Scope('Personalization')]
    procedure ApprovalDetails() Details: Text
    var
        JobApplicantQualification: Record "Job Applicant Qualification";
        QualificationString: Integer;
    begin

        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Document No.", Rec."No.");
        ApprovalEntry.SetCurrentKey("Sequence No.");
        ApprovalEntry.SetAscending("Sequence No.", true);
        ApprovalEntry.SetFilter(Status, '%1|%2|%3', ApprovalEntry.Status::Open, ApprovalEntry.Status::Created, ApprovalEntry.Status::Approved);
        if ApprovalEntry.FindFirst() then begin
            Details := '';
            repeat
                Details += Format(ApprovalEntry."Sequence No.") + ' : ' + Format(ApprovalEntry."Approver Name") + ':' + Format(ApprovalEntry.Status) + '& ';
                if Details <> '' then
                    Details := DelStr(Details, StrLen(Details) - 1, 1);
            until ApprovalEntry.Next = 0;
        end else
            Details := 'No Approvers Found'
    end;
}

