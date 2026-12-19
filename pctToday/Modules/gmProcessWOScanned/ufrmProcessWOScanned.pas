unit ufrmProcessWOScanned;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  Vcl.AppEvnts, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxCurrencyEdit, Vcl.StdCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Data.DB, Datasnap.DBClient, Datasnap.Provider,
  Data.Win.ADODB, dxmdaset, IniFiles, System.Types, System.IOUtils;

type
  TfrmProcessWOScanned = class(TPCTSecureForm)
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    lbNoShipped: TLabel;
    Label3: TLabel;
    lbNoComplete: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Bevel1: TBevel;
    edtShipped: TcxCurrencyEdit;
    edtComplete: TcxCurrencyEdit;
    edtExported: TcxCurrencyEdit;
    mCompletedImport: TdxMemData;
    StringField7: TStringField;
    DateTimeField2: TDateTimeField;
    mCompletedImportCompletedQty: TIntegerField;
    StringField10: TStringField;
    StringField11: TStringField;
    mCompletedImportLocationCode: TStringField;
    mCompletedImportComments: TStringField;
    mShippedImport: TdxMemData;
    StringField6: TStringField;
    DateTimeField3: TDateTimeField;
    IntegerField2: TIntegerField;
    StringField8: TStringField;
    mShippedImportCompletedQty: TIntegerField;
    mShippedImportCompletedBy: TStringField;
    StringField9: TStringField;
    StringField12: TStringField;
    StringField13: TStringField;
    qryWOComments: TADODataSet;
    mScanCompleted: TdxMemData;
    mScanCompletedBarcode: TStringField;
    mScanCompletedScannedDateTime: TDateTimeField;
    mScanCompletedCompletedQty: TIntegerField;
    mScanCompletedCompletedBy: TStringField;
    mScanCompletedInsDel: TStringField;
    mScanCompletedLocationCode: TStringField;
    mScanCompletedComments: TStringField;
    mScanShipped: TdxMemData;
    StringField1: TStringField;
    DateTimeField1: TDateTimeField;
    mScanShippedShippedQty: TIntegerField;
    mScanShippedShippedBy: TStringField;
    IntegerField1: TIntegerField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    StringField5: TStringField;
    qryWOCompleted: TADODataSet;
    cmdImport: TADOCommand;
    qryWOShipped: TADODataSet;
    qryCompleted: TADODataSet;
    dspCompleted: TDataSetProvider;
    cdsCompleted: TClientDataSet;
    dsCompleted: TDataSource;
    Panel1: TPanel;
    btnClose: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);

  private
    { Private declarations }
    sIniFileName: String;
    sBaseFolder, sCompleteWOFolder, sOSWOFolder, sShipWOFolder: String;
    function GetBaseWOFolder(): String;
    function GetCompleteWOFolder(): String;
    procedure GetCompletedFiles(const aFolder: String);
    procedure GetOpenWOCompleted;
    function GetOpenWOOpenFile: String;
    function GetOSWOFolder(): String;
    procedure GetShippedFiles(const aFolder: String);
    function GetShipWOFolder(): String;
    procedure ImportExport;
    function ScannedCommentsFound(const aID: integer): Boolean;
    function ScannedCompletedFound(const aID: integer): Boolean;
    function ScannedShippedFound(const aID: integer): Boolean;
    function SetUpFolderandFileName(): boolean;
    procedure UpdateDBCompleted;
    procedure UpdateDBShipped;
  public
    { Public declarations }
  end;

var
  frmProcessWOScanned: TfrmProcessWOScanned;

implementation

uses uGasBinder, udmProcessWOScanned;

{$R *.dfm}

const
  DefBaseFolder = 'C:\ScannedWO\';
  DefCompletedFile  = 'CompletedScan_*.*';
  DefShippedFile  = 'ShipScan_*.*';
  DefWOOpenFile  = 'OpenWOCompleted.xml';

procedure TfrmProcessWOScanned.btnCloseClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmProcessWOScanned.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;
end;

procedure TfrmProcessWOScanned.FormShow(Sender: TObject);
begin
  inherited;
  if (MessageDlg('Run Import and Export WO Scanned items?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    lbNOComplete.Visible := False;
    lbNOShipped.Visible := False;

    mScanCompleted.Close;
    mScanCompleted.Open;
    mScanShipped.Close;
    mScanShipped.Open;

    GetOpenWOCompleted;
    ImportExport;
  end
  else
    Close;
end;

function TfrmProcessWOScanned.GetBaseWOFolder: String;
var
  basewoiniFile : TiniFile;
  IniName: String;
begin
  Result := DefBaseFolder;
  IniName := ChangeFileExt(Application.ExeName, '.INI');
  if (FileExists(IniName)) then
  begin
    try
      basewoiniFile := TIniFile.Create(IniName);
      Result := basewoiniFile.ReadString('BaseFolder','Path',DefBaseFolder);
    finally
      basewoiniFile.Free;
    end;
  end;
end;

procedure TfrmProcessWOScanned.GetCompletedFiles(const aFolder: String);
var
  LList: TStringDynArray;
  I, J: Integer;
  LSearchOption: TSearchOption;
begin
  if not(TDirectory.Exists(aFolder)) then exit;

  LList := TDirectory.GetFiles(aFolder, 'CompletedScan*.*', LSearchOption);
  if Length(LList) = 0 then
  begin
    lbNOComplete.Visible := True;
    Exit;
  end;

  for I := 0 to Length(LList) - 1 do
  begin
    mCompletedImport.LoadFromTextFile(LList[I]);
    while not mCompletedImport.eof do
    begin
      begin
        mScanCompleted.Insert;
        for J := 1 to mCompletedImport.FieldCount - 1 do
        begin
          mScanCompleted.Fields[J].Value :=  mCompletedImport.Fields[J].Value;
          if Pos('del',LList[I]) > 0 then
            mScanCompleted.FieldByName('InsDel').AsString :=  'D'
          else
            mScanCompleted.FieldByName('InsDel').AsString :=  'E';
        end;
        mScanCompleted.Post;
      end;
      mCompletedImport.Next;
    end;
    RenameFile(LList[i], ExtractFilePath(LList[I])+'Syncd_'+ExtractFileName(LList[I]));
  end;
end;

function TfrmProcessWOScanned.GetCompleteWOFolder: String;
var
  completewoiniFile : TiniFile;
  IniName: String;
begin
  Result := DefBaseFolder;
  IniName := ChangeFileExt(Application.ExeName, '.INI');
  if (FileExists(IniName)) then
  begin
    try
      completewoiniFile := TIniFile.Create(IniName);
      Result := completewoiniFile.ReadString('CompleteFolder','Path','Complete\');
    finally
      completewoiniFile.Free;
    end;
  end;
end;

procedure TfrmProcessWOScanned.GetOpenWOCompleted;
begin
  cdsCompleted.Close;
  cdsCompleted.Open;
end;

function TfrmProcessWOScanned.GetOpenWOOpenFile: String;
var
  openWOiniFile : TiniFile;
  IniName: String;
begin
  Result := DefWOOpenFile;
  IniName := ChangeFileExt(Application.ExeName, '.INI');
  if (FileExists(IniName)) then
  begin
    try
      openWOiniFile := TIniFile.Create(IniName);
      Result := openWOiniFile.ReadString('OpenWOCompletedFile','FileName',DefWOOpenFile);
    finally
      openWOiniFile.Free;
    end;
  end;
end;

function TfrmProcessWOScanned.GetOSWOFolder: String;
var
  OSWOiniFile : TiniFile;
  IniName: String;
begin
  Result := DefCompletedFile;
  IniName := ChangeFileExt(Application.ExeName, '.INI');
  if (FileExists(IniName)) then
  begin
    try
      OSWOIniFile := TIniFile.Create(IniName);
      Result := OSWOIniFile.ReadString('OSFolder','Path',DefBaseFolder);
    finally
      OSWOIniFile.Free;
    end;
  end;
end;

procedure TfrmProcessWOScanned.GetShippedFiles(const aFolder: String);
var
  LList: TStringDynArray;
  I, J: Integer;
  LSearchOption: TSearchOption;
begin
  if not(TDirectory.Exists(aFolder)) then exit;

  LList := TDirectory.GetFiles(aFolder, 'ShipScan*.*', LSearchOption);
  if Length(LList) = 0 then
  begin
    lbNOShipped.Visible := True;
    Exit;
  end;

  for I := 0 to Length(LList) - 1 do
  begin
    mShippedImport.LoadFromTextFile(LList[I]);
    while not mShippedImport.eof do
    begin
      begin
        mScanShipped.Insert;
        for J := 1 to mShippedImport.FieldCount - 1 do
        begin
          mScanShipped.Fields[J].Value :=  mShippedImport.Fields[J].Value;
          if Pos('del',LList[I]) > 0 then
            mScanShipped.FieldByName('InsDel').AsString :=  'D'
          else
            mScanShipped.FieldByName('InsDel').AsString :=  'E';
        end;
        mScanShipped.Post;
      end;
      mShippedImport.Next;
    end;
    RenameFile(LList[i], ExtractFilePath(LList[I])+'Syncd_'+ExtractFileName(LList[I]));
  end;
end;

function TfrmProcessWOScanned.GetShipWOFolder: String;
var
  ShipWOiniFile : TiniFile;
  IniName: String;
begin
  Result := DefCompletedFile;
  IniName := ChangeFileExt(Application.ExeName, '.INI');
  if (FileExists(IniName)) then
  begin
    try
      ShipWOIniFile := TIniFile.Create(IniName);
      Result := ShipWOIniFile.ReadString('ShipFolder','Path',DefBaseFolder);
    finally
      ShipWOIniFile.Free;
    end;
  end;
end;

procedure TfrmProcessWOScanned.ImportExport;
var
  sScannedFolder: String;
  sWOOpenFile: String;
begin
  inherited;
  edtComplete.Value := 0;
  edtShipped.Value := 0;
  Screen.Cursor := crHourGlass;

  if SetUpFolderandFileName() then
  begin
    GetCompletedFiles(sBaseFolder+sOSWOFolder);
    GetShippedFiles(sBaseFolder+sOSWOFolder);

    edtComplete.Value := mScanCompleted.RecordCount;
    edtShipped.Value := mScanShipped.RecordCount;

    UpdateDBCompleted;
    UpdateDBShipped;

    sScannedFolder := GetBaseWOFolder();
    sWOOpenFile := GetOpenWOOpenFile();

    if not(TDirectory.Exists(sScannedFolder)) then
    begin
      TDirectory.CreateDirectory(sScannedFolder);
    end;
    cdsCompleted.SaveToFile(sScannedFolder+sWOOpenFile);
    edtExported.Value := cdsCompleted.RecordCount;
  end;
  Screen.Cursor := crDefault;
end;

function TfrmProcessWOScanned.ScannedCommentsFound(
  const aID: integer): Boolean;
begin
  qryWOComments.Close;
  qryWOComments.Parameters.ParamByName('WOID').Value := aID;
  qryWOComments.Open;
  Result :=  qryWOComments.RecordCount = 1;
  qryWOComments.Close;
end;

function TfrmProcessWOScanned.ScannedCompletedFound(
  const aID: integer): Boolean;
begin
  qryWOCompleted.Close;
  qryWOCompleted.Parameters.ParamByName('WOID').Value := aID;
  qryWOCompleted.Open;
  Result :=  qryWOCompleted.RecordCount = 1;
  qryWOCompleted.Close;
end;

function TfrmProcessWOScanned.ScannedShippedFound(
  const aID: integer): Boolean;
begin
  qryWOShipped.Close;
  qryWOShipped.Parameters.ParamByName('WOID').Value := aID;
  qryWOShipped.Open;
  Result :=  qryWOShipped.RecordCount = 1;
  qryWOShipped.Close;
end;

function TfrmProcessWOScanned.SetUpFolderandFileName: boolean;
begin
  sIniFileName := ChangeFileExt(Application.ExeName, '.INI');

  sBaseFolder := GetBaseWOFolder();
  sCompleteWOFolder := GetCompleteWOFolder();
  sOSWOFolder := GetOSWOFolder();
  sShipWOFolder := GetShipWOFolder();
  Result :=
    (FileExists(sIniFileName)) and
     (TDirectory.Exists(sBaseFolder)) and
        (TDirectory.Exists(sBaseFolder+sCompleteWOFolder)) and
          (TDirectory.Exists(sBaseFolder+sShipWOFolder)) and
            (TDirectory.Exists(sBaseFolder+sOSWOFolder));
end;

procedure TfrmProcessWOScanned.UpdateDBCompleted;
begin
  if mScanCompleted.RecordCount > 0 then
  begin
    mScanCompleted.DisableControls;

    mScanCompleted.First;
    while not mScanCompleted.eof do
    begin
      if ScannedCompletedFound(mScanCompleted.FieldByName('Barcode').AsInteger) then
      begin

        cmdImport.CommandText :=
          'UPDATE WorkOrder_Completed '+
          '  SET CompletedDate = '+QuotedStr(mScanCompleted.FieldByName('ScannedDateTime').AsString)+' '+
          '    ,CompletedBy = '+QuotedStr(mScanCompleted.FieldByName('CompletedBy').AsString)+' '+
          '    ,CompletedQty = '+IntToStr(mScanCompleted.FieldByName('CompletedQty').AsInteger)+' '+
          '    ,LocationCode = '+QuotedStr(mScanCompleted.FieldByName('LocationCode').AsString)+' '+
          'WHERE WOID = '+mScanCompleted.FieldByName('Barcode').AsString+' ' +
          ' AND CompletedDate <> '+QuotedStr(mScanCompleted.FieldByName('ScannedDateTime').AsString);
        cmdImport.Execute;
      end
      else
      begin
        cmdImport.CommandText :=
          'INSERT INTO WorkOrder_Completed '+
          '  VALUES( '+
          '       '+mScanCompleted.FieldByName('Barcode').AsString+' '+
          '      ,'+QuotedStr(mScanCompleted.FieldByName('ScannedDateTime').AsString)+' '+
          '      ,'+QuotedStr(mScanCompleted.FieldByName('CompletedBy').AsString)+' '+
          '      ,'+IntToStr(mScanCompleted.FieldByName('CompletedQty').AsInteger)+' '+
          '      ,'+QuotedStr(mScanCompleted.FieldByName('LocationCode').AsString)+') ';
        cmdImport.Execute;
      end;

      if Length(mScanCompleted.FieldByName('Comments').AsString)> 0 then
      begin
        if ScannedCommentsFound(mScanCompleted.FieldByName('Barcode').AsInteger) then
        begin
          cmdImport.CommandText :=
            'UPDATE WorkOrder_Scanned_Comment '+
            '  SET WOScannedComment = '+QuotedStr(mScanCompleted.FieldByName('Comments').AsString)+' '+
            'WHERE WOID = '+mScanCompleted.FieldByName('Barcode').AsString+' ';
          cmdImport.Execute;
        end
        else
        begin
          cmdImport.CommandText :=
            'INSERT INTO WorkOrder_Scanned_Comment '+
            '  VALUES( '+
            '       '+mScanCompleted.FieldByName('Barcode').AsString+' '+
            '      ,'+QuotedStr(mScanCompleted.FieldByName('Comments').AsString)+') ';
          cmdImport.Execute;
        end;
      end;
      mScanCompleted.Next;
    end;
  end;
end;

procedure TfrmProcessWOScanned.UpdateDBShipped;
begin
  if mScanShipped.RecordCount > 0 then
  begin
    mScanShipped.DisableControls;
    mScanShipped.First;
    while not mScanShipped.eof do
    begin
      if ScannedShippedFound(mScanShipped.FieldByName('Barcode').AsInteger) then
      begin
        cmdImport.CommandText :=
          'UPDATE WorkOrder_Ship '+
          '  SET ShippedDate = '+QuotedStr(mScanShipped.FieldByName('ScannedDateTime').AsString)+' '+
          '    ,ShippedBy = '+QuotedStr(mScanShipped.FieldByName('ShippedBy').AsString)+' '+
          '    ,ShippedQty = '+IntToStr(mScanShipped.FieldByName('ShippedQty').AsInteger)+' '+
          '    ,LocationCode = '+QuotedStr(mScanShipped.FieldByName('LocationCode').AsString)+' '+
          'WHERE WOID = '+mScanShipped.FieldByName('Barcode').AsString+' ' +
          ' AND ShippedDate <> '+QuotedStr(mScanShipped.FieldByName('ScannedDateTime').AsString);
        cmdImport.Execute;
      end
      else
      begin
        cmdImport.CommandText :=
          'INSERT INTO WorkOrder_Ship '+
          '  VALUES( '+
          '       '+mScanShipped.FieldByName('Barcode').AsString+' '+
          '      ,'+QuotedStr(mScanShipped.FieldByName('ScannedDateTime').AsString)+' '+
          '      ,'+QuotedStr(mScanShipped.FieldByName('ShippedBy').AsString)+' '+
          '      ,'+IntToStr(mScanShipped.FieldByName('ShippedQty').AsInteger)+' '+
          '      ,'+QuotedStr(mScanShipped.FieldByName('LocationCode').AsString)+') ';
        cmdImport.Execute;
      end;

      if mScanShipped.FieldByName('CompletedQty').AsInteger > 0 then
      begin
        if ScannedCompletedFound(mScanShipped.FieldByName('Barcode').AsInteger) then
        begin
          cmdImport.CommandText :=
            'UPDATE WorkOrder_Completed '+
            '  SET CompletedDate = '+QuotedStr(mScanShipped.FieldByName('ScannedDateTime').AsString)+' '+
            '    ,CompletedBy = '+QuotedStr(mScanShipped.FieldByName('CompletedBy').AsString)+' '+
            '    ,CompletedQty = '+mScanShipped.FieldByName('CompletedQty').AsString+' '+
            '    ,LocationCode = '+QuotedStr(mScanShipped.FieldByName('LocationCode').AsString)+' '+
            'WHERE WOID = '+mScanShipped.FieldByName('Barcode').AsString+' ';
          cmdImport.Execute;
        end
        else
        begin
          cmdImport.CommandText :=
            'INSERT INTO WorkOrder_Completed '+
            '  VALUES( '+
            '       '+mScanShipped.FieldByName('Barcode').AsString+' '+
            '      ,'+QuotedStr(mScanShipped.FieldByName('ScannedDateTime').AsString)+' '+
            '      ,'+QuotedStr(mScanShipped.FieldByName('CompletedBy').AsString)+' '+
            '      ,'+mScanShipped.FieldByName('CompletedQty').AsString+' '+
            '      ,'+QuotedStr(mScanShipped.FieldByName('LocationCode').AsString)+') ';
          cmdImport.Execute;
        end;
      end;

      if Length(mScanShipped.FieldByName('Comments').AsString)> 0 then
      begin
        if ScannedCommentsFound(mScanShipped.FieldByName('Barcode').AsInteger) then
        begin
          cmdImport.CommandText :=
            'UPDATE WorkOrder_Scanned_Comment '+
            '  SET WOScannedComment = '+QuotedStr(mScanShipped.FieldByName('Comments').AsString)+' '+
            'WHERE WOID = '+mScanShipped.FieldByName('Barcode').AsString+' ';
          cmdImport.Execute;
        end
        else
        begin
          cmdImport.CommandText :=
            'INSERT INTO WorkOrder_Scanned_Comment '+
            '  VALUES( '+
            '       '+mScanShipped.FieldByName('Barcode').AsString+' '+
            '      ,'+QuotedStr(mScanShipped.FieldByName('Comments').AsString)+') ';
          cmdImport.Execute;
        end;
      end;
      mScanShipped.Next;
    end;
  end;
end;

end.

