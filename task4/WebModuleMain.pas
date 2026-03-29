unit WebModuleMain;

interface

uses
  System.SysUtils, System.Classes, Web.HTTPApp,
  FireDAC.Comp.Client, FireDAC.Stan.Def, FireDAC.Stan.Async,
  FireDAC.DApt, FireDAC.Phys, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef;

type
  TMainWebModule = class(TWebModule)
    procedure WebModuleDefaultHandlerAction(Sender: TObject;
      Request: TWebRequest; Response: TWebResponse; var Handled: Boolean);
  private
    function BuildToursJson: string;
  public
  end;

var
  WebModuleClass: TComponentClass = TMainWebModule;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

function JsonEscape(const S: string): string;
begin
  Result := StringReplace(S, '\', '\\', [rfReplaceAll]);
  Result := StringReplace(Result, '"', '\"', [rfReplaceAll]);
  Result := StringReplace(Result, sLineBreak, '\n', [rfReplaceAll]);
end;

function TMainWebModule.BuildToursJson: string;
var
  Conn: TFDConnection;
  Qry: TFDQuery;
  FirstItem: Boolean;
begin
  Result := '[';
  FirstItem := True;

  Conn := TFDConnection.Create(nil);
  Qry := TFDQuery.Create(nil);
  try
    Conn.LoginPrompt := False;
    Conn.Params.DriverID := 'MSSQL';
    Conn.Params.Values['Server'] := '.\SQLEXPRESS';
    Conn.Params.Values['Database'] := 'TourismWeb';
    Conn.Params.Values['OSAuthent'] := 'Yes';

    Qry.Connection := Conn;
    Conn.Connected := True;

    Qry.SQL.Text :=
      'SELECT t.TourID, t.TourName, c.CountryName, t.DurationDays, t.Price ' +
      'FROM Tours t INNER JOIN Countries c ON t.CountryID = c.CountryID ' +
      'ORDER BY t.TourID';

    Qry.Open;
    while not Qry.Eof do
    begin
      if not FirstItem then
        Result := Result + ',';

      Result := Result +
        Format('{"id":%d,"tour":"%s","country":"%s","days":%d,"price":%s}',
          [Qry.FieldByName('TourID').AsInteger,
           JsonEscape(Qry.FieldByName('TourName').AsString),
           JsonEscape(Qry.FieldByName('CountryName').AsString),
           Qry.FieldByName('DurationDays').AsInteger,
           StringReplace(Qry.FieldByName('Price').AsString, ',', '.', [rfReplaceAll])]);

      FirstItem := False;
      Qry.Next;
    end;
    Result := Result + ']';
  finally
    Qry.Free;
    Conn.Free;
  end;
end;

procedure TMainWebModule.WebModuleDefaultHandlerAction(Sender: TObject;
  Request: TWebRequest; Response: TWebResponse; var Handled: Boolean);
begin
  Handled := True;

  if SameText(Request.PathInfo, '/api/tours') then
  begin
    Response.ContentType := 'application/json; charset=utf-8';
    Response.Content := BuildToursJson;
  end
  else
  begin
    Response.ContentType := 'text/html; charset=utf-8';
    Response.Content :=
      '<!DOCTYPE html>' +
      '<html><head><meta charset="utf-8"><title>TourismWeb</title></head>' +
      '<body>' +
      '<h1>TourismWeb</h1>' +
      '<p>Демо WEB-приложение на Delphi WebBroker + IIS + MS SQL Server.</p>' +
      '<p>JSON API: <a href="/api/tours">/api/tours</a></p>' +
      '</body></html>';
  end;
end;

end.
