unit ufrmProjectPCOs;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxCalendar, cxHyperLinkEdit, cxContainer, cxDBEdit, cxLabel, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.StdCtrls,
  Data.Win.ADODB, System.StrUtils, Vcl.Menus, cxGridBandedTableView,
  cxGridDBBandedTableView, ShellAPI, JvComponentBase, JvCreateProcess,
  System.UITypes;

type
  TfrmProjectPCOs = class(TForm)
    dsPCOs: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel3: TcxLabel;
    edtBuilder: TcxDBTextEdit;
    edtProjectName: TcxDBTextEdit;
    dsProject: TDataSource;
    btnNewPCO: TButton;
    qryProject: TADODataSet;
    qryPCOs: TADODataSet;
    btnViewLots: TButton;
    btnProjectSetup: TButton;
    btnProjectFolderLink: TButton;
    lvPCOs: TcxGridLevel;
    grdPCOs: TcxGrid;
    btvPCOS: TcxGridDBBandedTableView;
    btvPCOSProjectID: TcxGridDBBandedColumn;
    btvPCOSPCONumber: TcxGridDBBandedColumn;
    btvPCOSContractAddendum: TcxGridDBBandedColumn;
    btvPCOSApprovedDrawings: TcxGridDBBandedColumn;
    btvPCOSAPCSpecifications: TcxGridDBBandedColumn;
    btvPCOSBuyerOptionsProgram: TcxGridDBBandedColumn;
    btvPCOSMasterCabinetFile: TcxGridDBBandedColumn;
    btvPCOSMasterContract: TcxGridDBBandedColumn;
    btvPCOSFieldMeasureBooks: TcxGridDBBandedColumn;
    btvPCOSRequestDate: TcxGridDBBandedColumn;
    btvPCOSRequestCompleteDate: TcxGridDBBandedColumn;
    btvPCOSDescription: TcxGridDBBandedColumn;
    btvPCOSPCOID: TcxGridDBBandedColumn;
    JvCreateProcess1: TJvCreateProcess;
    btvPCOSOprionsPricing: TcxGridDBBandedColumn;
    btvPCOSMerchandisingDrawings: TcxGridDBBandedColumn;
    btvPCOSLotsAffected: TcxGridDBBandedColumn;
    procedure FormShow(Sender: TObject);
    procedure btnNewPCOClick(Sender: TObject);
    procedure btnViewLotsClick(Sender: TObject);
    procedure btvPCOSCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btvPCOSDblClick(Sender: TObject);
    procedure btvPCOSEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnProjectFolderLinkClick(Sender: TObject);
    procedure btnProjectSetupClick(Sender: TObject);
  private
    FProjectID: integer;
    FUserID: string;
    procedure GetData;
    procedure GetLatestAppVersion(sSentAppName: String);
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmProjectPCOs: TfrmProjectPCOs;
  LOCAL_APP_FOLDER:   String;
  SHARED_APP_FOLDER:  String;
  SHARED_ROOT_FOLDER: String;

implementation

{$R *.dfm}

uses udmProdSchedule, ufrmPCOsDEF, ufrmLots, ufrmProgress, udmGASBinder, ufrmProjectPlansAmendments;

procedure TfrmProjectPCOs.btnNewPCOClick(Sender: TObject);
var
  frmPCOsDEF : TfrmPCOsDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  frmPCOsDEF := TfrmPCOsDEF.Create(self);
  try
    frmPCOsDEF.PCOID := 0;
    frmPCOsDEF.ProjectID := FProjectID;
    frmPCOsDEF.UserID := FUserID;
    frmPCOsDEF.ShowModal;
  finally
    frmPCOsDEF.Release;
    GetData;
  end;
end;

procedure TfrmProjectPCOs.btvPCOSCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProjectPCOs.btvPCOSDblClick(Sender: TObject);
var
  iRecordID : integer;
  sProjectID, sPCOID: String;
  frmPCOsDEF : TfrmPCOsDEF;
begin
  inherited;
  if btvPCOs.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := btvPCOs.Controller.SelectedRecords[0].RecordIndex;
  sProjectID := VarToStr(btvPCOs.DataController.GetValue(iRecordID, btvPCOsProjectID.Index));
  sPCOID := VarToStr(btvPCOs.DataController.GetValue(iRecordID, btvPCOSPCOID.Index));

  frmPCOsDEF := TfrmPCOsDEF.Create(self);
  try
    frmPCOsDEF.PCOID := StrToIntDef(sPCOID,0);
    frmPCOsDEF.ProjectID := StrToIntDef(sProjectID,0);
    frmPCOsDEF.UserID := FUserID;
    frmPCOsDEF.ShowModal;
  finally
    frmPCOsDEF.Release;
    GetData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProjectPCOs.btvPCOSEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmProjectPCOs.btnProjectFolderLinkClick(Sender: TObject);
begin
  if Length(qryProject.FieldByName('ProjectFolderLink').AsString) = 0 then
    MessageDlg('No Project Folder Link', mtError, [mbOK],0)
  else
    ShellExecute(Handle, 'open', PChar(qryProject.FieldByName('ProjectFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmProjectPCOs.btnProjectSetupClick(Sender: TObject);
var
  frmProjectPlansAmendments: TfrmProjectPlansAmendments;
begin
  frmProjectPlansAmendments := TfrmProjectPlansAmendments.Create(Self);
  try
    frmProjectPlansAmendments.ProjectID := FProjectID;
    frmProjectPlansAmendments.UserID := FUserID;
    frmProjectPlansAmendments.ShowModal;
  finally
    frmProjectPlansAmendments.Release;
  end;

//  Screen.Cursor := crHourGlass;
//  ExecuteApp('gmProjectPlansAmendments.exe'  + ' Key=pctToday'
//     + ' User=' + FUserID
//     + ' ProjectID=' + IntToStr(FProjectID),
//     ExtractFilePath(Application.exename));
//  Screen.Cursor := crDefault;
end;

procedure TfrmProjectPCOs.btnViewLotsClick(Sender: TObject);
var
  iRecordID : integer;
  sPCOID, sPCONumber, sProjectID: String;
  frmLots: TfrmLots;
begin
  inherited;
  if btvPCOs.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := btvPCOs.Controller.SelectedRecords[0].RecordIndex;
  sPCOID := VarToStr(btvPCOs.DataController.GetValue(iRecordID, btvPCOSPCOID.Index));
  sProjectID := VarToStr(btvPCOs.DataController.GetValue(iRecordID, btvPCOsProjectID.Index));
  sPCONumber := VarToStr(btvPCOs.DataController.GetValue(iRecordID, btvPCOsPCONumber.Index));

  frmLots := TfrmLots.Create(self);
  try
    frmLots.ProjectID := StrTointDef(sProjectID,0);
    frmLots.PCOID := StrToIntDef(sPCOID,0);
    frmLots.UserID := FUserID;
    frmLots.PCONumber := StrToIntDef(sPCONumber,0);
    frmLots.ShowModal;
  finally
    frmLots.Release;
  end;
end;

procedure TfrmProjectPCOs.FormShow(Sender: TObject);
begin
  GetData;
end;

procedure TfrmProjectPCOs.GetData;
begin
  qryProject.Close;
  qryProject.Parameters.ParamByName('ProjectID').Value := FProjectID;
  qryProject.Open;

  qryPCOs.Close;
  qryPCOs.Parameters.ParamByName('ProjectID').Value := FProjectID;
  qryPCOs.Open;
end;

procedure TfrmProjectPCOs.GetLatestAppVersion(sSentAppName: String);
var
  sAppName,
  sAppParams,
  sWorkingDirectory,
  sAppVer,
  sDBServer,
  sCommandLine: String;
  bWaitForTerminate: Boolean;
begin
  sAppParams:= 'AppParams="' + RightStr(sSentAppName, Length(sSentAppName) - Pos('.exe', sSentAppName) - 4) + '"';  //get parameter for app being called
  sAppName:= LeftStr(sSentAppName, Pos('.exe', sSentAppName) + 3);  //strip off parameters
  sWorkingDirectory:=  GetCurrentDir; //ExtractFileDir(sAppName);
  sWorkingDirectory := 'C:\pcttoday\modules';
  if pos('.\', sWorkingDirectory) = 1 then begin
    sWorkingDirectory:= RightStr(sWorkingDirectory, Length(sWorkingDirectory) - 2);
    sWorkingDirectory:= ExtractFilePath(Application.ExeName) + sWorkingDirectory;
  end;

  sAppName:= ExtractFileName(sAppName);                                          //strip off any blanks
  sDBServer:= 'dbServer=' + dmgasBinder.sServer;
  with dmGASBinder.qrySearch do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT * FROM gasApps WHERE AppID = ''' + sAppName + ''' AND Active = 1');
    Open;
    if not Eof then begin
      sAppVer:= FieldByName('CurrentVersion').AsString;
    end else begin
      MessageDlg('Cannot find a current version of ' + sAppName + '. Please notify IT',
                 mtError, [mbOK], 0);
      exit;
    end;
  end;    // with

  sCommandLine := SHARED_APP_FOLDER + 'gasGUM.EXE AppID=' + sAppName + //debug
                    ' AppVer=' + sAppVer + ' AppDir=' + sWorkingDirectory +
                    ' AutoUpdate=True ' + sDBServer + ' ' + sAppParams;

  with JvCreateProcess1 do begin
    CommandLine:= sCommandLine;
    CurrentDirectory:= '';
    bWaitForTerminate:= WaitForTerminate;  //save last wait state
    WaitForTerminate:= True;
    Run;
    while state = psWaiting do begin
      Sleep(100);
      Application.ProcessMessages;
    end;    // while
    WaitForTerminate:= bWaitForTerminate;  //restore previous wait state.
  end;    // with
end;

end.



