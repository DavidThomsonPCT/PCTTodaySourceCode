unit ufrmDelScoreForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, upctsecureform, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxGraphics,
  cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxDBLookupComboBox, cxDropDownEdit,
  cxCalendar, cxMemo, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxControls, cxGridCustomView, cxGrid, PCTPrint,
  ToolWin, cxDBEdit, cxLabel, cxContainer, cxMaskEdit, StdCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPSContainerLnk, PCTPageSetup,
  PCTPrintPreview, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxEditorProducers, IniFiles,
  dxPScxExtEditorProducers, frxClass, frxDBSet, System.IOUtils, System.Types,
  Data.Win.ADODB, dxmdaset, Datasnap.DBClient, Datasnap.Provider, ShellAPI,
  dxScrollbarAnnotations, dxPScxCommon, dxPSLbxLnk, dxPScxExtDBEditorLnks,
  dxPSPrVwAdv, dxPSPrVwRibbon, dxUIAClasses, frCoreClasses;

type
  TfrmDelScoreForm = class(TForm)
    pnlParts: TJvCaptionPanel;
    grdParts: TcxGrid;
    gvParts: TcxGridDBTableView;
    gvPartsID: TcxGridDBColumn;
    gvPartswonum: TcxGridDBColumn;
    gvPartsQuantity: TcxGridDBColumn;
    gvPartsCategory: TcxGridDBColumn;
    gvPartsParts: TcxGridDBColumn;
    gvPartsInstructions: TcxGridDBColumn;
    gvPartsWood_Type: TcxGridDBColumn;
    gvPartsFinish_Type: TcxGridDBColumn;
    gvPartsFinish_Color: TcxGridDBColumn;
    gvPartsType: TcxGridDBColumn;
    gvPartsCommitDate: TcxGridDBColumn;
    gvPartsMfgNotes: TcxGridDBColumn;
    gvPartsFinishNotes: TcxGridDBColumn;
    gvPartsLoggedInBy: TcxGridDBColumn;
    gvPartsLoggedInDate: TcxGridDBColumn;
    gvPartsMfgDate: TcxGridDBColumn;
    gvPartsFinishDate: TcxGridDBColumn;
    gvPartsQADate: TcxGridDBColumn;
    Level1: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    frxWOLabels: TfrxReport;
    frxDBWOBarCode: TfrxDBDataset;
    qryCompleted: TADODataSet;
    qryDelivery: TADODataSet;
    dspCompleted: TDataSetProvider;
    dspDelivery: TDataSetProvider;
    SaveDialog1: TSaveDialog;
    cdsCompleted: TClientDataSet;
    cdsDelivery: TClientDataSet;
    dsCompleted: TDataSource;
    dsDelivery: TDataSource;
    datExpected: TADODataSet;
    dspExpected: TDataSetProvider;
    cdsExpected: TClientDataSet;
    dsExpected: TDataSource;
    mCompletedImport: TdxMemData;
    StringField1: TStringField;
    DateTimeField1: TDateTimeField;
    StringField2: TStringField;
    StringField3: TStringField;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    StringField4: TStringField;
    StringField5: TStringField;
    StringField6: TStringField;
    dsScanCompleted: TDataSource;
    mScanCompleted: TdxMemData;
    mScanCompletedBarcode: TStringField;
    mScanCompletedScannedDateTime: TDateTimeField;
    mScanCompletedParts: TStringField;
    mScanCompletedWONum: TStringField;
    mScanCompletedQuantity: TIntegerField;
    mScanCompletedCompletedQty: TIntegerField;
    mScanCompletedCompletedBy: TStringField;
    mScanCompletedInsDel: TStringField;
    mScanCompletedLocationCode: TStringField;
    mScanDelivery: TdxMemData;
    mScanDeliveryBarcode: TStringField;
    mScanDeliveryScannedDateTime: TDateTimeField;
    mScanDeliveryParts: TStringField;
    mScanDeliveryWONum: TStringField;
    mScanDeliveryQuantity: TIntegerField;
    mScanDeliveryDeliveryQty: TIntegerField;
    mScanDeliveryDeliveryBy: TStringField;
    mScanDeliveryInsDel: TStringField;
    dsScanDelivery: TDataSource;
    mDeliveryImport: TdxMemData;
    StringField13: TStringField;
    DateTimeField3: TDateTimeField;
    StringField14: TStringField;
    StringField15: TStringField;
    IntegerField5: TIntegerField;
    IntegerField6: TIntegerField;
    StringField16: TStringField;
    StringField17: TStringField;
    cmdUpdateCompleted: TADOCommand;
    cmdDeleteCompleted: TADOCommand;
    cmdDeleteDelivery: TADOCommand;
    datWOComments: TADODataSet;
    dsComments: TDataSource;
    mComments: TdxMemData;
    mCommentsBarcode: TStringField;
    mCommentsComments: TStringField;
    cmdUpdateDelivery: TADOCommand;
    mmWO: TMainMenu;
    File1: TMenuItem;
    IniFile1: TMenuItem;
    pnlToolBar: TJvCaptionPanel;
    ToolBar1: TToolBar;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton1: TToolButton;
    ToolButton3: TToolButton;
    lblWoNum: TcxLabel;
    pnlTop: TPanel;
    pnlInstall: TJvCaptionPanel;
    Label25: TLabel;
    Label27: TLabel;
    edWoCompleted: TcxDBDateEdit;
    cxLabel5: TcxLabel;
    edMfgMissingItems: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    memMfgMissingComments: TcxDBMemo;
    edLoggedInByWO: TcxDBTextEdit;
    edLoggedInDateWO: TcxDBDateEdit;
    edDelCommit: TcxDBDateEdit;
    cxLabel12: TcxLabel;
    memMfgMissingReasons: TcxDBMemo;
    edwoEngineered: TcxDBDateEdit;
    edwoManufactured: TcxDBDateEdit;
    edWOFinished: TcxDBDateEdit;
    cxLabel33: TcxLabel;
    memWorkorder: TcxDBMemo;
    edWoReceivedMFG: TcxDBDateEdit;
    cxLabel18: TcxLabel;
    cxLabel13: TcxLabel;
    cxLabel23: TcxLabel;
    cxLabel24: TcxLabel;
    cxLabel25: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel1: TcxLabel;
    edInstCommit: TcxDBDateEdit;
    cxLabel8: TcxLabel;
    edWODelivered: TcxDBDateEdit;
    cxLabel9: TcxLabel;
    edWoInstalled: TcxDBDateEdit;
    edTargetShop: TcxDBDateEdit;
    cxLabel10: TcxLabel;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    dxComponentPrinter1Link3: TdxCompositionReportLink;
    dxComponentPrinter1Link2: TdxGridReportLink;
    frxScorecardReport: TfrxReport;
    qryWOPrint: TADODataSet;
    frxDBWorkOrders: TfrxDBDataset;
    qryParts: TADODataSet;
    frxDBParts: TfrxDBDataset;
    dsWOPrint: TDataSource;
    dsParts: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure edWoReceivedMFGPropertiesEditValueChanged(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure gvPartsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvPartsMfgDateGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure gvPartsCategoryPropertiesValidate(Sender: TObject;
      var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
    procedure ToolButton3Click(Sender: TObject);
    procedure IniFile1Click(Sender: TObject);
  private
    FBarCodePrinter: String;
    FWorkOrderPrinter: String;
    procedure CreateCompletedandDeliveryFiles;
    procedure ImportScannedCompletedandDeliveryFiles;
    function GetScannedFolder(): String;
    function GetOpenWOCompletedFile(): String;
    function GetOpenWODeliveryFile(): String;
    procedure GetOpenWOCompleted();
    procedure GetOpenWODelivery();
    procedure SetBarCodePrinter(const Value: String);
    procedure SetWorkOrderPrinter(const Value: String);
    procedure GetFiles(const aFolder: String);
    procedure UpdateWO();

    { Private declarations }
  public
    { Public declarations }
    sWoNum, sJobID, sJobNum, sPart, sCaller, sCategory : String;
    property WorkOrderPrinter: String read FWorkOrderPrinter write SetWorkOrderPrinter;
    property BarCodePrinter: String read FBarCodePrinter write SetBarCodePrinter;
  end;

var
  frmDelScoreForm: TfrmDelScoreForm;

implementation

{$R *.dfm}

uses
  udmScorecard, ufrmDeliveryScorecard, ufrmScoreCardWorkorderList, uGasBinder,
  uHandleQuotes;

const
  DefScannedFolder = 'C:\ScannedWO\';
  DefCompletedFile = 'OpenWOCompleted.xml';
  DefDeliveryFile  = 'OpenWODelivery.xml';

procedure TfrmDelScoreForm.btnCancelClick(Sender: TObject);
begin
//  inherited;
  dmScorecard.qryWorkorders.Cancel;
  dmScorecard.qryPartsList.Cancel;
end;

function TfrmDelScoreForm.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmDelScoreForm.btnPostClick(Sender: TObject);
var lstParts : TStringList; sQty, sParts, sParts2, sPartsList, sSQL : String;
    i : Integer;
begin
//  inherited;
  Toolbar1.SetFocus;

  with dmScorecard.qryWorkorders do
  begin
    Edit;
    Post;
  end;

  //PARTS GRID - INSERT
  with dmScorecard.qryPartsList do
  begin
    if (State = dsInsert) then
    begin
      with dmScorecard.qryPartsList do
      begin
        Edit;
        FieldValues['wonum'] := sWoNum;
        FieldValues['JobID'] := sJobID;
        FieldValues['LoggedInBy'] := gasBinder.UserID;
        FieldValues['LoggedInDate'] := DateTimeToStr(Now);
        Post;
      end;
    end;
   end;

  //PARTS GRID - EDIT
  with dmScorecard.qryPartsList do
  begin
    if (State = dsEdit) then
    begin
      with dmScorecard.qryPartsList do
      begin
        Edit;
        Post;
      end;
    end;
  end;


  //Concantonate Quantity & Parts into Description field
  lstParts := TStringList.Create; //create Parts List
  //SEARCH FOR PARTS FOR WONUM
  with dmScorecard.qrySearch do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM workorder_instructions WHERE wonum = '''+sWoNum+''' ');
    Open;
    First;
    while not dmScorecard.qrySearch.Eof do
    begin
      sQty := VarNullToString(dmScorecard.qrySearch.FieldValues['Quantity']);
      sParts2 := VarNullToString(dmScorecard.qrySearch.FieldValues['Parts']);
      sParts := sParts2;
      lstParts.Add(sParts);
      Next;
    end;
    //combine results from search into String List
    sPartsList := '';
    if lstParts.Count <> 0 then
    begin
      for i := 0 to lstParts.Count - 1 do
      begin
        if i = 0 then
          sPartsList := lstParts[i]
        else
          sPartsList := sPartsList + ', ' + lstParts[i];
      end;
      //UPDATE WORKORDERs Missing Items and Missing Description
      sSql :=
        'UPDATE Workorders SET Missing_Comments = '''+HandleQuotes(sPartsList)+''', Missing_Items = '''+IntToStr(lstParts.Count)+
          ''' WHERE ID = '''+sWoNum+''' ';
      dmScorecard.ADOCommand1.CommandText := sSql;
      dmScorecard.ADOCommand1.Execute;
    end; //if lstParts.Count....
    FreeAndNil(lstParts);
  end;
  dmScorecard.qryWorkorders.Close;
  dmScorecard.qryWorkorders.Open;
end;

procedure TfrmDelScoreForm.CreateCompletedandDeliveryFiles;
var
  sScannedFolder: String;
  sCompletedFile, sDeliveryFile: String;
begin
  Screen.Cursor := crHourGlass;
  GetOpenWOCompleted;
  GetOpenWODelivery;

  //  if (MessageDlg('Create Open WO File?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    sScannedFolder := GetScannedFolder();
    sCompletedFile := GetOpenWOCompletedFile();
    sDeliveryFile := GetOpenWODeliveryFile();

    if not(TDirectory.Exists(sScannedFolder)) then
    begin
      TDirectory.CreateDirectory(sScannedFolder);
    end;
    cdsCompleted.SaveToFile(sScannedFolder+sCompletedFile);
    cdsDelivery.SaveToFile(sScannedFolder+sDeliveryFile);
//    MessageDlg('Open WO File Created.', mtConfirmation, [mbOK], 0);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmDelScoreForm.edWoReceivedMFGPropertiesEditValueChanged(
  Sender: TObject);
begin
//  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmDelScoreForm.FormShow(Sender: TObject);
begin
//  inherited;
  Toolbar1.SetFocus;
  dxComponentPrinter1Link1.ReportTitle.Text := 'Score Form For Job #'+sJobNum+' (Workorder #'+sWoNum+') ';

  with dmScorecard.qryWorkorders do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM WORKORDERS WHERE ID = '''+sWoNum+''' ');
    Open;
  end;

  with dmScorecard.qryPartsList do
  begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM workorder_instructions WHERE wonum = '''+sWoNum+''' ');
    Open;
  end;

  //open combo box datasets
  with dmScorecard.qryWoodType do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DISTINCT(Wood) ');
    Sql.Add('FROM Mfg_Finishing_QuantitiesView ');
    Sql.Add('WHERE JobNum = '''+sJobNum+''' ');
    Open;
  end;
  with dmScorecard.qryFinishType do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT FinishType ');
    Sql.Add('FROM Parts_Finish ');
    Open;
  end;
  with dmScorecard.qryFinishColor do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT DISTINCT(Finish_Color) ');
    Sql.Add('FROM Mfg_Finishing_QuantitiesView ');
    Sql.Add('WHERE JobNum = '''+sJobNum+''' ');
    Open;
  end;
  with dmScorecard.qryCategory do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT Part ');
    Sql.Add('FROM Parts_Category ');
    Open;
  end;

  lblWoNum.Caption := 'WO # '+ sWoNum;

  if edLoggedInDateWO.Text = '' then edLoggedInDateWO.Text  := gasBinder.UserID;
  if edLoggedInByWO.Text = '' then edLoggedInByWO.Text      := DateTimeToStr(Now);
end;

procedure TfrmDelScoreForm.GetFiles(const aFolder: String);
var
  LList: TStringDynArray;
  I, J: Integer;
  LSearchOption: TSearchOption;
begin
  mScanCompleted.Close;
  mScanCompleted.Open;

  mScanDelivery.Close;
  mScanDelivery.Open;

  mComments.Close;
  mComments.Open;

  LSearchOption := TSearchOption.soAllDirectories;
  LList := TDirectory.GetFiles(aFolder, 'CompletedScan*.*', LSearchOption);
  for I := 0 to Length(LList) - 1 do
  begin
    mCompletedImport.LoadFromTextFile(LList[I]);
    while not mCompletedImport.eof do
    begin
      if mScanCompleted.Locate('BarCode',mCompletedImport.FieldByName('BarCode').AsString,[]) then
      begin
        mScanCompleted.Edit;
        for J := 1 to mCompletedImport.FieldCount - 1 do
        begin
          mScanCompleted.Fields[J].Value :=  mCompletedImport.Fields[J].Value;
          if Pos('del',LList[I]) > 0 then
            mScanCompleted.FieldByName('InsDel').AsString :=  'D'
          else
            mScanCompleted.FieldByName('InsDel').AsString :=  'E';
        end;
        mScanCompleted.Post;
      end
      else
      begin
        mScanCompleted.Insert;
        for J := 0 to mCompletedImport.FieldCount - 1 do
        begin
          mScanCompleted.Fields[J].Value :=  mCompletedImport.Fields[J].Value;
        end;
        if Pos('del',LList[I]) > 0 then
          mScanCompleted.FieldByName('InsDel').AsString :=  'D'
        else
          mScanCompleted.FieldByName('InsDel').AsString :=  'I';
        mScanCompleted.Post;
      end;

      mCompletedImport.Next;
    end;
    RenameFile(LList[i], ExtractFilePath(LList[I])+'Syncd_'+ExtractFileName(LList[I]));
  end;

  LList := TDirectory.GetFiles(aFolder, 'DeliveryScan*.*', LSearchOption);
  for I := 0 to Length(LList) - 1 do
  begin
    mDeliveryImport.LoadFromTextFile(LList[I]);
    while not mDeliveryImport.eof do
    begin
      if not(mDeliveryImport.FieldByName('DeliveryQty').IsNull) then
      begin
        if mScanDelivery.Locate('BarCode',mDeliveryImport.FieldByName('BarCode').AsString,[]) then
        begin
          mScanDelivery.Edit;
          for J := 1 to mDeliveryImport.FieldCount - 1 do
          begin
            mScanDelivery.Fields[J].Value :=  mDeliveryImport.Fields[J].Value;
          end;
          if Pos('DEL',LList[I]) > 0 then
            mScanDelivery.FieldByName('InsDel').AsString :=  'D'
          else
            mScanDelivery.FieldByName('InsDel').AsString :=  'E';
          mScanDelivery.Post;
        end
        else
        begin
          mScanDelivery.Insert;
          for J := 0 to mDeliveryImport.FieldCount - 1 do
          begin
            mScanDelivery.Fields[J].Value :=  mDeliveryImport.Fields[J].Value;
            if Pos('DEL',LList[I]) > 0 then
              mScanDelivery.FieldByName('InsDel').AsString :=  'D'
            else
              mScanDelivery.FieldByName('InsDel').AsString :=  'I';
          end;
          mScanDelivery.Post;
        end;
      end;
      mDeliveryImport.Next;
    end;
    RenameFile(LList[i], ExtractFilePath(LList[I])+'Syncd_'+ExtractFileName(LList[I]));
  end;

  LList := TDirectory.GetFiles(aFolder, 'CommentsScan*.*', LSearchOption);
  for I := 0 to Length(LList) - 1 do
  begin
    mComments.LoadFromBinaryFile(LList[I]);
    RenameFile(LList[i], ExtractFilePath(LList[I])+'Syncd_'+ExtractFileName(LList[I]));
  end;
end;

procedure TfrmDelScoreForm.GetOpenWOCompleted;
begin
  Screen.Cursor := crSQLWait;
  try
    cdsCompleted.Close;
    cdsCompleted.Open;
  finally
    Screen.Cursor := crDefault;
  end;
end;

function TfrmDelScoreForm.GetOpenWOCompletedFile: String;
var
  iniFile : TiniFile;
  IniName: String;
begin
  Result := DefCompletedFile;
  IniName := ChangeFileExt(Application.ExeName, '.INI');
  if (FileExists(IniName)) then
  begin
    IniFile := TIniFile.Create(IniName);
    Result := IniFile.ReadString('OpenWOCompleteFile','FileName',DefCompletedFile);
  end;
end;

procedure TfrmDelScoreForm.GetOpenWODelivery;
begin
  Screen.Cursor := crSQLWait;
  try
    cdsDelivery.Close;
    cdsDelivery.Open;
  finally
    Screen.Cursor := crDefault;
  end;
end;

function TfrmDelScoreForm.GetOpenWODeliveryFile: String;
var
  iniFile : TiniFile;
  IniName: String;
begin
  Result := DefDeliveryFile;
  IniName := ChangeFileExt(Application.ExeName, '.INI');
  if (FileExists(IniName)) then
  begin
    IniFile := TIniFile.Create(IniName);
    Result := IniFile.ReadString('OpenWOCompleteFile','FileName',DefDeliveryFile);
  end;
end;

function TfrmDelScoreForm.GetScannedFolder: String;
var
  iniFile : TiniFile;
  IniName: String;
begin
  Result := DefScannedFolder;
  IniName := ChangeFileExt(Application.ExeName, '.INI');
  if (FileExists(IniName)) then
  begin
    IniFile := TIniFile.Create(IniName);
    Result := IniFile.ReadString('WOScannedFolder','Path',DefScannedFolder);
  end;
end;

procedure TfrmDelScoreForm.gvPartsCategoryPropertiesValidate(Sender: TObject;
  var DisplayValue: Variant; var ErrorText: TCaption; var Error: Boolean);
begin
//  inherited;
  gvParts.DataController.DataSet.FieldValues['Category'] := DisplayValue;
  if ((DisplayValue = 'Hardware') OR (DisplayValue = 'Instructions')) then
  begin
    gvParts.DataController.DataSet.FieldValues['Wood_Type'] := 'None';
    gvParts.DataController.DataSet.FieldValues['Finish_Type'] := 'None';
    gvParts.DataController.DataSet.FieldValues['Finish_Color'] := 'None';
  end;
end;

procedure TfrmDelScoreForm.gvPartsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
//  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;

  if edWoEngineered.Text <> '' then AAllow := False;
end;

procedure TfrmDelScoreForm.gvPartsMfgDateGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
//  inherited;
    if AText <> '' then
  AText := FormatDateTime('MM/DD/YY', StrToDateTime(AText));
end;

procedure TfrmDelScoreForm.ImportScannedCompletedandDeliveryFiles;
var
  iniFile, sScannedFolder: String;
begin
  sScannedFolder := GetScannedFolder();

  if DirectoryExists(sScannedFolder) then
  begin
    mScanCompleted.Close;
    mScanCompleted.Open;
    mScanDelivery.Close;
    mScanDelivery.Open;
    mComments.Close;
    mComments.Open;
    GetFiles(sScannedFolder);
    UpdateWO();
  end;
end;

procedure TfrmDelScoreForm.IniFile1Click(Sender: TObject);
var
  iniFile: String;
begin
//  inherited;
  iniFile := ChangeFileExt(Application.ExeName, '.INI');
  if FileExists(iniFile) then
    ShellExecute(Handle, 'open', PCHar(iniFile),nil,nil,SW_SHOWNORMAL) ;
end;

procedure TfrmDelScoreForm.SetBarCodePrinter(const Value: String);
begin
  FBarCodePrinter := Value;
end;

procedure TfrmDelScoreForm.SetWorkOrderPrinter(const Value: String);
begin
  FWorkOrderPrinter := Value;
end;

procedure TfrmDelScoreForm.ToolButton3Click(Sender: TObject);
begin
//  inherited;
//  CreateCompletedandDeliveryFiles;
//  ImportScannedCompletedandDeliveryFiles;
  dmScorecard.qryWOBarCode.Close;
  dmScorecard.qryWOBarCode.Parameters.ParamByName('wonum').Value := sWoNum;
  dmScorecard.qryWOBarCode.Open;
  frxWOLabels.PrintOptions.Printer := FBarCodePrinter;
  if frxWOLabels.PrepareReport then frxWOLabels.ShowPreparedReport;
  dmScorecard.qryWOBarCode.Close;
end;

procedure TfrmDelScoreForm.UpdateWO;
var
  sSQL: String;
begin
  mScanCompleted.First;
  while not mScanCompleted.eof do
  begin
    if mScanCompleted.FieldByName('InsDel').AsString = 'D' then
    begin
      sSQL :=
          'DELETE FROM Workorder_Completed WHERE WOID = '+
            QuotedStr(mScanCompleted.FieldByName('BarCode').AsString)+' AND CompletedDate = '+
            QuotedStr(mScanCompleted.FieldByName('ScannedDateTime').AsString);
      cmdDeleteCompleted.CommandText := sSQL;
      cmdDeleteCompleted.Execute;
    end
    else
    begin
      cmdUpdateCompleted.Parameters.ParamByName('WOID').Value := mScanCompleted.FieldByName('Barcode').AsString;
      cmdUpdateCompleted.Parameters.ParamByName('CompletedDate').Value := mScanCompleted.FieldByName('ScannedDateTime').AsString;
      cmdUpdateCompleted.Parameters.ParamByName('CompletedQty').Value := mScanCompleted.FieldByName('CompletedQty').AsString;
      cmdUpdateCompleted.Parameters.ParamByName('UserID').Value := mScanCompleted.FieldByName('CompletedBy').AsString;
      cmdUpdateCompleted.Parameters.ParamByName('LocationCode').Value := mScanCompleted.FieldByName('LocationCode').AsString;
      cmdUpdateCompleted.Execute;
    end;

    mScanCompleted.Next;
  end;
  mScanCompleted.First;

  mScanDelivery.First;
  while not mScanDelivery.eof do
  begin
    if mScanDelivery.FieldByName('InsDel').AsString = 'D' then
    begin
      sSQL :=
          'DELETE FROM Workorder_Delivery WHERE WOID = '+
            QuotedStr(mScanDelivery.FieldByName('BarCode').AsString)+' AND CompletedDate = '+
            QuotedStr(mScanDelivery.FieldByName('ScannedDateTime').AsString);
      cmdDeleteDelivery.CommandText := sSQL;
      cmdDeleteDelivery.Execute;
    end
    else
    begin
      cmdUpdateDelivery.Parameters.ParamByName('WOID').Value := mScanDelivery.FieldByName('Barcode').AsString;
      cmdUpdateDelivery.Parameters.ParamByName('DeliveryDate').Value := mScanDelivery.FieldByName('ScannedDateTime').AsString;
      cmdUpdateDelivery.Parameters.ParamByName('DeliveryQty').Value := mScanDelivery.FieldByName('DeliveryQty').AsString;
      cmdUpdateDelivery.Parameters.ParamByName('UserID').Value := mScanDelivery.FieldByName('DeliveryBy').AsString;
      cmdUpdateDelivery.Execute;
    end;

    mScanDelivery.Next;
  end;
  mScanDelivery.First;

  mComments.First;
  while not mComments.eof do
  begin
    datWOComments.Close;
    datWOComments.Parameters.ParamByName('ID').Value := mComments.FieldByName('Barcode').AsInteger;
    datWOComments.Open;
    if (datWOComments.RecordCount = 0) and (Length(mComments.FieldByName('Comments').AsString) > 0) then
    begin
      datWOComments.Insert;
      datWOComments.FieldByName('WOID').AsInteger := mComments.FieldByName('Barcode').AsInteger;
      datWOComments.FieldByName('WOScannedComment').AsString := mComments.FieldByName('Comments').AsString;
      datWOComments.Post;
    end;
    if (datWOComments.RecordCount = 1) then
    begin
      datWOComments.Edit;
      datWOComments.FieldByName('WOScannedComment').AsString := mComments.FieldByName('Comments').AsString;
      datWOComments.Post;
    end;
    mComments.Next;
  end;
end;

end.
