codeunit 52203511 "HR Notification Handler"
{
    trigger OnRun()
    begin

    end;

    var
        myInt: Integer;

    procedure SendAppraisalSubmissionNotification(AppraisalNo: Code[20]; AppraiseeName: Text; AppraisalPeriod: Text; ApproverName: Text; AppraiseeEmail: Text; AppraisalURL: Text)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        Recipients: List of [Text];
    begin
        // Set up email recipients
        Recipients.Add(AppraiseeEmail);

        // Create email subject with dynamic values
        Subject := StrSubstNo('Annual Appraisal No. %1 has been submitted', AppraisalNo);

        // Create email body with dynamic values
        Body := StrSubstNo(
            'Hello %1,<br><br>' +
            'Your annual appraisal (Ref No. %2) for the %3 period has been successfully submitted and is now pending approval from %4.<br><br>' +
            'You will receive a notification once your approver reviews and takes action on your request.<br><br>' +
            'To view your full annual appraisal card/form, click on the link below.<br><br>' +
            '<a href="%5" style="background-color: White; border: none; color: #1313b4ff; padding: 10px 20px; text-align: center; text-decoration: none; display: inline-block; font-size: 16px; margin: 4px 2px; cursor: pointer;">View Annual Appraisal</a><br><br>' +
            'Thank you,<br>' +
            'HRCentral',
            AppraiseeName, AppraisalNo, AppraisalPeriod, ApproverName, AppraisalURL);

        // Create and send email
        EmailMessage.Create(Recipients, Subject, Body, true);

        // Optionally add CC or BCC recipients if needed
        // EmailMessage.AddCC('hr@company.com');

        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error('Failed to send appraisal submission notification');
    end;

    procedure SendAppraisalApprovalRequestNotification(AppraisalNo: Code[20]; ApproverName: Text; AppraisalPeriod: Text; AppraiseeName: Text; ApproverEmail: Text; AppraisalURL: Text)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        Recipients: List of [Text];
    begin
        // Set up email recipients
        Recipients.Add(ApproverEmail);

        // Create email subject with dynamic values
        Subject := StrSubstNo('Annual Appraisal No. %1 requires your approval', AppraisalNo);

        // Create email body with dynamic values
        Body := StrSubstNo(
            'Hello %1,<br><br>' +
            'You have a pending annual appraisal application (Ref No. %2) for the %3 period from %4 awaiting your approval.<br><br>' +
            'Your action is required to either approve or decline this request.<br><br>' +
            'Please review and respond to this request by clicking the link below:<br><br>' +
            '<a href="%5" style="background-color: White; border: none; color: #1313b4ff; padding: 10px 20px; text-align: center; text-decoration: none; display: inline-block; font-size: 16px; margin: 4px 2px; cursor: pointer;">Review Annual Appraisal</a><br><br>' +
            'Thank you,<br>' +
            'HRCentral',
            ApproverName, AppraisalNo, AppraisalPeriod, AppraiseeName, AppraisalURL);

        // Create and send email
        EmailMessage.Create(Recipients, Subject, Body, true);

        // Optionally add CC or BCC recipients if needed
        // EmailMessage.AddCC('hr@company.com');
        // EmailMessage.AddBCC('appraisal.tracking@company.com');

        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error('Failed to send appraisal approval request notification');
    end;

    procedure SendAppraisalApprovedNotification(
    AppraisalNo: Code[20];
    AppraiseeName: Text;
    AppraisalPeriod: Text;
    ApproverName: Text;
    AppraisalComments: Text;
    AppraiseeEmail: Text;
    AppraisalURL: Text)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        Recipients: List of [Text];
    begin
        // Set up email recipients
        Recipients.Add(AppraiseeEmail);

        // Create email subject with dynamic values
        Subject := StrSubstNo('Annual Appraisal No. %1 has been approved', AppraisalNo);

        // Create email body with dynamic values
        Body := StrSubstNo(
            'Hello %1,<br><br>' +
            'Your annual appraisal (Ref No. %2) for the %3 period has been approved by %4.<br><br>' +
            '<strong>Comments:</strong> %5<br><br>' +
            'To view your full annual targets card/form, click on the link below:<br><br>' +
            '<a href="%6" style="background-color: White; border: none; color: #1313b4ff; padding: 10px 20px; text-align: center; text-decoration: none; display: inline-block; font-size: 16px; margin: 4px 2px; cursor: pointer;">View Approved Appraisal</a><br><br>' +
            'Thank you,<br>' +
            'HRCentral',
            AppraiseeName,
            AppraisalNo,
            AppraisalPeriod,
            ApproverName,
            AppraisalComments,
            AppraisalURL);

        // Create and send email
        EmailMessage.Create(Recipients, Subject, Body, true);

        // Optionally add CC recipients (e.g., HR or manager)
        // EmailMessage.AddCC('hr@company.com');
        // EmailMessage.AddBCC('appraisal.archive@company.com');

        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error('Failed to send appraisal approved notification');
    end;

    procedure SendAppraisalDeclinedNotification(
    AppraisalNo: Code[20];
    AppraiseeName: Text;
    AppraisalPeriod: Text;
    ApproverName: Text;
    DeclineComments: Text;
    AppraiseeEmail: Text;
    AppraisalURL: Text)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        Recipients: List of [Text];
    begin
        // Set up email recipients
        Recipients.Add(AppraiseeEmail);

        // Create email subject with dynamic values
        Subject := StrSubstNo('Annual Appraisal No. %1 has been declined', AppraisalNo);

        // Create email body with dynamic values
        Body := StrSubstNo(
            'Hello %1,<br><br>' +
            'Your Annual Appraisal (Ref No. %2) for the %3 period has been declined by %4 with the following comments:<br><br>' +
            '<strong>Comments:</strong> %5<br><br>' +
            'To view your full appraisal card/form, click the link below:<br><br>' +
            '<a href="%6" style="background-color: White; border: none; color: #1313b4ff; padding: 10px 20px; text-align: center; text-decoration: none; display: inline-block; font-size: 16px; margin: 4px 2px; cursor: pointer;">View Declined Appraisal</a><br><br>' +
            'Thank you,<br>' +
            'HRCentral',
            AppraiseeName,
            AppraisalNo,
            AppraisalPeriod,
            ApproverName,
            DeclineComments,
            AppraisalURL);

        // Create and send email
        EmailMessage.Create(Recipients, Subject, Body, true);

        // Optionally add CC recipients (HR or manager)
        // EmailMessage.AddCC(GetHRContactEmail());
        // EmailMessage.AddBCC('appraisal.tracking@company.com');

        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error('Failed to send appraisal declined notification');
    end;

    procedure SendTargetsSubmissionNotification(
    TargetsNo: Code[20];
    AppraiseeName: Text;
    TargetsPeriod: Text;
    ApproverName: Text;
    AppraiseeEmail: Text;
    TargetsURL: Text)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        Recipients: List of [Text];
    begin
        // Validate email parameters
        if AppraiseeEmail = '' then
            Error('Employee email address is required');

        // Set up email recipients
        Recipients.Add(AppraiseeEmail);

        // Create email subject with dynamic values
        Subject := StrSubstNo('Annual Targets No. %1 has been submitted', TargetsNo);

        // Create email body with dynamic values
        Body := StrSubstNo(
            'Hello %1,<br><br>' +
            'Your annual targets (Ref No. %2) for the %3 period has been successfully submitted and is now pending approval from %4.<br><br>' +
            'You will receive a notification once your approver reviews and takes action on your request.<br><br>' +
            'To view your full annual targets card/form, click on the link below:<br><br>' +
            '<a href="%5" style="background-color: White; border: none; color: #1313b4ff; padding: 10px 20px; text-align: center; text-decoration: none; display: inline-block; font-size: 16px; margin: 4px 2px; cursor: pointer;">View Declined Appraisal</a><br><br>' +
            '%5<br><br>' +
            'Thank you,<br>' +
            'HRCentral',
            AppraiseeName,
            TargetsNo,
            TargetsPeriod,
            ApproverName,
            TargetsURL);

        // Create and send email
        EmailMessage.Create(Recipients, Subject, Body, true);

        // Optionally add CC to HR or manager
        // EmailMessage.AddCC('targets.team@company.com');

        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error('Failed to send targets submission notification to %1', AppraiseeEmail);
    end;

    procedure SendTargetsApprovalRequest(
    TargetsNo: Code[20];
    ApproverName: Text;
    TargetsPeriod: Text;
    AppraiseeName: Text;
    ApproverEmail: Text;
    TargetsURL: Text;
    DueDate: Date)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        Recipients: List of [Text];
        DueDateText: Text;
    begin
        // Validate email parameters
        if ApproverEmail = '' then
            Error('Approver email address is required');

        // Format due date if provided
        if DueDate <> 0D then
            DueDateText := StrSubstNo('Please respond by %1.', Format(DueDate, 0, '<Day,2>.<Month,2>.<Year4>'))
        else
            DueDateText := '';

        // Set up email recipients
        Recipients.Add(ApproverEmail);

        // Create email subject with dynamic values
        Subject := StrSubstNo('Annual Targets No. %1 requires your approval', TargetsNo);

        // Create email body with dynamic values
        Body := StrSubstNo(
            'Hello %1,<br><br>' +
            'You have a pending annual targets application (Ref No. %2) for the %3 period from %4 awaiting your approval.<br><br>' +
            'Your action is required to either approve or decline this request.<br>' +
            'Please review and respond to this request by clicking the link below:<br><br>' +
            '%5<br><br>' +
            '<div style="margin-bottom: 16px;">' +
            '<a href="%6" style="background-color: White; border: none; color: #1313b4ff; padding: 12px 24px; text-align: center; text-decoration: none; display: inline-block; font-size: 16px; margin: 4px 2px; cursor: pointer; border-radius: 4px; font-weight: bold;">Review Annual Targets</a>' +
            'Thank you,<br>' +
            '<strong>HRCentral</strong>',
            ApproverName,
            TargetsNo,
            TargetsPeriod,
            AppraiseeName,
            TargetsURL);

        // Create and send email
        EmailMessage.Create(Recipients, Subject, Body, true);

        // Optionally add CC to HR or manager
        // EmailMessage.AddCC('targets.coordinator@company.com');

        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error('Failed to send targets approval request to %1', ApproverEmail);
    end;

    procedure SendTargetsApprovedNotification(
    TargetsNo: Code[20];
    AppraiseeName: Text;
    TargetsPeriod: Text;
    ApproverName: Text;
    ApprovalComments: Text;
    AppraiseeEmail: Text;
    TargetsURL: Text)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        Recipients: List of [Text];
    begin
        // Set up email recipients
        Recipients.Add(AppraiseeEmail);

        // Create email subject
        Subject := StrSubstNo('Annual Targets No. %1 has been approved', TargetsNo);

        // Create email body
        Body := StrSubstNo(
            'Hello %1,<br><br>' +
            'Your annual targets (Ref No. %2) for the %3 period has been approved by %4.<br><br>' +
            'Comments: %5<br><br>' +
            'To view your full annual targets card/form, click on the link below:<br><br>' +
            '<a href="%6" style="background-color: White; border: none; color: #1313b4ff; padding: 10px 20px; text-align: center; text-decoration: none; display: inline-block; font-size: 16px; margin: 4px 2px; cursor: pointer;">View Approved Targets</a><br><br>' +
            'Thank you,<br>' +
            'HRCentral',
            AppraiseeName,
            TargetsNo,
            TargetsPeriod,
            ApproverName,
            ApprovalComments,
            TargetsURL);

        // Create and send email
        EmailMessage.Create(Recipients, Subject, Body, true);

        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error('Failed to send targets approved notification');
    end;

    procedure SendTargetsDeclinedNotification(
    TargetsNo: Code[20];
    AppraiseeName: Text;
    TargetsPeriod: Text;
    ApproverName: Text;
    DeclineComments: Text;
    AppraiseeEmail: Text;
    TargetsURL: Text)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        Recipients: List of [Text];
    begin
        // Set up email recipients
        Recipients.Add(AppraiseeEmail);

        // Create email subject
        Subject := StrSubstNo('Annual Targets No. %1 has been declined', TargetsNo);

        // Create email body
        Body := StrSubstNo(
            'Hello %1,<br><br>' +
            'Your Annual Targets (Ref No. %2) for the %3 period has been declined by %4 with the following comments:<br><br>' +
            'Comments: %5<br><br>' +
            'To view your full annual targets card/form, click on the link below:<br><br>' +
            '<a href="%6" style="background-color: White; border: none; color: #1313b4ff; padding: 10px 20px; text-align: center; text-decoration: none; display: inline-block; font-size: 16px; margin: 4px 2px; cursor: pointer;">View Declined Targets</a><br><br>' +
            'Thank you,<br>' +
            'HRCentral',
            AppraiseeName,
            TargetsNo,
            TargetsPeriod,
            ApproverName,
            DeclineComments,
            TargetsURL);

        // Create and send email
        EmailMessage.Create(Recipients, Subject, Body, true);

        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error('Failed to send targets declined notification');
    end;

    procedure SendTrainingEvalSubmissionNotification(
    TrainingEvalNo: Code[20];
    ApplicantName: Text;
    ApproverName: Text;
    ApplicantEmail: Text;
    TrainingEvalURL: Text)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        Recipients: List of [Text];
    begin
        // Set up email recipients
        Recipients.Add(ApplicantEmail);

        // Create email subject
        Subject := StrSubstNo('Training Evaluation No. %1 has been submitted', TrainingEvalNo);

        // Create email body
        Body := StrSubstNo(
            'Hello %1,<br><br>' +
            'Your training evaluation (Ref No. %2) has been successfully submitted and is now pending review from %3.<br><br>' +
            'You will receive a notification once the reviewer takes action on your request.<br><br>' +
            'To view your full training evaluation card/form, click on the link below:<br><br>' +
            '<a href="%4" style="background-color: White; border: none; color: #1313b4ff; padding: 10px 20px; text-align: center; text-decoration: none; display: inline-block; font-size: 16px; margin: 4px 2px; cursor: pointer;">View Training Evaluation</a><br><br>' +
            'Thank you,<br>' +
            'HRCentral',
            ApplicantName,
            TrainingEvalNo,
            ApproverName,
            TrainingEvalURL);

        // Create and send email
        EmailMessage.Create(Recipients, Subject, Body, true);

        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error('Failed to send training evaluation submission notification');
    end;

    procedure SendTrainingEvalApprovalRequest(
    TrainingEvalNo: Code[20];
    ApproverName: Text;
    ApplicantName: Text;
    ApproverEmail: Text;
    TrainingEvalURL: Text)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        Recipients: List of [Text];
    begin
        // Set up email recipients
        Recipients.Add(ApproverEmail);

        // Create email subject
        Subject := StrSubstNo('Training Evaluation No. %1 requires your approval', TrainingEvalNo);

        // Create email body
        Body := StrSubstNo(
            'Hello %1,<br><br>' +
            'You have a pending training evaluation with (Ref No. %2) from %3 awaiting your approval.<br><br>' +
            'Your action is required to either approve or decline this request.<br><br>' +
            'Please review and respond to this request by clicking the link below:<br><br>' +
            '<a href="%4" style="background-color: White; border: none; color: #1313b4ff; padding: 10px 20px; text-align: center; text-decoration: none; display: inline-block; font-size: 16px; margin: 4px 2px; cursor: pointer;">Review Training Evaluation</a><br><br>' +
            'Thank you,<br>' +
            'HRCentral',
            ApproverName,
            TrainingEvalNo,
            ApplicantName,
            TrainingEvalURL);

        // Create and send email
        EmailMessage.Create(Recipients, Subject, Body, true);

        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error('Failed to send training evaluation approval request');
    end;

    procedure SendTrainingEvalDeclinedNotification(
    TrainingEvalNo: Code[20];
    ApplicantName: Text;
    ApproverName: Text;
    ApplicantEmail: Text;
    TrainingEvalURL: Text)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        Recipients: List of [Text];
    begin
        // Set up email recipients
        Recipients.Add(ApplicantEmail);

        // Create email subject
        Subject := StrSubstNo('Training evaluation No. %1 has been declined', TrainingEvalNo);

        // Create email body
        Body := StrSubstNo(
            'Hello %1,<br><br>' +
            'Your training evaluation (Ref No. %2) has been declined by %3.<br><br>' +
            'To view your full training application card/form, click on the link below:<br><br>' +
            '<a href="%4" style="background-color: White; border: none; color: #1313b4ff; padding: 10px 20px; text-align: center; text-decoration: none; display: inline-block; font-size: 16px; margin: 4px 2px; cursor: pointer;">View Training Evaluation</a><br><br>' +
            'Thank you,<br>' +
            'HRCentral',
            ApplicantName,
            TrainingEvalNo,
            ApproverName,
            TrainingEvalURL);

        // Create and send email
        EmailMessage.Create(Recipients, Subject, Body, true);

        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error('Failed to send training evaluation declined notification');
    end;

    procedure SendLeaveApplicationSubmittedNotification(
    LeaveReference: Code[20];
    ApplicantName: Text;
    LeaveType: Text;
    ApproverName: Text;
    ApplicantEmail: Text;
    LeaveApplicationURL: Text)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        Recipients: List of [Text];
    begin
        // Set up email recipients
        Recipients.Add(ApplicantEmail);

        // Create email subject
        Subject := StrSubstNo('Leave Application No. %1 has been Submitted', LeaveReference);

        // Create email body
        Body := StrSubstNo(
            'Hello %1,<br><br>' +
            'Your %2 leave application No. %3 has been successfully submitted and is now pending approval/acceptance from %4.<br><br>' +
            'You will receive a notification once your approver reviews and takes action on your request.<br><br>' +
            'If you need to make changes or cancel your request, please click the link below:<br><br>' +
            '<a href="%5" style="background-color: White; border: none; color: #1313b4ff; padding: 10px 20px; text-align: center; text-decoration: none; display: inline-block; font-size: 16px; margin: 4px 2px; cursor: pointer;">View Leave Application</a><br><br>' +
            'Thank you,<br>' +
            'HRCentral',
            ApplicantName,
            LeaveType,
            LeaveReference,
            ApproverName,
            LeaveApplicationURL);

        // Create and send email
        EmailMessage.Create(Recipients, Subject, Body, true);

        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error('Failed to send leave application submission notification');
    end;

    procedure SendLeaveApplicationCancelledNotification(
    LeaveReference: Code[20];
    ApplicantName: Text;
    LeaveType: Text;
    RelieverName: Text;
    RelieverEmail: Text;
    LeaveApplicationURL: Text)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        Recipients: List of [Text];
    begin
        // Set up email recipients
        Recipients.Add(RelieverEmail);

        // Create email subject
        Subject := StrSubstNo('Leave Application No. %1 has been Cancelled', LeaveReference);

        // Create email body
        Body := StrSubstNo(
            'Hello %1,<br><br>' +
            'The %2 leave application No. %3 has been cancelled and has now been reverted to the applicant %4.<br><br>' +
            'You have now been released from the obligations earlier assigned to you as a reliever.<br><br>' +
            'Incase the applicant picks you as a reliever, you will receive an email confirmation on the same.<br><br>' +
            '<a href="%5" style="background-color: White; border: none; color: #1313b4ff; padding: 10px 20px; text-align: center; text-decoration: none; display: inline-block; font-size: 16px; margin: 4px 2px; cursor: pointer;">View Leave Application</a><br><br>' +
            'Thank you,<br>' +
            'HRCentral',
            RelieverName,
            LeaveType,
            LeaveReference,
            ApplicantName,
            LeaveApplicationURL);

        // Create and send email
        EmailMessage.Create(Recipients, Subject, Body, true);

        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error('Failed to send leave application submission notification');
    end;







    procedure SendLeaveRelieverApprovalRequest(
    LeaveRef: Code[20];
    RelieverName: Text;
    ApplicantName: Text;
    LeaveType: Text;
    LeaveStartDate: Date;
    LeaveEndDate: Date;
    HandoverNotes: Text;
    RelieverEmail: Text;
    LeaveApplicationURL: Text;
    LeaveDays: Decimal)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        Recipients: List of [Text];
        LeaveDates: Text;
    begin
        // Set up email recipients
        Recipients.Add(RelieverEmail);

        // Format leave dates
        LeaveDates := Format(LeaveStartDate, 0, '<Day,2> <Month Text> <Year4>') + ' to ' + Format(LeaveEndDate, 0, '<Day,2> <Month Text> <Year4>');

        // Create email subject
        Subject := StrSubstNo('Reliever notification for Leave No. %1', LeaveRef);

        // Create email body
        Body := StrSubstNo(
            'Hello %1,<br><br>' +
            'You have been nominated to relieve %2 for the upcoming %3 of %7 days from %4.<br><br>' +
            //'Kindly ensure that you handle the assigned duties of the employee during this period as per the hand over notes below.<br><br>' +
            '<strong>Handover Notes:</strong><br>%5<br><br>' +
            'Your action is required to either accept or decline this responsibility.<br><br>' +
            'Please review and respond to this request by clicking the link below:<br><br>' +
            // Format(LeaveApplicationURL) + '<br><br>' +
            '<a href="%6" style="background-color: White; border: none; color: #1313b4ff; padding: 10px 20px; text-align: center; text-decoration: none; display: inline-block; font-size: 16px; margin: 4px 2px; cursor: pointer;">Respond to Leave Request</a><br><br>' +
            'Thank you,<br>' +
            'HRCentral',
            RelieverName,
            ApplicantName,
            LeaveType,
            LeaveDates,
            HandoverNotes,
            LeaveApplicationURL,
            LeaveDays);

        // Create and send email
        EmailMessage.Create(Recipients, Subject, Body, true);

        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error('Failed to send leave reliever approval request');
    end;

    procedure SendLeaveApprovalRequestSupervisor(
    LeaveRef: Code[20];
    ApproverName: Text;
    ApplicantName: Text;
    LeaveType: Text;
    LeaveStartDate: Date;
    LeaveEndDate: Date;
    TotalDays: Decimal;
    ReportingDate: Date;
    ApproverEmail: Text;
    LeaveAppURL: Text)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        Recipients: List of [Text];
    begin
        // Set up email recipients
        Recipients.Add(ApproverEmail);

        // Create email subject
        Subject := StrSubstNo('Leave Application No. %1 requires your approval', LeaveRef);

        // Create email body with formatted table
        Body := StrSubstNo(
            'Hello %1,<br><br>' +
            'You have a pending leave application (Ref No. %2) awaiting your approval.<br><br>' +
            '<u>Leave details:</u><br>' +
            '<table style="border-collapse: collapse; width: 100%; max-width: 500px; margin-top: 8px;">' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; width: 120px; font-weight: bold;">Applicant</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%3</td>' +
            '</tr>' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; font-weight: bold;">Leave Type</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%4</td>' +
            '</tr>' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; font-weight: bold;">Start Date</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%5</td>' +
            '</tr>' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; font-weight: bold;">End Date</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%6</td>' +
            '</tr>' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; font-weight: bold;">Total Days</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%7</td>' +
            '</tr>' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; font-weight: bold;">Reporting Date</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%8</td>' +
            '</tr>' +
            '</table><br>' +
            'Your action is required to either approve or decline this request.<br><br>' +
            '<a href="%9" style="background-color: White; border: none; color: #1313b4ff; padding: 10px 20px; text-align: center; text-decoration: none; display: inline-block; font-size: 16px; margin: 4px 2px; cursor: pointer;">Review Leave Application</a><br><br>' +
            'Thank you,<br>' +
            'HRCentral',
            ApproverName,
            LeaveRef,
            ApplicantName,
            LeaveType,
            Format(LeaveStartDate, 0, '<Day,2>/<Month,2>/<Year4>'),
            Format(LeaveEndDate, 0, '<Day,2>/<Month,2>/<Year4>'),
            TotalDays,
            Format(ReportingDate, 0, '<Day,2>/<Month,2>/<Year4>'),
            LeaveAppURL);

        // Create and send email
        EmailMessage.Create(Recipients, Subject, Body, true);

        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error('Failed to send leave approval request notification');
    end;

    procedure SendLeaveApprovalRequestHROfficer(
    LeaveRef: Code[20];
    ApproverName: Text;
    ApplicantName: Text;
    LeaveType: Text;
    LeaveStartDate: Date;
    LeaveEndDate: Date;
    TotalDays: Decimal;
    ReportingDate: Date;
    ApproverEmail: Text;
    LeaveAppURL: Text)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        Recipients: List of [Text];
    begin
        // Set up email recipients
        Recipients.Add(ApproverEmail);

        // Create email subject
        Subject := StrSubstNo('Leave Application No. %1 requires your approval', LeaveRef);

        // Create email body with formatted table
        Body := StrSubstNo(
            'Hello %1,<br><br>' +
            'You have a pending leave application (Ref No. %2) awaiting your approval, as per the leave approval workflow.<br><br>' +
            '<u style="text-decoration: underline; text-decoration-thickness: 1px;">Leave details:</u><br>' +
            '<table style="border-collapse: collapse; width: 100%; max-width: 500px; margin-top: 8px;">' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; width: 120px; font-weight: bold;">Applicant</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%3</td>' +
            '</tr>' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; font-weight: bold;">Leave Type</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%4</td>' +
            '</tr>' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; font-weight: bold;">Start Date</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%5</td>' +
            '</tr>' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; font-weight: bold;">End Date</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%6</td>' +
            '</tr>' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; font-weight: bold;">Total Days</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%7</td>' +
            '</tr>' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; font-weight: bold;">Reporting Date</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%8</td>' +
            '</tr>' +
            '</table><br>' +
            'Your action is required to either approve or decline this request.<br><br>' +
            '<a href="%9" style="background-color: White; border: none; color: #1313b4ff; padding: 12px 24px; text-align: center; text-decoration: none; display: inline-block; font-size: 16px; margin: 8px 0; cursor: pointer; border-radius: 4px; font-weight: bold;">Review Leave Application</a><br><br>' +
            'Thank you,<br>' +
            '<strong>HRCentral</strong>',
            ApproverName,
            LeaveRef,
            ApplicantName,
            LeaveType,
            Format(LeaveStartDate, 0, '<Day,2> <Month Text> <Year4>'),
            Format(LeaveEndDate, 0, '<Day,2> <Month Text> <Year4>'),
            TotalDays,
            Format(ReportingDate, 0, '<Day,2> <Month Text> <Year4>'),
            LeaveAppURL);

        // Create and send email
        EmailMessage.Create(Recipients, Subject, Body, true);

        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error('Failed to send leave approval request notification');
    end;

    procedure SendLeaveApprovedNotification(
    LeaveRef: Code[20];
    ApplicantName: Text;
    LeaveType: Text;
    TotalDays: Decimal;
    ApproverName: Text;
    RelieverName: Text;
    LeaveStartDate: Date;
    LeaveEndDate: Date;
    ReportingDate: Date;
    ApplicantEmail: Text;
    LeaveAppURL: Text)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        Recipients: List of [Text];
    begin
        // Set up email recipients
        Recipients.Add(ApplicantEmail);

        // Create email subject
        Subject := StrSubstNo('Leave Application No. %1 has been approved', LeaveRef);

        // Create email body with thick-bordered table
        Body := StrSubstNo(
            'Hello %1,<br><br>' +
            'Your %2 leave application (Ref No. %3) of %4 days has been approved at the HR office by %5.<br><br>' +
            '<u style="text-decoration: underline; text-decoration-thickness: 1px;">Leave details:</u><br>' +
            '<table style="border-collapse: collapse; width: 100%; max-width: 500px; margin-top: 8px;">' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; width: 120px; font-weight: bold;">Reliever</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%6</td>' +
            '</tr>' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; width: 120px; font-weight: bold;">Leave Start Date</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%7</td>' +
            '</tr>' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; width: 120px; font-weight: bold;">Leave End Date</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%8</td>' +
            '</tr>' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; width: 120px; font-weight: bold;">Reporting Date</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%9</td>' +
            '</tr>' +
            '</table><br>' +
            'To view your full leave application card/form, click on the link below:<br><br>' +
            '<a href="%10" style="background-color: White; border: none; color: Blue; padding: 12px 24px; text-align: center; text-decoration: none; display: inline-block; font-size: 16px; margin: 8px 0; cursor: pointer; border-radius: 4px; font-weight: bold;">View Leave Application</a><br><br>' +
            'Thank you,<br>' +
            'HRCentral',
            ApplicantName,
            LeaveType,
            LeaveRef,
            TotalDays,
            ApproverName,
            RelieverName,
            Format(LeaveStartDate, 0, '<Day,2> <Month Text> <Year4>'),
            Format(LeaveEndDate, 0, '<Day,2> <Month Text> <Year4>'),
            Format(ReportingDate, 0, '<Day,2> <Month Text> <Year4>'),
            LeaveAppURL);

        // Create and send email
        EmailMessage.Create(Recipients, Subject, Body, true);

        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error('Failed to send leave approved notification');
    end;

    procedure SendLeaveDeclinedNotification(
    LeaveRef: Code[20];
    ApplicantName: Text;
    LeaveType: Text;
    TotalDays: Decimal;
    ApproverOrRelieverName: Text;
    RelieverName: Text;
    LeaveStartDate: Date;
    LeaveEndDate: Date;
    ReportingDate: Date;
    DeclineComments: Text;
    ApplicantEmail: Text;
    LeaveAppURL: Text)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        Recipients: List of [Text];
    begin
        // Set up email recipients
        Recipients.Add(ApplicantEmail);

        // Create email subject
        Subject := StrSubstNo('Leave Application No. %1 has been declined', LeaveRef);

        // Create email body with thick-bordered table
        Body := StrSubstNo(
            'Hello %1,<br><br>' +
            'Your %2 leave application (Ref No. %3) of %4 days has been declined by %5.<br><br>' +
            '<u style="text-decoration: underline; text-decoration-thickness: 1.5px;">Leave Details:</u><br>' +
            '<table style="border-collapse: collapse; width: 100%; max-width: 500px; margin-top: 8px; border: 2px solid #000000;">' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; width: 120px; font-weight: bold;">Reliever</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%6</td>' +
            '</tr>' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; width: 120px; font-weight: bold;">Leave Start Date</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%7</td>' +
            '</tr>' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; width: 120px; font-weight: bold;">Leave End Date</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%8</td>' +
            '</tr>' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; width: 120px; font-weight: bold;">Reporting Date</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%9</td>' +
            '</tr>' +
            '<tr>' +
            '<td style="padding: 6px; border: 2px solid #ddd; width: 120px; font-weight: bold;">Decline comments</td>' +
            '<td style="padding: 6px; border: 2px solid #ddd;">%10</td>' +
            '</tr>' +
            '</table><br>' +
            'To view your full leave application card/form, click on the link below:<br><br>' +
            '<a href="%11" style="background-color: White; border: none; color: Blue; padding: 10px 20px; text-align: center; text-decoration: none; display: inline-block; font-size: 16px; margin: 4px 2px; cursor: pointer; border-radius: 4px;">View Leave Application</a><br><br>' +
            'Thank you,<br>' +
            'HRCentral',
            ApplicantName,
            LeaveType,
            LeaveRef,
            TotalDays,
            ApproverOrRelieverName,
            RelieverName,
            Format(LeaveStartDate, 0, '<Day,2> <Month Text> <Year4>'),
            Format(LeaveEndDate, 0, '<Day,2> <Month Text> <Year4>'),
            Format(ReportingDate, 0, '<Day,2> <Month Text> <Year4>'),
            DeclineComments,
            LeaveAppURL);

        // Create and send email
        EmailMessage.Create(Recipients, Subject, Body, true);

        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error('Failed to send leave declined notification');
    end;






    procedure SendLeaveRecallApprovedNotification(
    LeaveRef: Code[20];
    ApplicantName: Text;
    LeaveType: Text;
    TotalLeaveDays: Decimal;
    TotalRecallDays: Decimal;
    HODName: Text;
    HODEmail: Text;
    RelieverName: Text;
    RelieverEmail: Text;
    RecallStartDate: Date;
    RecallEndDate: Date;
    ReportingDate: Date;
    ApplicantEmail: Text;
    LeaveAppURL: Text)
    var
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        Recipients: List of [Text];
    begin
        // Set up email recipients
        Recipients.Add(ApplicantEmail);
        if RelieverEmail <> '' then
            Recipients.Add(RelieverEmail);
        if HODEmail <> '' then
            Recipients.Add(HODEmail);

        // Create email subject
        Subject := StrSubstNo('Leave Application No. %1 has been recalled', LeaveRef);

        // Create email body with thick-bordered table
        Body := StrSubstNo(
            'Hello %1,<br><br>' +
            'Your %2 leave application (Ref No. %3) of %4 days has been recalled by %5.<br><br>' +
            'You have been recalled for %6 days, and you are expected to report back to work on %8 to %9.<br><br>' +
            '<u style="text-decoration: underline; text-decoration-thickness: 1px;">Leave details:</u><br>' +
            'To view the recall details, click on the link below:<br><br>' +
            '<a href="%10" style="background-color: White; border: none; color: Blue; padding: 12px 24px; text-align: center; text-decoration: none; display: inline-block; font-size: 16px; margin: 8px 0; cursor: pointer; border-radius: 4px; font-weight: bold;">View Leave Recall</a><br><br>' +
            'Thank you,<br>' +
            'HRCentral',
            ApplicantName,
            LeaveType,
            LeaveRef,
            TotalLeaveDays,
            HODName,
            TotalRecallDays,
            RelieverName,
            Format(RecallStartDate, 0, '<Day,2> <Month Text> <Year4>'),
            Format(RecallEndDate, 0, '<Day,2> <Month Text> <Year4>'),
            Format(ReportingDate, 0, '<Day,2> <Month Text> <Year4>'),
            LeaveAppURL);

        // Create and send email
        EmailMessage.Create(Recipients, Subject, Body, true);

        if not Email.Send(EmailMessage, Enum::"Email Scenario"::Notification) then
            Error('Failed to send leave approved notification');
    end;
}