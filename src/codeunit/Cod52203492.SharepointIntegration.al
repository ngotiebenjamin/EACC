codeunit 52203492 "Sharepoint Integration"
{
    trigger OnRun()
    begin

    end;

    Procedure GetAccessToken() Response: Text
    var
        BearerToken: Text;
        graph: Record "Microsoft Graph Setup";
        JsonObj: JsonObject;
        ResultObj: JsonObject;
        ResultJtoken: JsonToken;
        Contents: HttpContent;
        Headers: HttpHeaders;
        Client: HttpClient;
        ResponseMessage: HttpResponseMessage;
        httprequest: HttpRequestMessage;
        ContentText: Text;
        url: Text;
        BodyText: JsonArray;
        objbody: JsonObject;
        Body: Text;
        oauth2: Codeunit OAuth2;
        Scope: List of [Text];
        IdToken: Text;
        accesstoken: Text;
    begin

        Clear(objbody);
        Clear(BodyText);
        Clear(JsonObj);
        Clear(Headers);
        graph.Reset();
        graph.SetRange(Type, graph.Type::Sharepoint);
        if graph.FindFirst() then begin
            url := 'https://login.microsoftonline.com/' + graph."Tenant ID" + '/oauth2/token';
            Body := 'grant_type=client_credentials' + '&Client_id=' + graph."Client ID" + '&client_secret=' + graph."Client Secret" + '&resource=' + 'https://graph.microsoft.com';
            Contents.Clear();
            JsonObj.WriteTo(ContentText);
            ContentText := Body;
            Contents.WriteFrom(ContentText);
            Contents.GetHeaders(Headers);
            Headers.Remove('Content-Type');
            Headers.Remove('Charset');
            Headers.Add('Content-Type', 'application/x-www-form-urlencoded');
            if Client.Post(url, contents, ResponseMessage) then
                ResponseMessage.Content.ReadAs(Response);
            if ResponseMessage.IsSuccessStatusCode = false then
                Error(Response);
            Clear(ResultObj);
            ResultObj.ReadFrom(Response);
            ResultObj.get('access_token', ResultJtoken);
            Response := ResultJtoken.AsValue().AsText();
        end;
    end;
    procedure UploadFile(DocumentType: Enum "Attachment Document Type"; DocumentNo: Code[20]; Sharepoint: Record "Document Attachment") ItemId: Text
    var
        JsonObj: JsonObject;
        HttpClient: HttpClient;
        Headers: HttpHeaders;
        RequestMessage: HttpRequestMessage;
        RequestContent: HttpContent;
        ResponseMessage: HttpResponseMessage;
        JsonResponse: JsonObject;
        IsSucces: Boolean;
        ResponseText: Text;
        graph: Record "Microsoft Graph Setup";
        url: Text;
        Client: HttpClient;
        Contents: HttpContent;
        Response: Text;
        ResultJtoken: JsonToken;
        ResultObj: JsonObject;
        httprequest: HttpRequestMessage;
        ContentText: Text;
        FromFile: Text;
        Stream: InStream;
        Base64Convert: Codeunit "Base64 Convert";
        ContentSecreteText: SecretText;
        SiteId: Text;
        FolderId: Text;
        FileManagement: Codeunit "File Management";
        Size: Decimal;
        SizeToken: JsonToken;
        ParentId: Text;
        Attachmenturl: Text;
    begin
        FromFile := '';
        SiteId := '';
        FolderId := '';
        Size := 0;
        Clear(Stream);
        url := '';
        // if not FolderExists(DocumentType) then
        //     CreateSharepointFolder(DocumentType);
        graph.Reset();
        graph.SetRange(Type, graph.Type::Sharepoint);
        if graph.FindFirst() then begin
            graph.TestField(Resource);
            graph.TestField(Host);
            graph.TestField("Sharepoint Site");
            //  SiteId := GetSharepointParentID();
            FolderId := GetFolder(DocumentType, ParentId);
            if UploadIntoStream('Select a File', '', '', FromFile, Stream) then
                url := graph.Resource + 'drives/' + graph."Sharepoint Parent ID" + '/items/' + FolderId + ':/' + FromFile + ':/content'
            else
                exit;
            Clear(JsonObj);
            Contents.Clear();
            Contents.WriteFrom(Stream);
            Contents.GetHeaders(Headers);
            Headers.Remove('Content-Type');
            Headers.Remove('Charset');
            Headers.Add('Content-Type', 'text/plain');
            httpRequest.GetHeaders(Headers);
            httpRequest.Content(Contents);
            httpRequest.Method('PUT');
            client.Clear();
            Client.SetBaseAddress(url);
            Client.DefaultRequestHeaders.Add('Charset', 'utf-8');
            Client.DefaultRequestHeaders.Add('Authorization', GetAccessToken());
            if Client.Put(url, Contents, ResponseMessage) then
                ResponseMessage.Content.ReadAs(Response);
            if ResponseMessage.IsSuccessStatusCode = false then
                Error(Response);
            Clear(ResultObj);
            ResultObj.ReadFrom(Response);
            if ResultObj.get('id', ResultJtoken) then begin
                Response := ResultJtoken.AsValue().AsText();
                Clear(SizeToken);
                if ResultObj.Get('Size', SizeToken) then
                    Size := SizeToken.AsValue().AsDecimal();
                if ResultObj.Get('webUrl', ResultJtoken) then
                    Attachmenturl := ResultJtoken.AsValue().AsText();
                if ResultObj.Get('id', ResultJtoken) then
                    ItemId := ResultJtoken.AsValue().AsText();
                Sharepoint.Init();
                //SharePoint.InitFieldsFromRecRef(RecRef);
                Sharepoint."Item ID" := Response;
                Sharepoint."Document Type" := DocumentType;
                Sharepoint.Validate("File Extension", FileManagement.GetExtension(FromFile));
                Sharepoint."File Name" := CopyStr(FromFile, 1, MaxStrLen(Sharepoint."File Name"));
                Sharepoint."Folder ID" := FolderId;
                Sharepoint."Site ID" := graph."Sharepoint Site";
                SharePoint.webUrl := Attachmenturl;
                Sharepoint."Attached Date" := CurrentDateTime();
                Sharepoint.IsFile := true;
                Sharepoint.Size := Size;
                Sharepoint."Attached By" := UserSecurityId();
                if Sharepoint."Line No." <> 0 then
                    Sharepoint.Modify()
                else begin
                    Sharepoint.Insert(true);
                end;
            end;

            exit(Response);
        end;
    end;
    Procedure GetFolder(DocumentType: Enum "Attachment Document Type"; Var ParentId: Text) FolderId: Text
    var
        JsonObj: JsonObject;
        HttpClient: HttpClient;
        Headers: HttpHeaders;
        RequestMessage: HttpRequestMessage;
        RequestContent: HttpContent;
        ResponseMessage: HttpResponseMessage;
        JsonResponse: JsonObject;
        IsSucces: Boolean;
        ResponseText: Text;
        graph: Record "Microsoft Graph Setup";
        SharepointConfigurationSetup: Record "Sharepoint Configuration Setup";
        url: Text;
        Client: HttpClient;
        Contents: HttpContent;
        Response: Text;
        ResultJtoken: JsonToken;
        ResultObj: JsonObject;
        httprequest: HttpRequestMessage;
        ContentText: Text;
        ItemId: Text;
        ParentObj: JsonObject;
    begin
        url := '';
        graph.Reset();
        graph.SetRange(Type, graph.Type::Sharepoint);
        if graph.FindFirst() then begin
            graph.TestField(Resource);
            graph.TestField(Host);
            graph.TestField("Sharepoint Site");
            graph.TestField("Sharepoint Parent ID");
            graph.TestField("Sharepoint Parent Name");
            SharepointConfigurationSetup.Reset();
            SharepointConfigurationSetup.SetRange("Document Type", DocumentType);
            if not SharepointConfigurationSetup.FindFirst() then
                error('Document Type %1 not found in Sharepoint Configuration Setup', DocumentType)
            else begin
                SharepointConfigurationSetup.TestField("Parent Folder Name");
                //SharepointConfigurationSetup.TestField("Subfolder Name");
                if (SharepointConfigurationSetup."Parent Folder Id" <> '') and (SharepointConfigurationSetup."Subfolder Id" <> '') then begin
                    ParentId := SharepointConfigurationSetup."Parent Folder Id";
                    ItemId := SharepointConfigurationSetup."Subfolder Id";
                    exit(ItemId);
                end;
                //if SharepointConfigurationSetup."Subfolder Name" <> '' then
                url := graph.Resource + 'drives/' + graph."Sharepoint Parent ID" + '/root:/' + graph."Sharepoint Parent Name" + '/' + SharepointConfigurationSetup."Parent Folder Name" + '/' + SharepointConfigurationSetup."Subfolder Name";
                // else
                //     url := graph.Resource + 'drives/' + graph."Sharepoint Parent ID" + '/root:/' + graph."Sharepoint Parent Name" + '/' + SharepointConfigurationSetup."Parent Folder Name";

                ItemId := GetDriveItemid(url, Format(DocumentType), ParentId);

                if ItemId = '' then begin
                    ItemId := CreateItemFolder(url, Format(DocumentType), ParentId);
                end;
                SharepointConfigurationSetup."Parent Folder Id" := ParentId;
                SharepointConfigurationSetup."Subfolder Id" := ItemId;
                SharepointConfigurationSetup.Modify(true);
                exit(ItemId);
                //exit(url+'/'+format(DocumentType));
                //   exit(GetDriveItemid(url, ParentId));
            end;
        end;
    end;
    procedure CreateItemFolder(url: Text; FolderName: Text; Var ParentId: Text): Text
    var
        JsonObj: JsonObject;
        HttpClient: HttpClient;
        Headers: HttpHeaders;
        RequestMessage: HttpRequestMessage;
        RequestContent: HttpContent;
        ResponseMessage: HttpResponseMessage;
        JsonResponse: JsonObject;
        IsSucces: Boolean;
        JToken: JsonToken;
        ResponseText: Text;
        graph: Record "Microsoft Graph Setup";
        SharepointConfigurationSetup: Record "Sharepoint Configuration Setup";
        Client: HttpClient;
        Contents: HttpContent;
        Response: Text;
        ResultJtoken: JsonToken;
        ResultObj: JsonObject;
        httprequest: HttpRequestMessage;
        ContentText: Text;
        FolderJobj: JsonObject;
        ParentObj: JsonObject;
    begin
        graph.Reset();
        graph.SetRange(Type, graph.Type::Sharepoint);
        if graph.FindFirst() then begin
            graph.TestField(Resource);
            graph.TestField(Host);
            graph.TestField("Sharepoint Site");
            graph.TestField("Sharepoint Parent ID");
            graph.TestField("Sharepoint Parent Name");
            //  SharepointConfigurationSetup.Reset();
            //  SharepointConfigurationSetup.SetRange("Document Type", DocType);
            //SharepointConfigurationSetup.Findfirst();
            // url := StrSubstNo(CreateFolderUrl, graph."Sharepoint Parent ID", SharepointConfigurationSetup."Parent Folder Id");
            url := url + ':/children';
            Clear(JsonObj);
            JsonObj.Add('name', FolderName);
            JsonObj.Add('folder', FolderJobj);
            JsonObj.Add('@microsoft.graph.conflictBehavior', 'rename');
            JsonObj.WriteTo(ContentText);
            Contents.Clear();
            Contents.WriteFrom(ContentText);
            Contents.GetHeaders(Headers);
            Headers.Remove('Content-Type');
            Headers.Remove('Charset');
            Headers.Add('Content-Type', 'application/json');
            httpRequest.GetHeaders(Headers);
            httpRequest.Content(Contents);
            httpRequest.Method('GET');
            client.Clear();
            Client.SetBaseAddress(url);
            Client.DefaultRequestHeaders.Add('Charset', 'utf-8');
            Client.DefaultRequestHeaders.Add('Authorization', GetAccessToken());
            if Client.Post(url, Contents, ResponseMessage) then
                ResponseMessage.Content.ReadAs(Response);
            if ResponseMessage.IsSuccessStatusCode = false then
                Error(Response);
            Clear(ResultObj);
            ResultObj.ReadFrom(Response);
            ResultObj.get('id', ResultJtoken);
            Response := ResultJtoken.AsValue().AsText();
            ResultObj.get('parentReference', ResultJtoken);
            ParentObj := ResultJtoken.AsObject();
            if ParentObj.get('id', ResultJtoken) then
                ParentId := ResultJtoken.AsValue().AsText();
            exit(Response);
        end;
    end;
    procedure GetDriveItemid(SiteUrl: Text; FolderId: Text; Var ParentId: Text): Text
    var
        JsonObj: JsonObject;
        HttpClient: HttpClient;
        Headers: HttpHeaders;
        RequestMessage: HttpRequestMessage;
        RequestContent: HttpContent;
        ResponseMessage: HttpResponseMessage;
        JsonResponse: JsonObject;
        IsSucces: Boolean;
        ResponseText: Text;
        graph: Record "Microsoft Graph Setup";
        Client: HttpClient;
        Contents: HttpContent;
        Response: Text;
        ResultJtoken: JsonToken;
        ResultObj: JsonObject;
        httprequest: HttpRequestMessage;
        ContentText: Text;
        FromFile: Text;
        url: Text;
        ParentObj: JsonObject;
    begin
        url := SiteUrl;
        Contents.GetHeaders(Headers);
        Headers.Remove('Content-Type');
        Headers.Remove('Charset');
        Headers.Add('Content-Type', 'application/json');
        httpRequest.GetHeaders(Headers);
        httpRequest.Content(Contents);
        httpRequest.Method('GET');
        client.Clear();
        Client.SetBaseAddress(url);
        Client.DefaultRequestHeaders.Add('Charset', 'utf-8');
        Client.DefaultRequestHeaders.Add('Authorization', GetAccessToken());
        if Client.Get(url, ResponseMessage) then begin
            ResponseMessage.Content.ReadAs(Response);
            if ResponseMessage.IsSuccessStatusCode = false then
                exit('');
            //Error(Response);
            Clear(ResultObj);
            ResultObj.ReadFrom(Response);
            ResultObj.get('id', ResultJtoken);
            Response := ResultJtoken.AsValue().AsText();
            ResultObj.get('parentReference', ResultJtoken);
            ParentObj := ResultJtoken.AsObject();
            if ParentObj.get('id', ResultJtoken) then
                ParentId := ResultJtoken.AsValue().AsText();
            exit(Response);
        end;
    end;

    procedure GetDriveItemid(SiteUrl: Text; Var ParentId: Text): Text
    var
        JsonObj: JsonObject;
        HttpClient: HttpClient;
        Headers: HttpHeaders;
        RequestMessage: HttpRequestMessage;
        RequestContent: HttpContent;
        ResponseMessage: HttpResponseMessage;
        JsonResponse: JsonObject;
        IsSucces: Boolean;
        ResponseText: Text;
        graph: Record "Microsoft Graph Setup";
        Client: HttpClient;
        Contents: HttpContent;
        Response: Text;
        ResultJtoken: JsonToken;
        ResultObj: JsonObject;
        httprequest: HttpRequestMessage;
        ContentText: Text;
        FromFile: Text;
        url: Text;
        ParentObj: JsonObject;
    begin
        url := SiteUrl;
        Contents.GetHeaders(Headers);
        Headers.Remove('Content-Type');
        Headers.Remove('Charset');
        Headers.Add('Content-Type', 'application/json');
        httpRequest.GetHeaders(Headers);
        httpRequest.Content(Contents);
        httpRequest.Method('GET');
        client.Clear();
        Client.SetBaseAddress(url);
        Client.DefaultRequestHeaders.Add('Charset', 'utf-8');
        Client.DefaultRequestHeaders.Add('Authorization', GetAccessToken());
        if Client.Get(url, ResponseMessage) then begin
            ResponseMessage.Content.ReadAs(Response);
            if ResponseMessage.IsSuccessStatusCode = false then
                exit('');
            //Error(Response);
            Clear(ResultObj);
            ResultObj.ReadFrom(Response);
            ResultObj.get('id', ResultJtoken);
            Response := ResultJtoken.AsValue().AsText();
            ResultObj.get('parentReference', ResultJtoken);
            ParentObj := ResultJtoken.AsObject();
            if ParentObj.get('id', ResultJtoken) then
                ParentId := ResultJtoken.AsValue().AsText();
            exit(Response);
        end;
    end;
    //Return Base64
    procedure DownloadFileFromUrl(ContentUrl: Text): Text
    var
        JsonObj: JsonObject;
        HttpClient: HttpClient;
        Headers: HttpHeaders;
        RequestMessage: HttpRequestMessage;
        RequestContent: HttpContent;
        ResponseMessage: HttpResponseMessage;
        JsonResponse: JsonObject;
        IsSucces: Boolean;
        ResponseText: Text;
        graph: Record "Microsoft Graph Setup";
        Client: HttpClient;
        Contents: HttpContent;
        Response: Text;
        ResultJtoken: JsonToken;
        ResultObj: JsonObject;
        httprequest: HttpRequestMessage;
        ContentText: Text;
        Base64Convert: Codeunit "Base64 Convert";
        Base64Url: Text;
        Url: Text;
        SiteId: Text;
        strlength: Integer;
        ItemId: Text;
    begin
        Base64Url := Base64Convert.ToBase64(ContentUrl);
        graph.Reset();
        graph.SetRange(Type, graph.Type::Sharepoint);
        if graph.FindFirst() then begin
            graph.TestField(Resource);
            graph.TestField(Host);
            graph.TestField("Sharepoint Site");
            SiteId := graph."Sharepoint Parent ID";
            strlength := StrLen(Graph.Host);
            ContentUrl := DelStr(ContentUrl, 1, StrLength);

            Url := Graph.Resource + '/sites/' + SiteId + '/drives/items/' + ItemId + 'content';
            url := Graph.Resource + '/shares/' + ContentUrl + '/driveItem/content';
            //https://{site_url}/_api/web/GetFolderByServerRelativeUrl('Folder Name')/Files('{file_name}')/$value

            url := graph.Host + '_api/web/GetFolderByServerRelativeUrl(' +ContentUrl + ')';

            Contents.GetHeaders(Headers);
            Headers.Remove('Content-Type');
            Headers.Remove('Charset');
            Headers.Add('Content-Type', 'application/json');
            httpRequest.GetHeaders(Headers);
            httpRequest.Content(Contents);
            httpRequest.Method('GET');
            client.Clear();
            Client.SetBaseAddress(url);
            Client.DefaultRequestHeaders.Add('Charset', 'utf-8');
            Client.DefaultRequestHeaders.Add('Authorization', GetAccessToken());
            if Client.Get(url, ResponseMessage) then
                ResponseMessage.Content.ReadAs(Response);
            if ResponseMessage.IsSuccessStatusCode = false then
                Error(Response);
            Clear(ResultObj);
            ResultObj.ReadFrom(Response);
            ResultObj.get('id', ResultJtoken);
            Response := ResultJtoken.AsValue().AsText();
        end;
        exit(Response);
    end;
 procedure DownloadFile(ContentUrl: Text): Text
var
    graph: Record "Microsoft Graph Setup";
    HttpClient: HttpClient;
    ResponseMessage: HttpResponseMessage;
    ResponseText: Text;
    JsonObj: JsonObject;
    ResultJtoken: JsonToken;
    DriveId: Text;
    ItemId: Text;
    ApiUrl: Text;
    strlength:Integer;
    SiteId: Text;
begin
    // ContentUrl should be a server-relative path like: /Shared Documents/yourfile.pdf

    graph.Reset();
    graph.SetRange(Type, graph.Type::Sharepoint);
    if not graph.FindFirst() then
        Error('Microsoft Graph Setup not found.');
        siteId := graph."Sharepoint Parent ID";
       strlength := StrLen(Graph.Host);
            ContentUrl := DelStr(ContentUrl, 1, StrLength);

    // Get DriveId
    ApiUrl := graph.Resource + '/sites/' + graph."Sharepoint Parent ID" + '/drive';
    HttpClient.DefaultRequestHeaders.Clear();
    HttpClient.DefaultRequestHeaders.Add('Authorization', 'Bearer ' + GetAccessToken());
    if not HttpClient.Get(ApiUrl, ResponseMessage) then
        Error('Failed to get drive info.');
    ResponseMessage.Content.ReadAs(ResponseText);
    JsonObj.ReadFrom(ResponseText);
    if not JsonObj.Get('id', ResultJtoken) then
        Error('Drive ID not found.');
    DriveId := ResultJtoken.AsValue().AsText();
 ContentUrl := unencodeUrl(ContentUrl);
    // Get ItemId
   ApiUrl := graph.Resource + '/drives/' + DriveId + '/root:/' + ContentUrl;
   // ApiUrl := graph.Resource + '/sites/'+ SiteId + 'drive/root:/'+ ContentUrl ;
    if not HttpClient.Get(ApiUrl, ResponseMessage) then
        Error('Failed to get item info.');
    ResponseMessage.Content.ReadAs(ResponseText);
    JsonObj.ReadFrom(ResponseText);
    if not JsonObj.Get('id', ResultJtoken) then
        Error('Item ID not found.');
    ItemId := ResultJtoken.AsValue().AsText();

    // Download file content
    ApiUrl := graph.Resource + 'drives/' + DriveId + '/items/' + ItemId + '/content';
    if not HttpClient.Get(ApiUrl, ResponseMessage) then
        Error('Failed to download file.');
    if not ResponseMessage.IsSuccessStatusCode then
        Error('Failed to download file: %1', ResponseMessage.ReasonPhrase());

    ResponseMessage.Content.ReadAs(ResponseText);
    exit(ResponseText);
end;
local procedure UrlEncode(url: Text): Text
begin
    url := StrSubstNo(url, ' ', '%20');
    url := StrSubstNo(url, '#', '%23');
    url := StrSubstNo(url, '%', '%25');
    url := StrSubstNo(url, '&', '%26');
    url := StrSubstNo(url, '+', '%2B');
    url := StrSubstNo(url, '?', '%3F');
    url := StrSubstNo(url, '/', '%2F');
    url := StrSubstNo(url, '\\', '%5C');
    url := StrSubstNo(url, '"', '%22');
    url := StrSubstNo(url, '<', '%3C');
    url := StrSubstNo(url, '>', '%3E');
    url := StrSubstNo(url, '|', '%7C');
    exit(url);
end;
local procedure unencodeUrl(url: Text): Text
begin
    url := StrSubstNo(url, '%20', ' ');
    url := StrSubstNo(url, '%23', '#');
    url := StrSubstNo(url, '%25', '%');
    url := StrSubstNo(url, '%26', '&');
    url := StrSubstNo(url, '%2B', '+');
    url := StrSubstNo(url, '%3F', '?');
    url := StrSubstNo(url, '%2F', '/');
    url := StrSubstNo(url, '%5C', '\\');
    url := StrSubstNo(url, '%22', '"');
    url := StrSubstNo(url, '%3C', '<');
    url := StrSubstNo(url, '%3E', '>');
    url := StrSubstNo(url, '%7C', '|');
    exit(url);
end;

    procedure ExtractFilePathFromSharePointUrl(SharePointUrl: Text): Text
    var
        StartPos: Integer;
        EndPos: Integer;
        EncodedPath: Text;
        FilePath: Text;
    begin
        StartPos := StrPos(SharePointUrl, 'id=');
        if StartPos = 0 then
            Error('id parameter not found in URL.');
        StartPos := StartPos + 3;
        EndPos := StrPos(CopyStr(SharePointUrl, StartPos, MaxStrLen(SharePointUrl)), '&');
        if EndPos = 0 then
            EncodedPath := CopyStr(SharePointUrl, StartPos, MaxStrLen(SharePointUrl))
        else
            EncodedPath := CopyStr(SharePointUrl, StartPos, EndPos - 1);

        // Decode URL encoding
        FilePath := EncodedPath;
        FilePath := DelChr(FilePath, '=', '%'); // Remove any stray %
        FilePath := (EncodedPath);
        exit(FilePath);
    end;
    procedure DownloadFile(SiteId: Text; Itemid: Text; FileName: Text): Text
    var
        JsonObj: JsonObject;
        HttpClient: HttpClient;
        Headers: HttpHeaders;
        RequestMessage: HttpRequestMessage;
        RequestContent: HttpContent;
        ResponseMessage: HttpResponseMessage;
        JsonResponse: JsonObject;
        IsSucces: Boolean;
        ResponseText: Text;
        graph: Record "Microsoft Graph Setup";
        url: Text;
        Client: HttpClient;
        Contents: HttpContent;
        Response: Text;
        ResultJtoken: JsonToken;
        ResultObj: JsonObject;
        httprequest: HttpRequestMessage;
        ContentText: Text;
        FromFile: Text;
        Stream: InStream;
        Base64Convert: Codeunit "Base64 Convert";
        ContentSecreteText: SecretText;
        TempOutstream: OutStream;
        TempBlob: Codeunit "Temp Blob";
        Instr: InStream;
    begin
        url := '';
        graph.Reset();
        graph.SetRange(Type, graph.Type::Sharepoint);
        if graph.FindFirst() then begin
            graph.TestField(Resource);
            graph.TestField(Host);
            graph.TestField("Sharepoint Site");
            if SiteId = '' then
                SiteId := GetSharepointParentID();
            // url := graph.Resource + '/sites/' + SiteId + '/drive/items/' + Itemid + '/content';
            url := graph.Resource + '/sites/' + SiteId + '/drive/items/' + Itemid + '/content';
            // Contents.WriteFrom(ContentText);
            Contents.GetHeaders(Headers);
            Headers.Remove('Content-Type');
            Headers.Remove('Charset');
            Headers.Add('Content-Type', 'application/json');
            httpRequest.GetHeaders(Headers);
            httpRequest.Content(Contents);
            httpRequest.Method('GET');
            client.Clear();
            Client.SetBaseAddress(url);
            Client.DefaultRequestHeaders.Add('Charset', 'utf-8');
            Client.DefaultRequestHeaders.Add('Authorization', GetAccessToken());
            if Client.Get(url, ResponseMessage) then begin
                TempBlob.CreateInStream(Instr);
                ResponseMessage.Content.ReadAs(Instr);
                if DownloadFromStream(Instr, 'Downloading', '', '', FileName) then
                    Message('File Downloaded');
            end;
            if ResponseMessage.IsSuccessStatusCode = false then begin
                Error(Response);
            end;


        end;
    end;

     procedure GetSharepointParentID() Id: Text
    var
        HttpClient: HttpClient;
        Headers: HttpHeaders;
        RequestMessage: HttpRequestMessage;
        RequestContent: HttpContent;
        ResponseMessage: HttpResponseMessage;
        JsonResponse: JsonObject;
        IsSucces: Boolean;
        ResponseText: Text;
        graph: Record "Microsoft Graph Setup";
        url: Text;
        Client: HttpClient;
        Contents: HttpContent;
        Response: Text;
        ResultJtoken: JsonToken;
        ResultObj: JsonObject;
        httprequest: HttpRequestMessage;
        ContentText: Text;
        ResponseList: List of [Text];
        AuthToken: Text;
    begin
        url := '';
        graph.Reset();
        graph.SetRange(Type, graph.Type::Sharepoint);
        if graph.FindFirst() then begin
            graph.TestField(Resource);
            graph.TestField(Host);
            graph.TestField("Sharepoint Site");
            // url := graph.Resource + '/sites/' + graph.Host + ':/' + graph."Sharepoint Site";
            url := graph."Sharepoint Site";
            Contents.GetHeaders(Headers);
            Headers.Remove('Content-Type');
            Headers.Remove('Charset');
            Headers.Add('Content-Type', 'application/json');
            httpRequest.GetHeaders(Headers);
            httpRequest.Content(Contents);
            httpRequest.Method('GET');
            client.Clear();
            Client.SetBaseAddress(url);
            Client.DefaultRequestHeaders.Add('Charset', 'utf-8');
            AuthToken := GetAccessToken();
            Client.DefaultRequestHeaders.Add('Authorization', AuthToken);
            if Client.Get(url, ResponseMessage) then
                ResponseMessage.Content.ReadAs(Response);
            if ResponseMessage.IsSuccessStatusCode = false then
                Error(Response);
            Clear(ResultObj);
            ResultObj.ReadFrom(Response);
            ResultObj.get('id', ResultJtoken);
            Response := ResultJtoken.AsValue().AsText();
            ID := '';
            ID := SelectStr(2, Response);
            graph."Sharepoint Parent ID" := Id;
            graph.Modify();
            exit(Id);
        end;
    end;
    //Upload to applicant folder
    procedure UploadApplicantFile(ApplicantNo: Code[20]) url: Text;
    var
        FromFile: Text;
        Stream: InStream;
        Base64Convert: Codeunit "Base64 Convert";
    begin
        if UploadIntoStream('Select a File', '', '', FromFile, Stream) then begin
            url := UploadRecruitmentSiteFile(Base64Convert.ToBase64(Stream, false), ApplicantNo, FromFile);
            // UploadRecruitmentFile(Base64Convert.ToBase64(Stream,false), ApplicantNo, FromFile);
        end;
    end;

    procedure UploadRecruitmentSiteFile(Base64File: Text; ApplicantNo: Code[20]; FileName: Text): Text
    var
        JsonObj: JsonObject;
        HttpClient: HttpClient;
        Headers: HttpHeaders;
        RequestMessage: HttpRequestMessage;
        RequestContent: HttpContent;
        ResponseMessage: HttpResponseMessage;
        JsonResponse: JsonObject;
        IsSucces: Boolean;
        ResponseText: Text;
        graph: Record "Microsoft Graph Setup";
        url: Text;
        Client: HttpClient;
        Contents: HttpContent;
        Response: Text;
        ResultJtoken: JsonToken;
        ResultObj: JsonObject;
        httprequest: HttpRequestMessage;
        ContentText: Text;

        Stream: InStream;
        Base64Convert: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        Outs: OutStream;
        ContentSecreteText: SecretText;
        SiteId: Text;
        Attachmenturl: Text;
        FolderId: Text;
        ParentId: Text;
    begin
        SiteId := '';
        FolderId := '';
        Clear(Stream);
        url := '';
        graph.Reset();
        graph.SetRange(Type, graph.Type::Sharepoint);
        if graph.FindFirst() then begin
            graph.TestField(Resource);
            graph.TestField(Host);
            SiteId := graph."Sharepoint Parent ID";
            if SiteId = '' then
                SiteId := GetSharepointParentID();
            graph.TestField("Sharepoint Site");
            FolderId := GetSiteFolder(ApplicantNo, ParentId);
            // if UploadIntoStream('Select a File', '', '', FromFile, Stream) then
            url := graph.Resource + '/sites/' + SiteId + '/drive/items/' + FolderId + ':/' + FileName + ':/content';
            // else
            //     exit;

            TempBlob.CreateOutStream(Outs);
            TempBlob.CreateInStream(Stream);
            Base64Convert.FromBase64(Base64File, Outs);
            Clear(JsonObj);
            Contents.Clear();
            Contents.WriteFrom(Stream);
            Contents.GetHeaders(Headers);
            Headers.Remove('Content-Type');
            Headers.Remove('Charset');
            Headers.Add('Content-Type', 'application/json');
            httpRequest.GetHeaders(Headers);
            httpRequest.Content(Contents);
            httpRequest.Method('PUT');
            client.Clear();
            Client.SetBaseAddress(url);
            Client.DefaultRequestHeaders.Add('Charset', 'utf-8');
            Client.DefaultRequestHeaders.Add('Authorization', GetAccessToken());
            if Client.Put(url, Contents, ResponseMessage) then
                ResponseMessage.Content.ReadAs(Response);
            if ResponseMessage.IsSuccessStatusCode = false then
                Error(Response);
            Clear(ResultObj);
            ResultObj.ReadFrom(Response);
            if ResultObj.get('id', ResultJtoken) then begin
                Response := ResultJtoken.AsValue().AsText();

                if ResultObj.Get('webUrl', ResultJtoken) then
                    Attachmenturl := ResultJtoken.AsValue().AsText();
                exit(Attachmenturl);
            end;
        end;
    end;

    Procedure GetSiteFolder(FolderName: Text; ParentId: Text) FolderId: Text
    var
        JsonObj: JsonObject;
        HttpClient: HttpClient;
        Headers: HttpHeaders;
        RequestMessage: HttpRequestMessage;
        RequestContent: HttpContent;
        ResponseMessage: HttpResponseMessage;
        JsonResponse: JsonObject;
        IsSucces: Boolean;
        ResponseText: Text;
        graph: Record "Microsoft Graph Setup";
        url: Text;
        Client: HttpClient;
        Contents: HttpContent;
        Response: Text;
        ResultJtoken: JsonToken;
        ResultObj: JsonObject;
        httprequest: HttpRequestMessage;
        ContentText: Text;
        SiteId: Text;
    begin
        url := '';
        graph.Reset();
        graph.SetRange(Type, graph.Type::Sharepoint);
        if graph.FindFirst() then begin
            graph.TestField(Resource);
            graph.TestField(Host);
            graph.TestField("Sharepoint Site");
            SiteId := graph."Sharepoint Parent ID";
            if SiteId = '' then
                SiteId := GetSharepointParentID();
            url := graph.Resource + '/sites/' + SiteId + '/drive/root:/' + FolderName + '/';
            // Contents.WriteFrom(ContentText);
            Contents.GetHeaders(Headers);
            Headers.Remove('Content-Type');
            Headers.Remove('Charset');
            Headers.Add('Content-Type', 'application/json');
            httpRequest.GetHeaders(Headers);
            httpRequest.Content(Contents);
            httpRequest.Method('GET');
            client.Clear();
            Client.SetBaseAddress(url);
            Client.DefaultRequestHeaders.Add('Charset', 'utf-8');
            Client.DefaultRequestHeaders.Add('Authorization', GetAccessToken());
            if Client.Get(url, ResponseMessage) then
                ResponseMessage.Content.ReadAs(Response);
            if ResponseMessage.IsSuccessStatusCode = false then begin
                exit(CreateSharepointFolder(FolderName, ParentId));
                Clear(ResultObj);
                ResultObj.ReadFrom(Response);
                ResultObj.get('error', ResultJtoken);

                ResultObj.WriteTo(Response);
                exit(Response);
                // Response := ResultJtoken.AsValue().AsText();
                // exit(Response);
                //returns 'itemNotFound'
            end;
            Clear(ResultObj);
            ResultObj.ReadFrom(Response);
            ResultObj.get('id', ResultJtoken);
            Response := ResultJtoken.AsValue().AsText();
            exit(Response);

        end;
    end;

    local procedure CreateSharepointFolder(FolderName: Text; ParentId: Text) FolderId: Text
    var
        JsonObj: JsonObject;
        HttpClient: HttpClient;
        Headers: HttpHeaders;
        RequestMessage: HttpRequestMessage;
        RequestContent: HttpContent;
        ResponseMessage: HttpResponseMessage;
        JsonResponse: JsonObject;
        IsSucces: Boolean;
        JToken: JsonToken;
        ResponseText: Text;
        graph: Record "Microsoft Graph Setup";
        url: Text;
        Client: HttpClient;
        Contents: HttpContent;
        Response: Text;
        ResultJtoken: JsonToken;
        ResultObj: JsonObject;
        httprequest: HttpRequestMessage;
        ContentText: Text;
        FolderJobj: JsonObject;
        SiteId: Text;
    begin
        url := '';
        graph.Reset();
        graph.SetRange(Type, graph.Type::Sharepoint);
        if graph.FindFirst() then begin
            graph.TestField(Resource);
            graph.TestField(Host);
            graph.TestField("Sharepoint Site");
            SiteId := graph."Sharepoint Parent ID";
            if SiteId = '' then
                SiteId := GetSharepointParentID();
            url := graph.Resource + '/sites/' + SiteId + '/drive/items/';
            Clear(JsonObj);
            JsonObj.Add('name', FolderName);
            JsonObj.Add('folder', FolderJobj);
            JsonObj.Add('@microsoft.graph.conflictBehavior', 'rename');
            JsonObj.WriteTo(ContentText);
            Contents.Clear();
            Contents.WriteFrom(ContentText);
            Contents.GetHeaders(Headers);
            Headers.Remove('Content-Type');
            Headers.Remove('Charset');
            Headers.Add('Content-Type', 'application/json');
            httpRequest.GetHeaders(Headers);
            httpRequest.Content(Contents);
            httpRequest.Method('GET');
            client.Clear();
            Client.SetBaseAddress(url);
            Client.DefaultRequestHeaders.Add('Charset', 'utf-8');
            Client.DefaultRequestHeaders.Add('Authorization', GetAccessToken());
            if Client.Post(url, Contents, ResponseMessage) then
                ResponseMessage.Content.ReadAs(Response);
            if ResponseMessage.IsSuccessStatusCode = false then
                Error(Response);
            Clear(ResultObj);
            ResultObj.ReadFrom(Response);
            ResultObj.get('id', ResultJtoken);
            Response := ResultJtoken.AsValue().AsText();
            exit(Response);
        end;
    end;

   procedure UploadRecruitmentFile(Base64File:Text;ApplicantNo:Code[20];FileName:Text): Text
    var
        JsonObj: JsonObject;
        HttpClient: HttpClient;
        Headers: HttpHeaders;
        RequestMessage: HttpRequestMessage;
        RequestContent: HttpContent;
        ResponseMessage: HttpResponseMessage;
        JsonResponse: JsonObject;
        IsSucces: Boolean;
        ResponseText: Text;
        graph: Record "Microsoft Graph Setup";
        url: Text;
        Client: HttpClient;
        Contents: HttpContent;
        Response: Text;
        ResultJtoken: JsonToken;
        ResultObj: JsonObject;
        httprequest: HttpRequestMessage;
        ContentText: Text;
        FromFile: Text;
        Stream: InStream;
        Base64Convert: Codeunit "Base64 Convert";
        ContentSecreteText: SecretText;
        SiteId: Text;
        Attachmenturl : Text;
        FolderId: Text;
        ParentId: Text;
        begin
            FromFile := '';
        SiteId := '';
        FolderId := '';
        Clear(Stream);
        url := '';
        graph.Reset();
        graph.SetRange(Type, graph.Type::Sharepoint);
        if graph.FindFirst() then begin
            graph.TestField(Resource);
            graph.TestField(Host);
            // SiteId := graph."Sharepoint Site";
            //    if SiteId = '' then
            //     SiteId := GetSharepointParentID();
            // graph.TestField("Sharepoint Site");
            FolderId := GetFolder(ApplicantNo, ParentId);
           // if UploadIntoStream('Select a File', '', '', FromFile, Stream) then
                url := graph.Resource + 'drives/' + graph."Sharepoint Parent ID" + '/items/' + FolderId + ':/' + FromFile + ':/content';
            // else
            //     exit;
            Clear(JsonObj);
            Contents.Clear();
            Contents.WriteFrom(Stream);
            Contents.GetHeaders(Headers);
            Headers.Remove('Content-Type');
            Headers.Remove('Charset');
            Headers.Add('Content-Type', 'text/plain');
            httpRequest.GetHeaders(Headers);
            httpRequest.Content(Contents);
            httpRequest.Method('PUT');
            client.Clear();
            Client.SetBaseAddress(url);
            Client.DefaultRequestHeaders.Add('Charset', 'utf-8');
            Client.DefaultRequestHeaders.Add('Authorization', GetAccessToken());
            if Client.Put(url, Contents, ResponseMessage) then
                ResponseMessage.Content.ReadAs(Response);
            if ResponseMessage.IsSuccessStatusCode = false then
                Error(Response);
            Clear(ResultObj);
            ResultObj.ReadFrom(Response);
            if ResultObj.get('id', ResultJtoken) then begin
                Response := ResultJtoken.AsValue().AsText();

                if ResultObj.Get('webUrl', ResultJtoken) then
                    Attachmenturl := ResultJtoken.AsValue().AsText();
                    exit(Attachmenturl);
                end;
            end;
        end;

        Procedure GetFolder(ApplicantNo:Code[20]; Var ParentId: Text) FolderId: Text
    var
        JsonObj: JsonObject;
        HttpClient: HttpClient;
        Headers: HttpHeaders;
        RequestMessage: HttpRequestMessage;
        RequestContent: HttpContent;
        ResponseMessage: HttpResponseMessage;
        JsonResponse: JsonObject;
        IsSucces: Boolean;
        ResponseText: Text;
        graph: Record "Microsoft Graph Setup";
        SharepointConfigurationSetup: Record "Sharepoint Configuration Setup";
        url: Text;
        Client: HttpClient;
        Contents: HttpContent;
        Response: Text;
        ResultJtoken: JsonToken;
        ResultObj: JsonObject;
        httprequest: HttpRequestMessage;
        ContentText: Text;
        ItemId: Text;
        ParentObj: JsonObject;
    begin
        url := '';
        graph.Reset();
        graph.SetRange(Type, graph.Type::Sharepoint);
        if graph.FindFirst() then begin
            graph.TestField(Resource);
            graph.TestField(Host);
            graph.TestField("Sharepoint Site");
            graph.TestField("Sharepoint Parent ID");
            graph.TestField("Sharepoint Parent Name");

                url := graph.Resource + 'drives/' + graph."Sharepoint Parent ID" + '/root:/' + graph."Sharepoint Parent Name" + '/' + ApplicantNo;

                ItemId := GetDriveItemid(url, ApplicantNo, ParentId);

                if ItemId = '' then begin
                    ItemId := CreateItemFolder(url, ApplicantNo, ParentId);
                end;
                exit(ItemId);
        end;
    end;

}