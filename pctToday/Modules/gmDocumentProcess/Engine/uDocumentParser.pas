unit uDocumentParser;

interface

uses
  System.SysUtils,
  uTypes;

type
  TDocumentParser = class
  private
    procedure ParseGreenFolder(
      const AFileName: string;
      var ADoc: TDocumentInfo);

    procedure ParseWorkOrder(
      const AFileName: string;
      var ADoc: TDocumentInfo);

    procedure ParseCustomApp(
      const AFileName: string;
      var ADoc: TDocumentInfo);

    procedure ParseSurvey(
      const AFileName: string;
      var ADoc: TDocumentInfo);

  public
    function Parse(
      const AFullPath: string): TDocumentInfo;
  end;

implementation

uses
  System.IOUtils,
  System.StrUtils,
  System.RegularExpressions,
  uDocumentProcessEngine;

{ TDocumentParser }

function TDocumentParser.Parse(
  const AFullPath: string): TDocumentInfo;
var
  FileName: string;
begin
  FillChar(Result, SizeOf(Result), 0);

  FileName := TPath.GetFileName(AFullPath);

  Result.FileName := FileName;
  Result.FullPath := AFullPath;

  if StartsText('GRN', FileName) then
  begin
    ParseGreenFolder(FileName, Result);
    Exit;
  end;

  if StartsText('WO', FileName) then
  begin
    ParseWorkOrder(FileName, Result);
    Exit;
  end;

  if StartsText('CA', FileName) then
  begin
    ParseCustomApp(FileName, Result);
    Exit;
  end;

  if StartsText('SUR', FileName) then
  begin
    ParseSurvey(FileName, Result);
    Exit;
  end;

  Result.DocumentType := dtUnknown;

  raise Exception.CreateFmt(
    'Unknown document type: %s',
    [FileName]);
  end;

procedure TDocumentParser.ParseGreenFolder(
  const AFileName: string;
  var ADoc: TDocumentInfo);
var
  M: TMatch;
begin

  //
  // Supports:
  //
  // grn62940.pdf
  // grn51022-A REDBOOK.pdf
  // grn37918-1B REDBOOK.pdf
  // grn63078-ACV REDBOOK.pdf
  // grn44531-R.pdf
  //

  M := TRegEx.Match(
         AFileName,
         '^grn(\d+)(?:-([A-Za-z0-9]+))?',
         [roIgnoreCase]);

  if not M.Success then
    raise Exception.CreateFmt(
      'Invalid Green Folder filename: %s',
      [AFileName]);

  ADoc.DocumentType := dtGreenFolder;

  ADoc.JobNumber :=
    StrToInt(M.Groups[1].Value);

  ADoc.DocumentID :=
    M.Groups[1].Value;

  if (M.Groups.Count > 2) and
     (Trim(M.Groups[2].Value) <> '') then
    ADoc.Part :=
      UpperCase(
        Trim(M.Groups[2].Value))
  else
    ADoc.Part := '';
end;

procedure TDocumentParser.ParseWorkOrder(
  const AFileName: string;
  var ADoc: TDocumentInfo);
var
  M: TMatch;
begin

  //
  // Supports:
  //
  // wo104411.pdf
  // wo103116.pdf
  //

  M := TRegEx.Match(
         AFileName,
         '^wo(\d+)',
         [roIgnoreCase]);

  if not M.Success then
    raise Exception.CreateFmt(
      'Invalid Work Order filename: %s',
      [AFileName]);

  ADoc.DocumentType := dtWorkOrder;

  ADoc.DocumentID :=
    M.Groups[1].Value;

  ADoc.JobNumber := 0;
  ADoc.Part := '';
end;

procedure TDocumentParser.ParseCustomApp(
  const AFileName: string;
  var ADoc: TDocumentInfo);
var
  M: TMatch;
begin

  //
  // Supports:
  //
  // ca43232.pdf
  // ca43173.pdf
  //

  M := TRegEx.Match(
         AFileName,
         '^ca(\d+)',
         [roIgnoreCase]);

  if not M.Success then
    raise Exception.CreateFmt(
      'Invalid Custom App filename: %s',
      [AFileName]);

  ADoc.DocumentType := dtCustomApp;

  ADoc.DocumentID :=
    M.Groups[1].Value;

  ADoc.JobNumber := 0;
  ADoc.Part := '';
end;

procedure TDocumentParser.ParseSurvey(const AFileName: string;
  var ADoc: TDocumentInfo);
var
  M: TMatch;
begin
  M := TRegEx.Match(
         AFileName,
         '^sur(\d+)',
         [roIgnoreCase]);

  if not M.Success then
    raise Exception.CreateFmt(
      'Invalid Customer Survey filename: %s',
      [AFileName]);

  ADoc.DocumentType := dtSurvey;

  ADoc.DocumentID :=
    M.Groups[1].Value;

  ADoc.JobNumber := 0;
  ADoc.Part := '';
end;

end.
