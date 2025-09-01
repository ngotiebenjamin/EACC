codeunit 52203513 "User Info API Client"
{
    SingleInstance = true;
    Subtype = Normal;

    trigger OnRun()
    begin
        Initialize('', '');
        // Add test calls here if needed, using configurable parameters
    end;

    var
        Client: HttpClient;
        Request: HttpRequestMessage;
        Response: HttpResponseMessage;
        JsonObject: JsonObject;
        JsonArray: JsonArray;
        JsonToken: JsonToken;
        AuthToken: Text[250];
        BaseUrl: Text[250];
        APISetup: Record "API Setup";
        LogEnabled: Boolean;

    procedure Initialize(Token: Text; ApiBaseUrl: Text)
    begin
        if not APISetup.Get() then
            Error('API Setup record not found. Please configure API settings.');
        APISetup.TestField("API Token");
        APISetup.TestField("API Url Base");
        AuthToken := Token;
        if AuthToken = '' then
            AuthToken := APISetup."API Token";
        BaseUrl := ApiBaseUrl;
        if BaseUrl = '' then
            BaseUrl := APISetup."API Url Base";
    end;

    procedure GetUserProfile(UserName: Text): JsonObject
    var
        ResponseText: Text;
        Uri: Codeunit Uri;
    begin
        if UserName = '' then
            Error('Username cannot be empty.');
        PrepareRequest('/user?username=' + Uri.EscapeDataString(UserName));
        SendRequest(ResponseText);
        if ResponseText = '' then
            Error('Empty response received from API for username "%1".', UserName);
        if not JsonObject.ReadFrom(ResponseText) then
            Error('Failed to parse response as JSON object for username "%1".', UserName);
        if not JsonObject.Contains('username') then
            Error('User profile is missing "username" field for username "%1".', UserName);
        JsonObject.Get('username', JsonToken);
        if JsonToken.AsValue().AsText() <> UserName then
            Error('User profile username "%1" does not match requested username "%2".',
                JsonToken.AsValue().AsText(), UserName);
        LogMessage('User Profile retrieved for username: %1', UserName);
        exit(JsonObject);
    end;

    procedure GetUserSupervisor(UserName: Text): Text
    var
        SupervisorName: Text;
        ResponseText: Text;
        Uri: Codeunit Uri;
    begin
        if UserName = '' then
            Error('Username cannot be empty.');
        PrepareRequest('/supervisor?username=' + Uri.EscapeDataString(UserName));
        SendRequest(ResponseText);
        SupervisorName := ResponseText;
        if SupervisorName = '' then
            Error('Supervisor name is empty for username "%1".', UserName);
        LogMessage('Supervisor retrieved for username: %1', UserName);
        exit(SupervisorName);
    end;

    procedure GetUserGrade(UserName: Text): Integer
    var
        GradeStr: Text;
        Grade: Integer;
        ResponseText: Text;
        Uri: Codeunit Uri;
    begin
        if UserName = '' then
            Error('Username cannot be empty.');
        PrepareRequest('/grade?username=' + Uri.EscapeDataString(UserName));
        SendRequest(ResponseText);
        GradeStr := ResponseText;
        if GradeStr = '' then
            Error('Grade response is empty for username "%1".', UserName);
        if not Evaluate(Grade, GradeStr) then
            Error('Failed to parse grade as an integer for username "%1".', UserName);
        if Grade <= 0 then
            Error('Grade must be a positive integer for username "%1".', UserName);
        LogMessage('Grade retrieved for username: %1', UserName);
        exit(Grade);
    end;

    procedure GetUserDesignation(UserName: Text): Text
    var
        Designation: Text;
        ResponseText: Text;
        Uri: Codeunit Uri;
    begin
        if UserName = '' then
            Error('Username cannot be empty.');
        PrepareRequest('/designation?username=' + Uri.EscapeDataString(UserName));
        SendRequest(ResponseText);
        Designation := ResponseText;
        if Designation = '' then
            Error('Designation is empty for username "%1".', UserName);
        LogMessage('Designation retrieved for username: %1', UserName);
        exit(Designation);
    end;

    procedure GetDimensionHeads(DimType: Text; DimCode: Text): JsonArray
    var
        ResponseText: Text;
        Uri: Codeunit Uri;
    begin
        if DimType = '' then
            Error('Dimension type cannot be empty.');
        if DimCode = '' then
            Error('Dimension code cannot be empty.');
        PrepareRequest(StrSubstNo('/dimension-heads?dimension_type=%1&dimension_code=%2',
            Uri.EscapeDataString(DimType), Uri.EscapeDataString(DimCode)));
        SendRequest(ResponseText);
        if ResponseText = '' then
            Error('Empty response received from API for dimension type "%1" and code "%2".', DimType, DimCode);
        if not JsonArray.ReadFrom(ResponseText) then
            Error('Failed to parse response as JSON array for dimension type "%1" and code "%2".', DimType, DimCode);
        if JsonArray.Count() = 0 then
            LogMessage('Warning: Empty dimension heads array for dimension type: %1 and code: %2', DimType, DimCode);
        LogMessage('Dimension heads retrieved for dimension type: %1 and code: %2', DimType, DimCode);
        exit(JsonArray);
    end;

    procedure GetDimensions(DimType: Text; IsRegion: Boolean): JsonArray
    var
        Url: Text;
        ResponseText: Text;
        JsonToken: JsonToken;
        JsonObj: JsonObject;
        Uri: Codeunit Uri;
        i: Integer;
    begin
        if DimType = '' then
            Error('Dimension type cannot be empty.');
        Url := '/dimensions?dimension_type=' + Uri.EscapeDataString(DimType);
        if IsRegion then
            Url += '&is_region=' + Uri.EscapeDataString(Format(IsRegion));
        PrepareRequest(Url);
        SendRequest(ResponseText);
        if ResponseText = '' then
            Error('Empty response received from API for dimension type "%1".', DimType);
        if not JsonArray.ReadFrom(ResponseText) then
            Error('Failed to parse response as JSON array for dimension type "%1".', DimType);
        if JsonArray.Count() = 0 then
            LogMessage('Warning: Empty dimensions array for dimension type: %1', DimType);
        for i := 0 to JsonArray.Count() - 1 do begin
            JsonArray.Get(i, JsonToken);
            JsonObj := JsonToken.AsObject();
            if not JsonObj.Contains('code') then
                Error('Dimension object at index %1 is missing "code" field for dimension type "%2".', i, DimType);
            if not JsonObj.Contains('name') then
                Error('Dimension object at index %1 is missing "name" field for dimension type "%2".', i, DimType);
            if not JsonObj.Contains('is_region') then
                Error('Dimension object at index %1 is missing "is_region" field for dimension type "%2".', i, DimType);
            if IsRegion then begin
                JsonObj.Get('is_region', JsonToken);
                if not JsonToken.AsValue().AsBoolean() then
                    Error('Dimension object at index %1 has is_region=false, but true was requested for dimension type "%2".', i, DimType);
            end;
        end;
        LogMessage('Dimensions retrieved for dimension type: %1 and is_region: %2', DimType, Format(IsRegion));
        exit(JsonArray);
    end;

    local procedure PrepareRequest(RelativeUrl: Text)
    var
        Headers: HttpHeaders;
    begin
        Clear(Request);
        Clear(Response);
        if BaseUrl = '' then
            Error('Base URL is not initialized.');
        Request.SetRequestUri(BaseUrl + RelativeUrl);
        Request.Method := 'GET';
        Request.GetHeaders(Headers);
        if AuthToken <> '' then
            Headers.Add('Authorization', 'Bearer ' + AuthToken);
    end;

    local procedure SendRequest(var ResponseText: Text)
    begin
        if not Client.Send(Request, Response) then
            Error('HTTP request failed for URL: %1', Request.GetRequestUri());
        if not Response.IsSuccessStatusCode() then
            Error('Request failed for URL: %1 with status code: %2 - %3',
                Request.GetRequestUri(), Response.HttpStatusCode(), Response.ReasonPhrase());
        Response.Content().ReadAs(ResponseText);
    end;

    local procedure LogMessage(Message: Text; Arg1: Text)
    var
        LogEntry: Record "API Log"; // Hypothetical logging table
    begin
        if LogEnabled then begin
            LogEntry.Init();
            LogEntry.Message := StrSubstNo(Message, Arg1);
            LogEntry."Time Stamp" := CurrentDateTime();
            LogEntry.Insert();
        end;
    end;

    local procedure LogMessage(Message: Text; Arg1: Text; Arg2: Text)
    var
        LogEntry: Record "API Log"; // Hypothetical logging table
    begin
        if LogEnabled then begin
            LogEntry.Init();
            LogEntry.Message := StrSubstNo(Message, Arg1, Arg2);
            LogEntry."Time Stamp" := CurrentDateTime();
            LogEntry.Insert();
        end;
    end;
}