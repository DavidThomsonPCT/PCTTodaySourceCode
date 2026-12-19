unit ufrmImportTaxRates;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxButtons, dxBarBuiltInMenu, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxPC, cxCurrencyEdit, ShellAPI,
  cxLabel;

type
  TListBox = class(Vcl.StdCtrls.TListBox)
  protected
    procedure WMDropFiles(var Message: TWMDropFiles); message WM_DROPFILES;
    procedure CreateWnd; override;
    procedure DestroyWnd; override;
  end;

type
  TfrmImportTaxRates = class(TForm)
    pnlTaxUploader: TJvCaptionPanel;
    cxPageControl1: TcxPageControl;
    tsImportData: TcxTabSheet;
    pnlGrid: TPanel;
    grd: TcxGrid;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    dsImport: TDataSource;
    tvState: TcxGridDBColumn;
    tvZipCode: TcxGridDBColumn;
    tvTaxRegionName: TcxGridDBColumn;
    tvEstimatedCombinedRate: TcxGridDBColumn;
    tvStateRate: TcxGridDBColumn;
    tvEstimatedCountyRate: TcxGridDBColumn;
    tvEstimatedCityRate: TcxGridDBColumn;
    tvEstimatedSpecialRate: TcxGridDBColumn;
    tvRiskLevel: TcxGridDBColumn;
    tvImportedDate: TcxGridDBColumn;
    datImport: TFDMemTable;
    Panel1: TPanel;
    lbFileList: TListBox;
    btnImport: TcxButton;
    cxLabel1: TcxLabel;
    datSalesTax: TFDQuery;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    tbPCT: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    Separator1: TToolButton;
    procedure btnImportClick(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure LoadCSVToMemTable(const AFileName: string; AMemTable: TFDMemTable);
    procedure UpdateDatabaseFromMemTable;
  public
    { Public declarations }
  end;

var
  frmImportTaxRates: TfrmImportTaxRates;

implementation

uses udmTaxUploader;

{$R *.dfm}

procedure TfrmImportTaxRates.acCancelExecute(Sender: TObject);
begin
  datImport.Close;
  datSalesTax.Close;
end;

procedure TfrmImportTaxRates.acSaveExecute(Sender: TObject);
begin
  UpdateDatabaseFromMemTable;
  datImport.Close;
  datSalesTax.Close;
end;

procedure TfrmImportTaxRates.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datImport.Active and (datImport.RecordCount > 0);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmImportTaxRates.btnImportClick(Sender: TObject);
begin
  Screen.Cursor := crHourGlass;
  for var I := 0 to lbFileList.Items.Count - 1 do
  begin
    LoadCSVToMemTable(lbFileList.Items[I],datImport);
  end;

  repeat
    lbFileList.Items.Delete(0);
  until (lbFileList.Items.Count = 0);

//  MessageDlg('File Imported.  Total Records Imported : '+IntToStr(RecordsImported), mtInformation, [mbOK], 0);
  Screen.Cursor := crDefault;
end;

procedure TfrmImportTaxRates.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datImport.Active) and (datImport.RecordCount > 0) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datImport.Post
    else
      datImport.Cancel;
  end;
end;

procedure TfrmImportTaxRates.LoadCSVToMemTable(const AFileName: string;
  AMemTable: TFDMemTable);
var
  SL: TStringList;
  Line: string;
  Fields: TArray<string>;
  i: Integer;

  function ParseCSVLine(const S: string): TArray<string>;
  var
    InQuotes: Boolean;
    Ch: Char;
    Field: string;
  begin
    InQuotes := False;
    Field := '';
    Result := [];
    for Ch in S do
    begin
      case Ch of
        '"':
          InQuotes := not InQuotes; // toggle quote state
        ',':
          if not InQuotes then
          begin
            Result := Result + [Field];
            Field := '';
          end
          else
            Field := Field + Ch;
      else
        Field := Field + Ch;
      end;
    end;
    Result := Result + [Field]; // last field
  end;
begin
  var dtNow := Now;
  if not FileExists(AFileName) then
    raise Exception.CreateFmt('CSV file not found: %s', [AFileName]);

  SL := TStringList.Create;
  try
    SL.LoadFromFile(AFileName, TEncoding.UTF8);

    if SL.Count = 0 then
      raise Exception.Create('CSV file is empty.');

    // Define fields in MemTable
    AMemTable.Close;
    AMemTable.FieldDefs.Clear;
    AMemTable.FieldDefs.Add('State', ftString, 50);
    AMemTable.FieldDefs.Add('ZipCode', ftString, 10);
    AMemTable.FieldDefs.Add('TaxRegionName', ftString, 100);
    AMemTable.FieldDefs.Add('EstimatedCombinedRate', ftFloat);
    AMemTable.FieldDefs.Add('StateRate', ftFloat);
    AMemTable.FieldDefs.Add('EstimatedCountyRate', ftFloat);
    AMemTable.FieldDefs.Add('EstimatedCityRate', ftFloat);
    AMemTable.FieldDefs.Add('EstimatedSpecialRate', ftFloat);
    AMemTable.FieldDefs.Add('RiskLevel', ftFloat);
    AMemTable.FieldDefs.Add('ImportedDate', ftDateTime);
    AMemTable.CreateDataSet;

    AMemTable.DisableControls;
    // Skip header row (first line)
    for i := 1 to SL.Count - 1 do
    begin
      Line := SL[i].Trim;
      if Line = '' then
        Continue;

      Fields := ParseCSVLine(Line);

      if Length(Fields) < 9 then
        raise Exception.CreateFmt('Invalid CSV format at line %d', [i + 1]);

      AMemTable.Append;
      AMemTable.FieldByName('State').AsString := Fields[0];
      AMemTable.FieldByName('ZipCode').AsString := Fields[1];
      AMemTable.FieldByName('TaxRegionName').AsString := Fields[2];
      AMemTable.FieldByName('EstimatedCombinedRate').AsFloat := StrToFloatDef(Fields[3], 0);
      AMemTable.FieldByName('StateRate').AsFloat := StrToFloatDef(Fields[4], 0);
      AMemTable.FieldByName('EstimatedCountyRate').AsFloat := StrToFloatDef(Fields[5], 0);
      AMemTable.FieldByName('EstimatedCityRate').AsFloat := StrToFloatDef(Fields[6], 0);
      AMemTable.FieldByName('EstimatedSpecialRate').AsFloat := StrToFloatDef(Fields[7], 0);
      AMemTable.FieldByName('RiskLevel').AsFloat := StrToFloatDef(Fields[8], 0);
      AMemTable.FieldByName('ImportedDate').AsDateTime := dtNow;
      AMemTable.Post;
    end;

    AMemTable.First;
  finally
    SL.Free;
    AMemTable.EnableControls;
  end;
end;

procedure TfrmImportTaxRates.UpdateDatabaseFromMemTable;
begin
  datSalesTax.Close;
  datSalesTax.Open();

  datSalesTax.DisableControls;
  datImport.DisableControls;
  datImport.First;
  while not datImport.eof do
  begin
    datSalesTax.Append;
    datSalesTax.FieldByName('State').AsString := datImport.FieldByName('State').AsString;
    datSalesTax.FieldByName('ZipCode').AsString := datImport.FieldByName('ZipCode').AsString;
    datSalesTax.FieldByName('TaxRegionName').AsString := datImport.FieldByName('TaxRegionName').AsString;
    datSalesTax.FieldByName('EstimatedCombinedRate').AsFloat := datImport.FieldByName('EstimatedCombinedRate').AsFloat;
    datSalesTax.FieldByName('StateRate').AsFloat := datImport.FieldByName('StateRate').AsFloat;
    datSalesTax.FieldByName('EstimatedCountyRate').AsFloat := datImport.FieldByName('EstimatedCountyRate').AsFloat;
    datSalesTax.FieldByName('EstimatedCityRate').AsFloat := datImport.FieldByName('EstimatedCityRate').AsFloat;
    datSalesTax.FieldByName('EstimatedSpecialRate').AsFloat := datImport.FieldByName('EstimatedSpecialRate').AsFloat;
    datSalesTax.FieldByName('RiskLevel').AsFloat := datImport.FieldByName('RiskLevel').AsFloat;
    datSalesTax.FieldByName('ImportedDate').AsDateTime := datImport.FieldByName('ImportedDate').AsDateTime;
    datSalesTax.Post;
    datImport.Next;
  end;
  datSalesTax.EnableControls;
  datImport.EnableControls;
  datImport.First;
  MessageDlg('Sales Tax imported.', mtConfirmation, [mbOK], 0);
  Close;
end;

{ TListBox }

procedure TListBox.CreateWnd;
begin
  inherited;
  DragAcceptFiles(Handle, true);
end;

procedure TListBox.DestroyWnd;
begin
  DragAcceptFiles(Handle, false);
  inherited;
end;

procedure TListBox.WMDropFiles(var Message: TWMDropFiles);
var
  filecount, I: integer;
  fn: array[0..MAX_PATH-1] of char;
begin
  filecount := DragQueryFile(Message.Drop, $FFFFFFFF, fn, MAX_PATH);

  if DragQueryFile(Message.Drop, 0, fn, MAX_PATH) = 0 then Exit;

  for I:= 0 to FileCount - 1 do
  begin
    DragQueryFile(Message.Drop, I, fn, MAX_PATH);
    if Items.IndexOf(fn) = -1 then Items.Add(fn);
  end;
end;

end.




