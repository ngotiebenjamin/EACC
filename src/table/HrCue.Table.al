table 52203541 "Hr Cue"
{
    Caption = 'Human Resources Cue';
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(2; "Leave Applications - Open"; Integer)
        {
            CalcFormula = Count("leave Application" WHERE("Nature of Application" = const("Leave Appliction"),
                                                      Status = const(New)));
            Caption = 'Leave Applications - Open';
            Editable = false;
            FieldClass = FlowField;
        }
        field(3; "Leave Applications-PA"; Integer)
        {
            CalcFormula = Count("leave Application" WHERE("Nature of Application" = const("Leave Appliction"),
                                                      Status = const("Pending Approval")));
            Caption = 'Leave Applications - PA';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; "Approved Leave Applications"; Integer)
        {
            CalcFormula = Count("leave Application" WHERE("Nature of Application" = const("Leave Appliction"),
                                                      Status = const(Approved)));
            Caption = 'Approved Leave Applications';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; "New Contract Renewals"; Integer)
        {
            //AccessByPermission = TableData "Employee Change Request" = R;
            CalcFormula = Count("Employee Change Request" WHERE("Nature of Change" = const("Contract Renewal"),
                                                      "Approval Status" = const(New)));
            Caption = 'New Contract Renewals';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Contract Renewals - PA"; Integer)
        {
            //AccessByPermission = TableData "Employee Change Request" = R;
            CalcFormula = Count("Employee Change Request" WHERE("Nature of Change" = const("Contract Renewal"),
                                                      "Approval Status" = const("Pending Approval")));
            Caption = 'Contract Renewals - PA';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7; "Approved Contract Renewals"; Integer)
        {
            //AccessByPermission = TableData "Employee Change Request" = R;
            CalcFormula = Count("Employee Change Request" WHERE("Nature of Change" = const("Contract Renewal"),
                                                      "Approval Status" = const(Approved)));
            Caption = 'Approved Contract Renewals';
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Probation Goal Setting"; Integer)
        {
            //AccessByPermission = TableData "Appraisal Header" = R;
            CalcFormula = Count("Appraisal Header" WHERE("New Employee" = const(true),
                                                      "Goal Setting Status" = filter(New | "Supervisor Level" | "Overview Manager")));
            Caption = 'Probation Goal Setting';
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; "Probation Appraisals"; Integer)
        {
            //AccessByPermission = TableData "Appraisal Header" = R;
            CalcFormula = Count("Appraisal Header" WHERE("New Employee" = const(true),
                                                      "EY Appraisal Status" = filter("Appraisee Level" | "Supervisor Level" | "Overview Manager")));
            Caption = 'Probation Goal Setting';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Annual Appraisal Goal Setting"; Integer)
        {
            //AccessByPermission = TableData "Appraisal Header" = R;
            CalcFormula = Count("Appraisal Header" WHERE("Is Long Term" = const(true),
                                                      "Goal Setting Status" = filter(New | "Supervisor Level" | "Overview Manager")));
            Caption = 'Probation Goal Setting';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; "Annual Appraisal Mid Year"; Integer)
        {
            //AccessByPermission = TableData "Appraisal Header" = R;
            CalcFormula = Count("Appraisal Header" WHERE("Is Long Term" = const(true),
                                                      "MY Appraisal Status" = filter("Appraisee Level" | "Supervisor Level" | "Overview Manager")));
            Caption = 'Probation Goal Setting';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Annual Appraisal End Year"; Integer)
        {
            //AccessByPermission = TableData "Appraisal Header" = R;
            CalcFormula = Count("Appraisal Header" WHERE("Is Long Term" = const(true),
                                                      "EY Appraisal Status" = filter("Appraisee Level" | "Supervisor Level" | "Overview Manager")));
            Caption = 'Probation Goal Setting';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Short Term Goal Setting"; Integer)
        {
            //AccessByPermission = TableData "Appraisal Header" = R;
            CalcFormula = Count("Appraisal Header" WHERE("Is Short Term" = const(true),
                                                      "Goal Setting Status" = filter(New | "Supervisor Level" | "Overview Manager")));
            Caption = 'Probation Goal Setting';
            Editable = false;
            FieldClass = FlowField;
        }
        field(21; "Short Temr End Year"; Integer)
        {
            //AccessByPermission = TableData "Appraisal Header" = R;
            CalcFormula = Count("Appraisal Header" WHERE("Is Short Term" = const(true),
                                                      "EY Appraisal Status" = filter("Appraisee Level" | "Supervisor Level" | "Overview Manager")));
            Caption = 'Probation Goal Setting';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    procedure SetRespCenterFilter()
    var
        UserSetupMgt: Codeunit "User Setup Management";
        RespCenterCode: Code[10];
    begin
        RespCenterCode := UserSetupMgt.GetSalesFilter();
        if RespCenterCode <> '' then begin
            FilterGroup(2);
            //SetRange("Responsibility Center Filter", RespCenterCode);
            FilterGroup(0);
        end;
        // OnAfterSetRespCenterFilter(Rec, RespCenterCode);
    end;

    procedure CalculateAverageDaysDelayed() AverageDays: Decimal
    var
        SalesHeader: Record "Sales Header";
        SumDelayDays: Integer;
        CountDelayedInvoices: Integer;
    begin
        // FilterOrders(SalesHeader, FieldNo(Delayed));
        SalesHeader.SetRange("Responsibility Center");
        SalesHeader.SetLoadFields("Document Type", "No.");
        if SalesHeader.FindSet() then begin
            repeat
                SummarizeDelayedData(SalesHeader, SumDelayDays, CountDelayedInvoices);
            until SalesHeader.Next() = 0;
            AverageDays := SumDelayDays / CountDelayedInvoices;
        end;
    end;

    local procedure MaximumDelayAmongLines(var SalesHeader: Record "Sales Header") MaxDelay: Integer
    var
        SalesLine: Record "Sales Line";
    begin
        MaxDelay := 0;
        SalesLine.SetCurrentKey("Document Type", "Document No.", "Shipment Date");
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetFilter("Shipment Date", '<%1&<>%2', WorkDate(), 0D);
        SalesLine.SetLoadFields("Document Type", "Document No.", "Shipment Date");
        if SalesLine.FindFirst() then
            if WorkDate() - SalesLine."Shipment Date" > MaxDelay then
                MaxDelay := WorkDate() - SalesLine."Shipment Date";
    end;

    procedure CountOrders(FieldNumber: Integer) Result: Integer
    var
        SalesHeader: Record "Sales Header";
        CountSalesOrders: Query "Count Sales Orders";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        //OnBeforeCountOrders(Rec, FieldNumber, Result, IsHandled);
        if IsHandled then
            exit(Result);

        CountSalesOrders.SetRange(Status, SalesHeader.Status::Released);
        CountSalesOrders.SetRange(Completely_Shipped, false);
        FilterGroup(2);
        //CountSalesOrders.SetFilter(Responsibility_Center, GetFilter("Responsibility Center Filter"));
        OnCountOrdersOnAfterCountPurchOrdersSetFilters(CountSalesOrders);
        FilterGroup(0);

        CountSalesOrders.Open();
        CountSalesOrders.Read();
        exit(CountSalesOrders.Count_Orders);
    end;

    local procedure FilterOrders(var SalesHeader: Record "Sales Header"; FieldNumber: Integer)
    begin
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange(Status, SalesHeader.Status::Released);
        SalesHeader.SetRange("Completely Shipped", false);
        FilterGroup(2);
        //SalesHeader.SetFilter("Responsibility Center", GetFilter("Responsibility Center Filter"));
        OnFilterOrdersOnAfterSalesHeaderSetFilters(SalesHeader);
        FilterGroup(0);
    end;

    procedure ShowOrders(FieldNumber: Integer)
    var
        SalesHeader: Record "Sales Header";
    begin
        FilterOrders(SalesHeader, FieldNumber);
        PAGE.Run(PAGE::"Sales Order List", SalesHeader);
    end;

    local procedure SummarizeDelayedData(var SalesHeader: Record "Sales Header"; var SumDelayDays: Integer; var CountDelayedInvoices: Integer)
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeSummarizeDelayedData(SalesHeader, SumDelayDays, CountDelayedInvoices, IsHandled);
        if IsHandled then
            exit;

        SumDelayDays += MaximumDelayAmongLines(SalesHeader);
        CountDelayedInvoices += 1;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetRespCenterFilter(var SalesCue: Record "Sales Cue"; RespCenterCode: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCountOrders(var SalesCue: Record "Sales Cue"; FieldNumber: Integer; var Result: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCountOrdersOnAfterCountPurchOrdersSetFilters(var CountSalesOrders: Query "Count Sales Orders")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnFilterOrdersOnAfterSalesHeaderSetFilters(var SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSummarizeDelayedData(var SalesHeader: Record "Sales Header"; var SumDelayDays: Integer; var CountDelayedInvoices: Integer; var IsHandled: Boolean)
    begin
    end;
}

