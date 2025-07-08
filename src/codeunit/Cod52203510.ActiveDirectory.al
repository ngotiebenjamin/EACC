codeunit 52203510 "Active Directory"
{
    trigger OnRun()
    begin
    end;

    procedure CreateUser(GivenName: Text;MiddleName:Text; Surname: Text): Boolean
    var
        Client: HttpClient;
        Request: HttpRequestMessage;
        Response: HttpResponseMessage;
        Content: HttpContent;
        Headers: HttpHeaders;
        ResponseText: Text;
        JsonArray: JsonArray;
        JsonObject: JsonObject;
        RequestBody: Text;
        AuthToken: Text;
        DomainName: Text;
        ProductName: Text;
        BaseUrl: Text;
        ADParam: Record "Active Directory Parameter";
        HelpDeskMail:Text;
        SAMAccountName: Text;
        UserPrincipalName: Text;
        Password: Text;
        ContainerName: Text;
        DisplayName: Text;
    begin
        // Configuration constants
        DisplayName := GivenName + ' ' + Surname;
        ContainerName := 'CN=Users,DC=integrity,DC=go,DC=ke';
        GetPrincipalUserName(GivenName,MiddleName,Surname,DomainName);
        AuthToken := '0cd198bf-316a-486e-a4f9-7e27224f280b';
        DomainName := 'integrity.go.ke';
        ProductName := 'Dynamics365';
        BaseUrl := 'https://maadili-kikoa.integrity.go.ke:8443/RestAPI/CreateUser';
        ADParam.Get();
        
        AuthToken := ADParam."Auth Token";
        DomainName := ADParam."Domain Name";
        ProductName := ADParam."Product Name";
        BaseUrl := ADParam."Base Url" +'CreateUser';
        HelpDeskMail:= ADParam."Help Desk E-Mail";
        SAMAccountName:= GetPrincipalUserName(GivenName,MiddleName,Surname,DomainName);
        UserPrincipalName := SAMAccountName + '@' + DomainName;
        Password := GenerateRandomPassword(12);

        // Build JSON object for the user
        JsonObject.Add('givenName', GivenName);
        JsonObject.Add('sn', Surname);
        JsonObject.Add('displayName', DisplayName);
        JsonObject.Add('sAMAccountName', SAMAccountName);
        JsonObject.Add('userPrincipalName', UserPrincipalName);
        JsonObject.Add('password', Password);
        JsonObject.Add('containerName', ContainerName);

        // Add to JSON array
        JsonArray.Add(JsonObject);

        // Build request body in form-urlencoded format
        RequestBody := 'AuthToken=' + AuthToken +
                      '&domainName=' + DomainName +
                      '&PRODUCT_NAME=' + ProductName +
                      '&inputFormat=' + Format(JsonArray);

        // Set up HTTP content
        Content.WriteFrom(RequestBody);
        Content.GetHeaders(Headers);
        Headers.Clear();
        Headers.Add('Content-Type', 'application/x-www-form-urlencoded');

        // Set up HTTP request
        Request.Method := 'POST';
        Request.SetRequestUri(BaseUrl);
        Request.Content := Content;

        // Send request
        if Client.Send(Request, Response) then begin
            Response.Content().ReadAs(ResponseText);
            if Response.IsSuccessStatusCode() then begin
                Message('User %1 created successfully in Active Directory.', SAMAccountName);
                NotifyHelpDeskOnUserCreation(SAMAccountName,UserPrincipalName,Password,HelpDeskMail);
                exit(true);
            end else begin
                Error('Failed to create user %1. Status: %2. Response: %3', SAMAccountName, Response.HttpStatusCode(), ResponseText);
            end;
        end else begin
            Error('Failed to connect to Active Directory service for user creation.');
        end;

        exit(false);
    end;

    local Procedure NotifyHelpDeskOnUserCreation(SAMAccountName: Text; UserPrincipalName: Text; Password: Text;HelpDeskMail:Text)
    var
    Email: Codeunit Email;
    EmailMessage: Codeunit "Email Message";
    Subject: Text;
    Body:Text;
    Recepient: List of [Text];
    begin
        Clear(Recepient);
        Subject := StrSubstNo('New User %1 Created',SAMAccountName);
        Body := '';
        Recepient.Add(HelpDeskMail);
        EmailMessage.Create(Recepient,Subject,Body,true);
        Email.Send(EmailMessage);

    end;

    procedure DisableUser(SAMAccountName: Text): Boolean
    var
        Client: HttpClient;
        Request: HttpRequestMessage;
        Response: HttpResponseMessage;
        Content: HttpContent;
        Headers: HttpHeaders;
        ResponseText: Text;
        JsonArray: JsonArray;
        JsonObject: JsonObject;
        RequestBody: Text;
        AuthToken: Text;
        DomainName: Text;
        ProductName: Text;
        BaseUrl: Text;
        ADParam: Record "Active Directory Parameter";
    begin
        // Configuration constants
        AuthToken := ADParam."Auth Token";
        DomainName := ADParam."Domain Name";
        ProductName := ADParam."Product Name";
        BaseUrl := ADParam."Base Url" +'DisableUser';
        // Build JSON object for the user
        JsonObject.Add('sAMAccountName', SAMAccountName);

        // Add to JSON array
        JsonArray.Add(JsonObject);

        // Build request body in form-urlencoded format
        RequestBody := 'AuthToken=' + AuthToken +
                      '&domainName=' + DomainName +
                      '&PRODUCT_NAME=' + ProductName +
                      '&inputFormat=' + Format(JsonArray);

        // Set up HTTP content
        Content.WriteFrom(RequestBody);
        Content.GetHeaders(Headers);
        Headers.Clear();
        Headers.Add('Content-Type', 'application/x-www-form-urlencoded');

        // Set up HTTP request
        Request.Method := 'POST';
        Request.SetRequestUri(BaseUrl);
        Request.Content := Content;

        // Send request
        if Client.Send(Request, Response) then begin
            Response.Content().ReadAs(ResponseText);
            if Response.IsSuccessStatusCode() then begin
                Message('User %1 disabled successfully in Active Directory.', SAMAccountName);
                exit(true);
            end else begin
                Error('Failed to disable user %1. Status: %2. Response: %3', SAMAccountName, Response.HttpStatusCode(), ResponseText);
            end;
        end else begin
            Error('Failed to connect to Active Directory service for user disabling.');
        end;

        exit(false);
    end;

    procedure CreateUserWithDefaults(GivenName: Text;MiddleName:Text; Surname: Text; SAMAccountName: Text): Boolean
    var
        DisplayName: Text;
        UserPrincipalName: Text;
        Password: Text;
        ContainerName: Text;
    begin
        DisplayName := GivenName + ' ' + Surname;
        UserPrincipalName := SAMAccountName + '@integrity.go.ke';
        Password := GenerateRandomPassword(12);
        ContainerName := 'CN=Users,DC=integrity,DC=go,DC=ke';

        exit(CreateUser(GivenName, MiddleName,Surname));
    end;

    procedure GenerateRandomPassword(Length: Integer): Text
    var
        UppercaseLetters: Text;
        LowercaseLetters: Text;
        Numbers: Text;
        Symbols: Text;
        AllCharacters: Text;
        Password: Text;
        i: Integer;
        Guid: Guid;
    begin
        UppercaseLetters := 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
        LowercaseLetters := 'abcdefghijklmnopqrstuvwxyz';
        Numbers := '0123456789';
        Symbols := '!@#$%^&*()';
        AllCharacters := UppercaseLetters + LowercaseLetters + Numbers + Symbols;
        Password := '';

        Password += UppercaseLetters[GetRandomIndex(StrLen(UppercaseLetters))];
        Password += LowercaseLetters[GetRandomIndex(StrLen(LowercaseLetters))];
        Password += Numbers[GetRandomIndex(StrLen(Numbers))];
        Password += Symbols[GetRandomIndex(StrLen(Symbols))];

        for i := 5 to Length do begin
            Password += AllCharacters[GetRandomIndex(StrLen(AllCharacters))];
        end;


        exit(Password);
    end;

    procedure GetRandomIndex(Max: Integer): Integer
    var
        GuidA: Guid;
        GuidString: Text;
        RandomNumber: Integer;
    begin
        GuidString := CreateGuid;
        RandomNumber := StrToInt(CopyStr(GuidString, 1, 8)) mod Max + 1;
        exit(RandomNumber);
    end;

    Local Procedure StrToInt(Mystring: Text[250]): Integer
    var
        RandomIndex: Integer;
    begin
        if StrLen(Mystring) = 0 then
            exit(0); 


        RandomIndex := Random(StrLen(Mystring)) + 1;

        exit(RandomIndex);
    end;

    procedure SearchUser(SearchText: Text): Boolean
    var
        Client: HttpClient;
        Request: HttpRequestMessage;
        Response: HttpResponseMessage;
        Content: HttpContent;
        Headers: HttpHeaders;
        ResponseText: Text;
        RequestBody: Text;
        AuthToken: Text;
        DomainName: Text;
        ProductName: Text;
        BaseUrl: Text;
        ADParam: Record "Active Directory Parameter";
        ResultToken:JsonToken;
        ResultArray: JsonArray;
        ResultObject: JsonObject;
        SearchCount: Integer;
        Range: Integer; StartIndex: Integer;
    begin
        Range := 1; // Default range
        StartIndex := 1; // Default start index
        // Get configuration from parameters
        ADParam.Get();
        AuthToken := ADParam."Auth Token";
        DomainName := ADParam."Domain Name";
        ProductName := ADParam."Product Name";
        BaseUrl := ADParam."Base Url" + 'SearchUser';

        // Build request body in form-urlencoded format
        RequestBody := 'AuthToken=' + AuthToken +
                      '&domainName=' + DomainName +
                      '&PRODUCT_NAME=' + ProductName +
                      '&range=' + Format(Range) +
                      '&startIndex=' + Format(StartIndex) +
                      '&searchText=' + SearchText;

        // Set up HTTP content
        Content.WriteFrom(RequestBody);
        Content.GetHeaders(Headers);
        Headers.Clear();
        Headers.Add('Content-Type', 'application/x-www-form-urlencoded');

        // Set up HTTP request (POST with form data)
        Request.Method := 'POST';
        Request.SetRequestUri(BaseUrl);
        Request.Content := Content;

        // Send request
        if Client.Send(Request, Response) then begin
            Response.Content().ReadAs(ResponseText);
            if Response.IsSuccessStatusCode() then begin
                // Parse the JSON response
                ResultObject.ReadFrom(ResponseText);
                if ResultObject.Get('count',ResultToken) then begin
                    SearchCount := ResultToken.AsValue().AsDecimal();
                    if SearchCount > 0 then
                    exit(true)
                    else
                        exit(false);
                end else begin
                    SearchCount := 0;
                    exit(false);
                end;
                exit(false);
            end else begin
                Error('Failed to search user. Status: %1. Response: %2', Response.HttpStatusCode(), ResponseText);
            end;
        end else begin
            Error('Failed to connect to Active Directory service for user search.');
        end;

        exit(false);
    end;

    procedure ModifyUser(SAMAccountName: Text; Mobile: Text; Department: Text): Boolean
    var
        Client: HttpClient;
        Request: HttpRequestMessage;
        Response: HttpResponseMessage;
        Content: HttpContent;
        Headers: HttpHeaders;
        ResponseText: Text;
        JsonArray: JsonArray;
        JsonObject: JsonObject;
        RequestBody: Text;
        AuthToken: Text;
        DomainName: Text;
        ProductName: Text;
        BaseUrl: Text;
        ADParam: Record "Active Directory Parameter";
    begin
        // Get configuration from parameters
        ADParam.Get();
        AuthToken := ADParam."Auth Token";
        DomainName := ADParam."Domain Name";
        ProductName := ADParam."Product Name";
        BaseUrl := ADParam."Base Url" + 'ModifyUser';

        // Build JSON object for the user modification
        JsonObject.Add('sAMAccountName', SAMAccountName);
        JsonObject.Add('mobile', Mobile);
        JsonObject.Add('department', Department);

        // Add to JSON array
        JsonArray.Add(JsonObject);

        // Build request body in form-urlencoded format
        RequestBody := 'AuthToken=' + AuthToken +
                      '&domainName=' + DomainName +
                      '&PRODUCT_NAME=' + ProductName +
                      '&inputFormat=' + Format(JsonArray);

        // Set up HTTP content
        Content.WriteFrom(RequestBody);
        Content.GetHeaders(Headers);
        Headers.Clear();
        Headers.Add('Content-Type', 'application/x-www-form-urlencoded');

        // Set up HTTP request
        Request.Method := 'POST';
        Request.SetRequestUri(BaseUrl);
        Request.Content := Content;

        // Send request
        if Client.Send(Request, Response) then begin
            Response.Content().ReadAs(ResponseText);
            if Response.IsSuccessStatusCode() then begin
                Message('User %1 modified successfully in Active Directory.', SAMAccountName);
                exit(true);
            end else begin
                Error('Failed to modify user %1. Status: %2. Response: %3', SAMAccountName, Response.HttpStatusCode(), ResponseText);
            end;
        end else begin
            Error('Failed to connect to Active Directory service for user modification.');
        end;

        exit(false);
    end;
    Local Procedure GetPrincipalUserName(FirstName:Text[50];MiddleName:Text[50]; LastName:Text[50];Domain:Text): Text
    var
        PrincipalUserName: Text;
        Factory: Codeunit IanSoftFactory;
    begin
        // Generate Principal User Name based on the provided names
        PrincipalUserName := Copystr(FirstName,1,1) +    LowerCase(LastName);
        if not SearchUser(PrincipalUserName) then begin
            exit(PrincipalUserName);
        end else begin
            // If the principal user name already exists, append a random number to make it unique
            PrincipalUserName := Copystr(FirstName,1,1)+ CopyStr(MiddleName,1,1) + LowerCase(LastName);
            if not SearchUser(PrincipalUserName) then
            exit(PrincipalUserName)
            else begin
                PrincipalUserName := LowerCase(FirstName) + LowerCase(LastName);
                exit(PrincipalUserName);
            end;
            if SearchUser(PrincipalUserName) then
                exit(PrincipalUserName)
            else
                Error('Failed to generate a unique principal user name for %1 %2', FirstName, LastName);
        end;
    end;

    procedure ShuffleString(Input: Text): Text
    var
        i, j : Integer;
        TempChar: Char;
        CharArray: array[250] of Char;
    begin
        for i := 1 to StrLen(Input) do
            CharArray[i] := Input[i];

        for i := StrLen(Input) downto 2 do begin
            j := GetRandomIndex(i);
            TempChar := CharArray[i];
            CharArray[i] := CharArray[j];
            CharArray[j] := TempChar;
        end;

        Input := '';
        for i := 1 to StrLen(Format(CharArray[i])) do
            Input += CharArray[i];

        exit(Input);
    end;

}
