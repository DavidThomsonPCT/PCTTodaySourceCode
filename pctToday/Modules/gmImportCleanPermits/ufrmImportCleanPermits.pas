unit ufrmImportCleanPermits;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, ADODB, dxmdaset,
  DB, dxSkinsCore, dxSkinscxPCPainter, StdCtrls, dxGDIPlusClasses, cxPC,
  cxControls, ShellAPI, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxStyles, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxLookAndFeels, cxLookAndFeelPainters, dxCore, cxDateUtils, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, cxDBEdit, System.UITypes, dxBarBuiltInMenu,
  Vcl.AppEvnts, cxCurrencyEdit, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  dxUIAClasses;

type
  TListBox = class(StdCtrls.TListBox)
  protected
    procedure WMDropFiles(var Message: TWMDropFiles); message WM_DROPFILES;
    procedure CreateWnd; override;
    procedure DestroyWnd; override;
  end;

type
  TCharSet = set of Char;

type
  TfrmImportCleanPermits = class(TPCTSecureForm)
    pnlOneFile: TPanel;
    pnlPageControl: TPanel;
    qryReportDate: TADODataSet;
    qryPermitColumns: TADODataSet;
    qryInsertColumns: TADODataSet;
    dsReportDate: TDataSource;
    OpenDialog1: TOpenDialog;
    memTbl: TdxMemData;
    dsMem: TDataSource;
    cmdCreateTempTable: TADOCommand;
    cmdInsertData: TADOCommand;
    cmdInsertPermits: TADOCommand;
    spCleanPermitData: TADOStoredProc;
    cxPageControl1: TcxPageControl;
    tsDragDrop: TcxTabSheet;
    tsImportData: TcxTabSheet;
    pnlFiles: TPanel;
    pnlProcessFiles: TPanel;
    lbFileList: TListBox;
    btnProcessFiles: TButton;
    Label1: TLabel;
    deReportDate: TcxDateEdit;
    btnGetFiles: TButton;
    btnFilterGrid: TButton;
    btnCleanUpdate: TButton;
    MainMenu1: TMainMenu;
    Files1: TMenuItem;
    OneFileImport1: TMenuItem;
    pnlGrid: TPanel;
    grd: TcxGrid;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    qryFileImported: TADODataSet;
    qryRecordsImported: TADODataSet;
    cmdupdLeadsFollowUp: TADOCommand;
    cmdUpdContractorID: TADOCommand;
    cmdUpdNewRemodel: TADOCommand;
    cmdArchive: TADOCommand;
    N1: TMenuItem;
    ImportHistory1: TMenuItem;
    GroupBox1: TGroupBox;
    qryLastImport: TADODataSet;
    dsLastImport: TDataSource;
    Label2: TLabel;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBDateEdit1: TcxDBDateEdit;
    Label4: TLabel;
    cxDBTextEdit2: TcxDBTextEdit;
    cxDBDateEdit2: TcxDBDateEdit;
    updAssignAccountManager: TADOCommand;
    tsSummary: TcxTabSheet;
    qrySummary: TADODataSet;
    dsSummary: TDataSource;
    cmdCreateFollowUps: TADOCommand;
    updClosed2YersOld: TADOCommand;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    grdSummary: TcxGrid;
    tvSummary: TcxGridDBTableView;
    tvSummaryRank: TcxGridDBColumn;
    tvSummaryCustomer: TcxGridDBColumn;
    tvSummaryNonCustomer: TcxGridDBColumn;
    tvSummaryTotal: TcxGridDBColumn;
    lvSummary: TcxGridLevel;
    Splitter1: TSplitter;
    grdClosed: TcxGrid;
    tvClosed: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    lvClosed: TcxGridLevel;
    qryClosed: TADODataSet;
    dsClosed: TDataSource;
    spContractorAnalysis: TADOStoredProc;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnProcessFilesClick(Sender: TObject);
    procedure btnGetFilesClick(Sender: TObject);
    procedure btnFilterGridClick(Sender: TObject);
    procedure btnCleanUpdateClick(Sender: TObject);
    procedure OneFileImport1Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ImportHistory1Click(Sender: TObject);

  private
    { Private declarations }
    inFile: TStringList;
    procedure BreakOutStreetAddress(const sOriginalAddress: String; var sStNum, sStName: String);
//    procedure WMDropFiles(var Msg: TMessage); message WM_DROPFILES;
    function ExtractNumberInString(sChaine: String): String;
    procedure FilterGrid;
    function FormatPhoneNumber(strIn: String): String;
    procedure ImportPermitData;
    procedure InsertData(const aFileName: String);
    procedure ArchiveData(const aFileName: String);
    function ItemExists(aListBox: TListBox; const aItem: string): Boolean;
    function FileImported(const aFileName: string): Boolean;
    function RecordsImported(): integer;
  public
    { Public declarations }
  end;

var
  frmImportCleanPermits: TfrmImportCleanPermits;

implementation

uses uGasBinder, udmImportCleanPermits, ufrmImportHistory;

{$R *.dfm}

procedure TfrmImportCleanPermits.ArchiveData(const aFileName: String);
var
  R: Integer;
  C: Integer;
  SQL: String;
  sFileName, sReportDate: String;
begin
  inherited;

  sFileName := ExtractFileName(aFileName);

  if FileImported(sFileName) then
  begin
    MessageDlg('This file "'+sFileName+'" has already been imported.', mtError, [mbOK], 0);
  end
  else
  begin
    Screen.Cursor := crHourGlass;

    tv.DataController.Filter.BeginUpdate;
    try
      tv.DataController.Filter.Root.Clear;
    finally
      tv.DataController.Filter.EndUpdate;
    end;

    qryInsertColumns.Open;
    with tv.DataController do
    begin
      for R := 0 to FilteredRecordCount - 1 do
      begin
        SQL := 'INSERT INTO PermitsCSV (';

        for C := 0 to tv.ColumnCount - 1 do
        begin
          if (qryInsertColumns.Locate('CSVField',tv.Columns[C].Caption,[])) then
          begin
            if (Length(DisplayTexts[FilteredRecordIndex[R], C]) > 0) then
            begin
              SQL := SQL + qryInsertColumns.FieldByName('DBField').AsString+ ',';
            end;
          end;
        end;
        SQL := SQL+'ReportDate, OriginalFileName) VALUES (';

        for C := 0 to tv.ColumnCount - 1 do
        begin
          if (qryInsertColumns.Locate('CSVField',tv.Columns[C].Caption,[])) then
          begin
            if (Length(DisplayTexts[FilteredRecordIndex[R], C]) > 0) then
            begin
              SQL := SQL+QuotedStr(DisplayTexts[FilteredRecordIndex[R], C])+ ',';
            end;
          end;
        end;
        sReportDate := DateToStr(deReportDate.Date);
        SQL := SQL +QuotedStr(DateToStr(deReportDate.Date))+','+QuotedStr(ExtractFileName(aFileName))+')';
        cmdInsertData.CommandText := SQL;
        cmdInsertData.Execute;
      end;
    end;

    qryInsertColumns.Close;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmImportCleanPermits.BreakOutStreetAddress(const sOriginalAddress: String; var sStNum, sStName: String);
  //***************************************************************************************
  function IsNumber(sNumStr: String): Boolean;
    type TCharSet = set of Char;
    //*************************************************************************************
    function StripNonNumeric(const S: String): String;
      //***********************************************************************************
      function StripNonConforming(const sInStr: String; const ValidChars: TCharSet): String;
      var
        I: Integer;
      begin
        //strip non conforming characters from string
        for I := 1 to Length(sInStr) do
          if sInStr[I] in ValidChars then
            Result:= Result + sInStr[I];
      end;
      //XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
    begin
      //strip non numeric characters from string;
      Result:= StripNonConforming(S, ['0'..'9']);
    end;
    //XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
  begin
    //check if sent string is a number
    //entire string must match for a successful result.
    if StripNonNumeric(sNumStr) = sNumStr then
      Result:= True
    else
      Result:= False;
  end;
  //XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
var
  sNum: String;
  iSpacePos: Integer;
begin 
  iSpacePos:= Pos(' ', sOriginalAddress);
  sStNum:= '';
  sStName:= sOriginalAddress;
  if iSpacePos <= 0 then  //no spaces, assume this is only a street name.
    exit;

  sNum:= LeftStr(sOriginalAddress, iSpacePos -1);
  if IsNumber(sNum) then begin
    sStNum:= sNum;
    sStName:= RightStr(sOriginalAddress, (Length(sOriginalAddress) - iSpacePos));
  end;
end;

procedure TfrmImportCleanPermits.btnCleanUpdateClick(Sender: TObject);
begin
  inherited;
  ArchiveData(OpenDialog1.FileName);
  InsertData(OpenDialog1.FileName);

  MessageDlg('File Imported.  Total Records Imported : '+IntToStr(RecordsImported), mtInformation, [mbOK], 0);
end;

procedure TfrmImportCleanPermits.btnFilterGridClick(Sender: TObject);
begin
  inherited;
  FilterGrid;
end;

procedure TfrmImportCleanPermits.btnGetFilesClick(Sender: TObject);
var
  sWeekNo, sYear, sWeek: String;
begin
  inherited;
  if OpenDialog1.Execute then
  begin
    Screen.Cursor := crHourGlass;
    sWeekNo := ExtractNumberInString(OpenDialog1.FileName);
    sWeekNo := Copy(sWeekNo,1,Length(sWeekNo)-1);
    sYear := Copy(sWeekNo,1,4);
    sWeek := Copy(sWeekNo,5,Length(sweekNo)-4);

    qryReportDate.Close;

    inFile.Clear;
    inFile.LoadFromFile(OpenDialog1.FileName);
    ImportPermitData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmImportCleanPermits.btnProcessFilesClick(Sender: TObject);
var
  I: Integer;
  sWeekNo, sYear, sWeek: String;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  for I := 0 to lbFileList.Items.Count - 1 do
  begin
    sWeekNo := ExtractNumberInString(ExtractFileName(lbFileList.Items[I]));
    sWeekNo := Copy(sWeekNo,1,Length(sWeekNo)-1);
    sYear := Copy(sWeekNo,1,4);
    sWeek := Copy(sWeekNo,5,Length(sweekNo)-4);

    qryReportDate.Close;
    qryReportDate.Parameters.ParamByName('WeekNumber').Value := sWeek;
    qryReportDate.Parameters.ParamByName('Year').Value := sYear;
    qryReportDate.Open;
//    deReportDate.Date := qryReportDate.Fields[0].AsDateTime;
    deReportDate.Date := Date;
    qryReportDate.Close;

    inFile.Clear;
    inFile.LoadFromFile(lbFileList.Items[I]);
    ImportPermitData;
    ArchiveData(lbFileList.Items[I]);
    FilterGrid;
    InsertData(lbFileList.Items[I]);
    updAssignAccountManager.Execute;
    updClosed2YersOld.Execute;
  end;

  repeat
    lbFileList.Items.Delete(0);
  until (lbFileList.Items.Count = 0);

  MessageDlg('All Files Imported.  Total Records Imported : '+IntToStr(RecordsImported), mtInformation, [mbOK], 0);
  qrySummary.Close;
  qrySummary.Open;
  qryClosed.Close;
  qryClosed.Open;
//  spContractorAnalysis.ExecProc;
  Screen.Cursor := crDefault;
end;

function TfrmImportCleanPermits.ExtractNumberInString(sChaine: String): String;
var
  i: Integer;
begin
  Result := '';
  for i := 1 to length(sChaine) do
  begin
    if sChaine[i] in ['0'..'9'] then Result := Result + sChaine[i];
  end;
end;

function TfrmImportCleanPermits.FileImported(const aFileName: string): Boolean;
begin
  Result := False;
  qryFileImported.Close;
  qryFileImported.Parameters.ParamByName('FileName').Value := aFileName;
  qryFileImported.Open;
  Result := qryFileImported.RecordCount > 0;
  qryFileImported.Close;
end;

procedure TfrmImportCleanPermits.FilterGrid;
var
  fltr1, fltr2: TcxFilterCriteriaItemList;
begin
  tv.DataController.Filter.BeginUpdate;
  try
    tv.DataController.Filter.Root.Clear;
    fltr1 := tv.DataController.Filter.Root.AddItemList(fboOR);
//    fltr1.AddItem(tv.GetColumnByFieldName('const_type'),foEqual, 'Comm Rmdl, Addn, Int Fin','Comm Rmdl, Addn, Int Fin');
    fltr1.AddItem(tv.GetColumnByFieldName('const_type'),foEqual, 'Res Rmdl, Addn, Int Fin', 'Res Rmdl, Addn, Int Fin');
    fltr1.AddItem(tv.GetColumnByFieldName('const_type'),foEqual, 'Single Family Homes', 'Single Family Homes');
    fltr2 := fltr1.AddItemList(fboAND);
    fltr2.AddItem(tv.GetColumnByFieldName('pmt_class'), foEqual, 'Commerical','Commerical');
    fltr2.AddItem(tv.GetColumnByFieldName('fpmt_value'), foGreaterEqual, '1000000', '1000000');
  finally
    tv.DataController.Filter.Active := True;
    tv.DataController.Filter.EndUpdate;
  end;
end;

function TfrmImportCleanPermits.FormatPhoneNumber(strIn: String): String;
begin
  Result := strIn;  // default result  
  if strIn = '' then
    exit;
  if Pos('(', strIn) <> 0 then   // already formatted
    exit;
  // includes area code  
  if Length(strIn) > 7 then begin    
    if Pos('-', strIn) = 0 then
      Result := '(' + Copy(strIn,1,3) + ') ' + Copy(strIn,4,3) + '-' + Copy(strIn,7,4)
    else  
      Result := '(' + Copy(strIn,1,3) + ') ' + Copy(strIn,4,Length(strIn));
  end
  else  // no area code
    if Pos('-', strIn) <> 0 then
      Result := Copy(strIn,1,3) + '-' + Copy(strIn,4,4)     
    else
      Result := strIn;  
end;

procedure TfrmImportCleanPermits.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  inFile.Free;
  qryPermitColumns.Close;
end;

procedure TfrmImportCleanPermits.FormCreate(Sender: TObject);
begin
  FormRev := '1.0r';
  inherited;
//  DragAcceptFiles(Handle, True);
end;

procedure TfrmImportCleanPermits.FormDestroy(Sender: TObject);
begin
  inherited;
//  DragAcceptFiles(Handle, False);
end;

procedure TfrmImportCleanPermits.FormShow(Sender: TObject);
begin
  inherited;
  tsImportData.Visible := False;
  cxPageControl1.ActivePageIndex := 0;
  inFile := TStringList.Create;
  deReportDate.Date := Date;
  qryPermitColumns.Open;
  qryLastImport.Open;
  qrySummary.Close;
  qrySummary.Open;
end;

procedure TfrmImportCleanPermits.ImportHistory1Click(Sender: TObject);
var
  frmImportHistory: TfrmImportHistory;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmImportHistory := TfrmImportHistory.Create(Self);
  try
    frmImportHistory.ShowModal;
  finally
    frmImportHistory.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmImportCleanPermits.ImportPermitData;
var
  I: Integer;
  header: TStringList;
  J: Integer;
  ValueIndex : integer;
  sStreetNum, sStreetName: String;
begin
  header := TStringList.Create;
  header.DelimitedText := inFile.Strings[0];

  ValueIndex := 0;

  memTbl.Close;
  memTbl.Fields.Clear;
  memTbl.FieldDefs.Clear;
  try
    for I := 0 to header.Count - 1 do
    begin
      with memTbl.FieldDefs.AddFieldDef do
      begin
        Name := header.Strings[i];
        DataType := ftString;
        Size := 250;
        Required := False;
        CreateField(memTbl);
      end;
    end;

    with memTbl.FieldDefs.AddFieldDef do
    begin
      Name := 'fpmt_value';
      DataType := ftFloat;
      Required := False;
      CreateField(memTbl);
    end;

    with memTbl.FieldDefs.AddFieldDef do
    begin
      Name := 'site_numbr';
      DataType := ftString;
      Size := 250;
      Required := False;
      CreateField(memTbl);
    end;
    with memTbl.FieldDefs.AddFieldDef do
    begin
      Name := 'ownr_numbr';
      DataType := ftString;
      Size := 250;
      Required := False;
      CreateField(memTbl);
    end;
    with memTbl.FieldDefs.AddFieldDef do
    begin
      Name := 'bldr_numbr';
      DataType := ftString;
      Size := 250;
      Required := False;
      CreateField(memTbl);
    end;

    memTbl.DisableControls;
    memTbl.Open;

    for I := 1 to inFile.Count - 1 do
    begin
      header.Clear;
      header.DelimitedText := inFile.Strings[I];
      memTbl.Insert;

      for J := 0 to header.Count - 1 do
        memTbl.Fields[J].AsString := header.Strings[J];

      memTbl.Post;
    end;
  finally
    header.Free;
  end;

  if tv.ColumnCount = 0 then tv.DataController.CreateAllItems;

  for I := 0 to tv.ColumnCount - 1 do
  begin
    tv.Columns[I].Width := 100;

    if qryPermitColumns.Locate('CSVField',tv.Columns[I].Caption,[]) then
      tv.Columns[I].Visible := True
    else
      tv.Columns[I].Visible := False;

    if tv.Columns[I].Caption = 'pmt_value' then
    begin
      tv.Columns[I].Visible := False;
      ValueIndex := tv.Columns[I].Index;
    end;
    if tv.Columns[I].Caption = 'fpmt_value' then
    begin
      tv.Columns[I].Visible := True;
      tv.Columns[I].Index := ValueIndex + 1;
    end;

    tv.GetColumnByFieldName('site_numbr').Index := tv.GetColumnByFieldName('site_addrs').Index-1;
    tv.GetColumnByFieldName('site_numbr').Width := 75;

    tv.GetColumnByFieldName('ownr_numbr').Index := tv.GetColumnByFieldName('ownr_st').Index-1;
    tv.GetColumnByFieldName('ownr_numbr').Width := 75;

    tv.GetColumnByFieldName('bldr_numbr').Index := tv.GetColumnByFieldName('bldr_st').Index-1;
    tv.GetColumnByFieldName('bldr_numbr').Width := 75;
  end;

  tv.OptionsView.Footer := True;
  tv.OptionsView.FooterMultiSummaries := True;
  tv.DataController.Summary.FooterSummaryItems.Clear;
  tv.DataController.Summary.FooterSummaryItems.Add(tv.Columns[0],spFooter, skCount);

  memTbl.First;
  while not memTbl.eof do
  begin
    memTbl.Edit;
    memTbl.FieldByName('fpmt_value').AsFloat := StrToFloatDef(memTbl.FieldByName('pmt_value').AsString,0);
    memTbl.Post;
    memTbl.Next;
  end;

  memTbl.First;
  while not memTbl.eof do
  begin
    BreakOutStreetAddress(memTbl.FieldByName('site_addrs').AsString,sStreetNum, sStreetName);
    memTbl.Edit;
    memTbl.FieldByName('site_numbr').AsString := sStreetNum;
    memTbl.FieldByName('site_addrs').AsString := sStreetName;

    BreakOutStreetAddress(memTbl.FieldByName('ownr_st').AsString,sStreetNum, sStreetName);
    memTbl.FieldByName('ownr_numbr').AsString := sStreetNum;
    memTbl.FieldByName('ownr_st').AsString := sStreetName;

    BreakOutStreetAddress(memTbl.FieldByName('bldr_st').AsString,sStreetNum, sStreetName);
    memTbl.FieldByName('bldr_numbr').AsString := sStreetNum;
    memTbl.FieldByName('bldr_st').AsString := sStreetName;

    memTbl.FieldByName('ownr_pvtel').AsString := FormatPhoneNumber(memTbl.FieldByName('ownr_pvtel').AsString);
    memTbl.FieldByName('bldr_cotel').AsString := FormatPhoneNumber(memTbl.FieldByName('bldr_cotel').AsString);
    memTbl.Post;
    memTbl.Next;
  end;


  memTbl.EnableControls;
  memTbl.First;
  tv.DataController.GotoFirst;
end;

procedure TfrmImportCleanPermits.InsertData(const aFileName: String);
var
  R: Integer;
  C: Integer;
  SQL: String;
  sFileName, sReportDate: String;
begin
  inherited;

  sFileName := ExtractFileName(aFileName);

  if FileImported(sFileName) then
  begin
    MessageDlg('This file "'+sFileName+'" has already been imported.', mtError, [mbOK], 0);
  end
  else
  begin
    Screen.Cursor := crHourGlass;
    cmdCreateTempTable.Execute;
    qryInsertColumns.Open;
    with tv.DataController do
    begin
      for R := 0 to FilteredRecordCount - 1 do
      begin
        SQL := 'INSERT INTO tmpPermits (';

        for C := 0 to tv.ColumnCount - 1 do
        begin
          if (qryInsertColumns.Locate('CSVField',tv.Columns[C].Caption,[])) then
          begin
            if (Length(DisplayTexts[FilteredRecordIndex[R], C]) > 0) then
            begin
              SQL := SQL + qryInsertColumns.FieldByName('DBField').AsString+ ',';
            end;
          end;
        end;
        SQL := SQL+'ReportDate, OriginalFileName) VALUES (';

        for C := 0 to tv.ColumnCount - 1 do
        begin
          if (qryInsertColumns.Locate('CSVField',tv.Columns[C].Caption,[])) then
          begin
            if (Length(DisplayTexts[FilteredRecordIndex[R], C]) > 0) then
            begin
              SQL := SQL+QuotedStr(DisplayTexts[FilteredRecordIndex[R], C])+ ',';
            end;
          end;
        end;
        sReportDate := DateToStr(deReportDate.Date);
        SQL := SQL +QuotedStr(DateToStr(deReportDate.Date))+','+QuotedStr(ExtractFileName(aFileName))+')';
        cmdInsertData.CommandText := SQL;
        AppLog.msg := SQL;
        cmdInsertData.Execute;
      end;
    end;

    qryInsertColumns.Close;
    spCleanPermitData.ExecProc;
    cmdInsertPermits.Execute;
    cmdUpdContractorID.Execute;
//    cmdUpdLeadsFollowUp.Execute;
    cmdUpdNewRemodel.Execute;
    cmdCreateFollowUps.Execute;
    Screen.Cursor := crDefault;

//    MessageDlg('File '+aFileName+' Imported.', mtInformation, [mbOK], 0);

    tv.DataController.Filter.BeginUpdate;
    try
      tv.DataController.Filter.Root.Clear;
    finally
      tv.DataController.Filter.EndUpdate;
    end;
    memTbl.Close;
  end;
end;

function TfrmImportCleanPermits.ItemExists(aListBox: TListBox;
  const aItem: string): Boolean;
begin
  Result := aListBox.Items.IndexOf(aItem) >= 0;
end;

procedure TfrmImportCleanPermits.OneFileImport1Click(Sender: TObject);
begin
  inherited;
  tsImportData.Visible := True;
  pnlOneFile.Visible := True;
  cxPageControl1.ActivePageIndex := 1;
end;

function TfrmImportCleanPermits.RecordsImported: integer;
var
  FRecordsImported: integer;
begin
  qryRecordsImported.Close;
  qryRecordsImported.Parameters.ParamByName('Date').Value := FormatDateTime('yyyy-mm-dd',Date);
  qryRecordsImported.Open;
  if qryRecordsImported.RecordCount = 1 then
    FRecordsImported := qryRecordsImported.Fields[0].AsInteger
  else
    FRecordsImported := 0;

  Result := FRecordsImported;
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
