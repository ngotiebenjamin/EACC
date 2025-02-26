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
            // JsonObj.Add('grant_type', 'client_credentials');
            // JsonObj.Add('client_id', graph."Client ID");
            // JsonObj.Add('client_secret', graph."Client Secret");
            // JsonObj.Add('resource', 'https://graph.microsoft.com');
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
    begin
        url := '';
        graph.Reset();
        graph.SetRange(Type, graph.Type::Sharepoint);
        if graph.FindFirst() then begin
            graph.TestField(Resource);
            graph.TestField(Host);
            graph.TestField("Sharepoint Site");
            url := graph.Resource + '/sites/' + graph.Host + ':/' + graph."Sharepoint Site";

            //Contents.WriteFrom(ContentText);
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
            ID := '';
            ID := SelectStr(2, Response);
            graph."Sharepoint Parent ID" := Id;
            graph.Modify();
            exit(Id);
        end;
    end;

    Procedure GetFolder(DocumentType: Enum "Attachment Document Type") FolderId: Text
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
    begin
        url := '';
        graph.Reset();
        graph.SetRange(Type, graph.Type::Sharepoint);
        if graph.FindFirst() then begin
            graph.TestField(Resource);
            graph.TestField(Host);
            graph.TestField("Sharepoint Site");
            url := graph.Resource + '/sites/' + GetSharepointParentID() + '/drive/root:/' + format(DocumentType) + '/';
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
                Clear(ResultObj);
                ResultObj.ReadFrom(Response);
                ResultObj.get('code', ResultJtoken);
                Response := ResultJtoken.AsValue().AsText();
                exit(Response);
                //returns 'itemNotFound'
            end;
            Clear(ResultObj);
            ResultObj.ReadFrom(Response);
            ResultObj.get('id', ResultJtoken);
            Response := ResultJtoken.AsValue().AsText();
            exit(Response);

        end;
    end;

    Procedure FolderExists(DocumentType: Enum "Attachment Document Type"): Boolean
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
    begin
        url := '';
        graph.Reset();
        graph.SetRange(Type, graph.Type::Sharepoint);
        if graph.FindFirst() then begin
            graph.TestField(Resource);
            graph.TestField(Host);
            graph.TestField("Sharepoint Site");
            url := graph.Resource + '/sites/' + GetSharepointParentID() + '/drive/root:/' + format(DocumentType) + '/';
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
                exit(false);
            end;
            Clear(ResultObj);
            ResultObj.ReadFrom(Response);
            if ResultObj.get('id', ResultJtoken) then
                exit(true);
            // Response := ResultJtoken.AsValue().AsText();
            // exit(Response);

        end;
    end;

    procedure CreateSharepointFolder(DocumentType: Enum "Attachment Document Type") FolderId: Text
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
    begin
        url := '';
        graph.Reset();
        graph.SetRange(Type, graph.Type::Sharepoint);
        if graph.FindFirst() then begin
            graph.TestField(Resource);
            graph.TestField(Host);
            graph.TestField("Sharepoint Site");
            url := graph.Resource + '/sites/' + GetSharepointParentID() + '/drive/items/';
            Clear(JsonObj);
            JsonObj.Add('name', Format(DocumentType));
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

    procedure CreateSharepointSubfolder()
    begin

    end;

    procedure UploadFile(DocumentType: Enum "Attachment Document Type"; DocumentNo: Code[20]; Sharepoint: Record "Sharepoint Documents") ItemId: Text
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
    begin
        FromFile := '';
        SiteId := '';
        FolderId := '';
        Size := 0;
        Clear(Stream);
        url := '';
        if not FolderExists(DocumentType) then
            CreateSharepointFolder(DocumentType);
        graph.Reset();
        graph.SetRange(Type, graph.Type::Sharepoint);
        if graph.FindFirst() then begin
            graph.TestField(Resource);
            graph.TestField(Host);
            graph.TestField("Sharepoint Site");
            SiteId := GetSharepointParentID();
            FolderId := GetFolder(DocumentType);
            if UploadIntoStream('Select a File', '', '', FromFile, Stream) then
                url := graph.Resource + '/sites/' + SiteId + '/drive/items/' + FolderId + ':/' + FromFile + ':/content';
            Clear(JsonObj);
            Contents.Clear();
            // Contents.WriteFrom(Base64Convert.ToBase64(Stream));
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
                Sharepoint.Init();
                Sharepoint."Item ID" := Response;
                Sharepoint."Document Type" := DocumentType;
                Sharepoint.Validate(mimeType, FileManagement.GetExtension(FromFile));
                Sharepoint.Name := CopyStr(FromFile, 1, MaxStrLen(Sharepoint.Name));
                Sharepoint."Folder ID" := FolderId;
                Sharepoint."Site ID" := SiteId;
                Sharepoint.IsFile := true;
                Sharepoint.Size := Size;
                Sharepoint."Attached By" := UserId;
                Sharepoint.createdDateTime := CreateDateTime(Today, Time);
                Sharepoint.Modify();
            end;

            exit(Response);
        end;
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

    procedure GetItem(SiteId: Text; Itemid: Text; FileName: Text): Text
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
            url := graph.Resource + '/sites/' + SiteId + '/drive/items/' + Itemid;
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
                Error(Response);
            end;
            Clear(ResultObj);
            ResultObj.ReadFrom(Response);
            if ResultObj.get('@microsoft.graph.downloadUrl', ResultJtoken) then
                Response := ResultJtoken.AsValue().AsText();

            exit(Response);

        end;
    end;

    procedure PreviewItem(SiteId: Text; Itemid: Text; FileName: Text): Text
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
            url := graph.Resource + '/sites/' + SiteId + '/drive/items/' + Itemid + '/preview';

            Clear(JsonObj);
            JsonObj.Add('Page', '1');
            JsonObj.WriteTo(ContentText);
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
            if ResponseMessage.IsSuccessStatusCode = false then begin
                Error(Response);
            end;
            Clear(ResultObj);
            ResultObj.ReadFrom(Response);
            if ResultObj.get('getUrl', ResultJtoken) then
                Response := ResultJtoken.AsValue().AsText();
            exit(Response);

        end;
    end;

    var
        DrivesUrl: Label 'https://graph.microsoft.com/v1.0/drives', Locked = true;
        DrivesItemsUrl: Label 'https://graph.microsoft.com/v1.0/drives/%1/root/children', Comment = '%1 = Drive ID', Locked = true;
        DrivesChildItemsUrl: Label 'https://graph.microsoft.com/v1.0/drives/%1/items/%2/children', Comment = '%1 = Drive ID, %2 = Item ID', Locked = true;
        UploadUrl: Label 'https://graph.microsoft.com/v1.0/drives/%1/items/root:/%2:/content', Comment = '%1 = Drive ID, %2 = File Name', Locked = true;
        DownloadUrl: Label 'https://graph.microsoft.com/v1.0/drives/%1/items/%2/content', Comment = '%1 = Drive ID, %2 = Item ID', Locked = true;
        DeleteUrl: Label 'https://graph.microsoft.com/v1.0/drives/%1/items/%2', Comment = '%1 = Drive ID, %2 = Item ID', Locked = true;
        CreateFolderUrl: Label 'https://graph.microsoft.com/v1.0/drives/%1/items/%2/children', Comment = '%1 = Drive ID, %2 = Item ID', Locked = true;
        CreateRootFolderUrl: Label 'https://graph.microsoft.com/v1.0/drives/%1/root/children', Comment = '%1 = Drive ID', Locked = true;
}
