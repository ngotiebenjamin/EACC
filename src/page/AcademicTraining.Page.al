page 52203425 "Academic Training"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Academic Training";
    PromotedActionCategories = 'New,Process,Report,Grants,Cost,Import,Notify';

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Group No"; Rec."Group No")
                {
                    Applicationarea = all;
                }
                field(Trainer; Rec.Trainer)
                {
                    Applicationarea = all;
                }
                field(Institution;Rec.Institution)
                {
                    Applicationarea = all;
                }
                field("Training Title";Rec."Training Title")
                {
                    ApplicationArea = All;
                }
                field("Nature of training"; Rec."Nature of training")
                {
                    Visible = false;
                    Applicationarea = all;
                }
                field("Training Type"; Rec."Training Type")
                {
                    Applicationarea = all;
                }
                field("Training Type Name"; Rec."Training Type Name")
                {
                    Applicationarea = all;
                }
                field("Training Category"; Rec."Training Category")
                {
                    Applicationarea = all;
                }
                field("Training Category Name"; Rec."Training Category Name")
                {
                    Applicationarea = all;
                }
                field("Training Source";Rec."Training Source")
                {
                    Applicationarea = all;
                }
                field("Training Need Category"; Rec."Training Need Category")
                {
                    Applicationarea = all;
                }
                field("Training Need Category Name"; Rec."Need Category Description")
                {
                    Applicationarea = all;
                }
                field("Training Need"; Rec."Training Need")
                {
                    Applicationarea = all;
                }
                field("Training Need Description"; Rec."Training Need Description")
                {
                    Applicationarea = all;
                }
                field("Expected Start Date"; Rec."Expected Start Date")
                {
                    Applicationarea = all;
                }
                field("Expected End Date"; Rec."Expected End Date")
                {
                    Applicationarea = all;
                }
                field(Venue; Rec.Venue)
                {
                    Applicationarea = all;
                }
                field("Training Calender"; Rec."Training Calender")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field(Department;Rec.Department)
                {
                    Applicationarea = all;
                }
                field("Approved Cost"; Rec."Approved Cost")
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
            action("Export Template")
            {
                ApplicationArea = all;
                Image = Excel;
                Promoted = true;
                PromotedCategory = Category6;
                PromotedIsBig = true;
                trigger OnAction()
                var
                TrainingManagement: Codeunit "Hr Training Management";
                begin
                    TrainingManagement.ExportTrainingTemplate();
                end;
            }
            action("Import from Template")
            {
                ApplicationArea = all;
                Image = Excel;
                Promoted = true;
                PromotedCategory = Category6;
                PromotedIsBig = true;
                trigger OnAction()
                var
                TrainingManagement: Codeunit "Hr Training Management";
                ConfirmManagement: Codeunit "Confirm Management";
                begin
                    ;
                    if GuiAllowed then
                        if ConfirmManagement.GetResponseOrDefault('Are you sure to import the data in your excel sheet? Please confirm the accuracy of the data before proceeding', false) then begin
                            if TrainingManagement.ImportAcademicTraining() then
                            Message('Imported Sucessfully');
                        end else
                            exit;
                    CurrPage.Update();
                end;
            }
            action("Import Approved Employees")
            {
                ApplicationArea = all;
                Image = Excel;
                Promoted = true;
                PromotedCategory = Category6;
                PromotedIsBig = true;
                RunObject = XMLport "Import Academic Trainings";
            }
            action(Apply)
            {
                Image = Apply;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                ApplicationArea = all;
                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to apply') then
                        exit;

                    Message('Training no %1 has been generated ', HrTrainingManagement.IanMakeTrainingApplicationFromAcademic(Rec."Group No", Rec."Employee No"));
                end;
            }
            action("Cost BreakDowm")
            {
                Image = CompareCost;
                Promoted = true;
                PromotedCategory = Category5;
                PromotedIsBig = true;
                ApplicationArea = all;
                RunObject = Page "Staging Cost Breakdown";
                RunPageLink = "Application No" = FIELD("Group No"),
                              "Employee No" = FIELD("Employee No");
            }
            action(Grants)
            {
                Image = CompareCost;
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = Page "Training Staging Grants";
                RunPageLink = "Application No" = FIELD("Group No"),
                              "Employee No" = FIELD("Employee No");
            }
            action("Send Notification")
            {
                Image = SendMail;
                Promoted = true;
                PromotedCategory = Category7;
                PromotedIsBig = true;
                ApplicationArea = all;
                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to send email to the loaded users?') then
                        exit;

                    AcademicTraining.Reset();
                    AcademicTraining.SetRange(Status, AcademicTraining.Status::New);
                    if AcademicTraining.FindSet then begin
                        ProgressWindow.Open('Sending Email to : #######1###########');
                        Clear(Recipient);
                        repeat
                            ProgressWindow.Update(1, AcademicTraining."Employee Name");
                            Employee.Get(AcademicTraining."Employee No");
                            recipient.Add(Employee."Company E-Mail");
                            Subject := 'Approved CPD Training';
                            Body := 'Dear ' + Employee."First Name" +
                                  '<br><br>Your training need of ' + AcademicTraining."Training Need" +
                                  ' has been approved by the CPD committtee.' +
                                  '<br><br>Kindly log in to the ESS and apply' +
                                  '<br>Regards<br>Human Resources';
                            IanSoftFactory.IanSendEmailWithoutAttachement(recipient, Subject, Body);
                        until AcademicTraining.Next = 0;
                        ProgressWindow.Close;
                    end;
                    Message('Done');
                end;
            }
        }
    }

    var
        HrTrainingManagement: Codeunit "Hr Training Management";
        IanSoftFactory: Codeunit IanSoftFactory;
        AcademicTraining: Record "Academic Training";
        SenderName: Text;
        SenderAddress: Text;
        recipient: list of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        ProgressWindow: Dialog;
}

