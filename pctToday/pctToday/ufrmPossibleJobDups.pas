unit ufrmPossibleJobDups;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.StdCtrls, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, PCTExpandAll, PCTCollapseAll, PCTPrintPreview,
  PCTPageSetup, PCTPrint, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton,
  Vcl.ToolWin, System.ImageList, Vcl.ImgList, System.UITypes, cxCurrencyEdit,
  cxCalendar, System.Actions, Vcl.ActnList, System.StrUtils, cxImageComboBox,
  DateUtils, Vcl.Menus, ufrmJobNumRequest, dxUIAClasses;

type
  TfrmPossibleDups = class(TForm)
    qryPossibleDups: TADODataSet;
    dsPossibleDups: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    edtStreetNumber: TEdit;
    edtStreetName: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edtCity: TcxLookupComboBox;
    qryCities: TADODataSet;
    dsCities: TDataSource;
    btnMatching: TButton;
    tvMatches: TcxGridDBTableView;
    lvMatches: TcxGridLevel;
    grdMatches: TcxGrid;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    Separator1: TToolButton;
    btnPrint: TPCTPrint;
    btnPageSetUp: TPCTPageSetup;
    btnPrintPreview: TPCTPrintPreview;
    ToolButton2: TToolButton;
    imgLstNavButtons: TImageList;
    tvMatchesJobID: TcxGridDBColumn;
    tvMatchesJobNum: TcxGridDBColumn;
    tvMatchesPart: TcxGridDBColumn;
    tvMatchesContractorID: TcxGridDBColumn;
    tvMatchesContractor: TcxGridDBColumn;
    tvMatchesArchitectID: TcxGridDBColumn;
    tvMatchesArcitect: TcxGridDBColumn;
    tvMatchesDesignerID: TcxGridDBColumn;
    tvMatchesDesigner: TcxGridDBColumn;
    tvMatchesJob_Location: TcxGridDBColumn;
    tvMatchesAccountManagerID: TcxGridDBColumn;
    tvMatchesJobAcctManager: TcxGridDBColumn;
    tvMatchesJob_Name: TcxGridDBColumn;
    tvMatchesSales_Initial: TcxGridDBColumn;
    tvMatchesPermitID: TcxGridDBColumn;
    tvMatchesBidDate: TcxGridDBColumn;
    tvMatchesBidAmount: TcxGridDBColumn;
    tvMatchesBidLF: TcxGridDBColumn;
    tvMatchesSoldDate: TcxGridDBColumn;
    tvMatchesSoldAmount: TcxGridDBColumn;
    tvMatchesSoldLF: TcxGridDBColumn;
    tvMatchesFinalizedDate: TcxGridDBColumn;
    tvMatchesFinalizedAmount: TcxGridDBColumn;
    tvMatchesGrossFinalizedAmount: TcxGridDBColumn;
    tvMatchesGrossFinalizedLF: TcxGridDBColumn;
    tvMatchesDescription: TcxGridDBColumn;
    tvMatchesCustomerJobStatus: TcxGridDBColumn;
    tvMatchesStreet_Num: TcxGridDBColumn;
    tvMatchesStreet_Name: TcxGridDBColumn;
    tvMatchesLoginDate: TcxGridDBColumn;
    tvMatchesCabinetJobStage: TcxGridDBColumn;
    tvMatchesCurrentDate: TcxGridDBColumn;
    tvMatchesCurrentAmount: TcxGridDBColumn;
    tvMatchesCurrentLF: TcxGridDBColumn;
    tvMatchesPossibleMatches: TcxGridDBColumn;
    tvMatchesLinkedCount: TcxGridDBColumn;
    tvMatchesClosedReason: TcxGridDBColumn;
    tvMatchesClosedDetail: TcxGridDBColumn;
    tvMatchesClosedDate: TcxGridDBColumn;
    tvMatchesProjectType: TcxGridDBColumn;
    tvMatchesClosedComments: TcxGridDBColumn;
    tvMatchesPermitLinked: TcxGridDBColumn;
    tvMatchesMeetingCount: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
    styBold: TcxStyle;
    styGreen: TcxStyle;
    styYellow: TcxStyle;
    styRed: TcxStyle;
    btnNewJob: TButton;
    btnAddOn: TButton;
    stySkyBlue: TcxStyle;
    pmPossible: TPopupMenu;
    ProductInputForm2: TMenuItem;
    PermitForm2: TMenuItem;
    procedure btnMatchingClick(Sender: TObject);
    procedure tvMatchesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvMatchesCabinetJobStageStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMatchesCustomerJobStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMatchesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnNewJobClick(Sender: TObject);
    procedure btnAddOnClick(Sender: TObject);
    procedure tvMatchesLoginDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure ProductInputForm2Click(Sender: TObject);
    procedure PermitForm2Click(Sender: TObject);
    procedure pmPossiblePopup(Sender: TObject);
    procedure edtCityExit(Sender: TObject);
    procedure edtStreetNumberExit(Sender: TObject);
  private
    FCity: String;
    FStreetNumber: String;
    FStreetName: String;
    FUserID: string;
    FDashboardUser: String;
    { Private declarations }
    procedure GetMatches(const aCity, aStreetNumber, aStreetName: String);
    procedure SetCity(const Value: String);
    procedure SetStreetNumber(const Value: String);
    procedure SetStreetName(const Value: String);
    procedure SetUserID(const Value: string);
    procedure SetDashboardUser(const Value: String);
  public
    { Public declarations }
    property City: String read FCity write SetCity;
    property StreetNumber: String read FStreetNumber write SetStreetNumber;
    property StreetName: String read FStreetName write SetStreetName;
    property UserID: string read FUserID write SetUserID;
    property DashboardUser: String read FDashboardUser write SetDashboardUser;
  end;

var
  frmPossibleDups: TfrmPossibleDups;

implementation

{$R *.dfm}

uses udmPctToday, ufrmPermitMaintenance, ufrmProductLines,
  pctUserClass;

procedure TfrmPossibleDups.btnAddOnClick(Sender: TObject);
//var
//  frmJobNumRequest: TfrmJobNumRequest;
begin
  Screen.Cursor := crSQLWait;
  FCity := edtCity.Text;
  FStreetNumber := edtStreetNumber.Text;
  FStreetName := edtStreetName.Text;

//  frmJobNumRequest :=TfrmJobNumRequest.Create(Self);
  try
    frmJobNumRequest.sSelectedDashboardUser := FDashboardUser;
    frmJobNumRequest.bNewJob := False;
    frmJobNumRequest.bIsAddOn := True;
    frmJobNumRequest.City := FCity;
    frmJobNumRequest.StreetNumber := FStreetNumber;
    frmJobNumRequest.StreetName := FStreetName;
    frmJobNumRequest.ShowModal;
  finally
//    frmJobNumRequest.Release;
  end;
  Close;
  Screen.Cursor := crDefault;
end;

procedure TfrmPossibleDups.btnMatchingClick(Sender: TObject);
begin
  qryPossibleDups.Close;
  edtCity.ItemIndex := -1;
  edtStreetNumber.Clear;
  edtStreetName.Clear;
  edtCity.SetFocus;
end;

procedure TfrmPossibleDups.btnNewJobClick(Sender: TObject);
//var
//  frmJobNumRequest: TfrmJobNumRequest;
begin
  Screen.Cursor := crSQLWait;
  FCity := edtCity.Text;
  FStreetNumber := edtStreetNumber.Text;
  FStreetName := edtStreetName.Text;

//  frmJobNumRequest :=TfrmJobNumRequest.Create(Self);
  try
    frmJobNumRequest.sSelectedDashboardUser := FDashboardUser;
    frmJobNumRequest.bNewJob := True;
    frmJobNumRequest.bIsAddOn := False;
    frmJobNumRequest.City := FCity;
    frmJobNumRequest.StreetNumber := FStreetNumber;
    frmJobNumRequest.StreetName := FStreetName;
    frmJobNumRequest.ShowModal;
  finally
//    frmJobNumRequest.Release;
  end;
  GetMatches(edtCity.Text, edtStreetNumber.Text, edtStreetName.Text);
  Screen.Cursor := crDefault;
end;

procedure TfrmPossibleDups.edtCityExit(Sender: TObject);
begin
  GetMatches(edtCity.Text, edtStreetNumber.Text, edtStreetName.Text);
end;

procedure TfrmPossibleDups.edtStreetNumberExit(Sender: TObject);
begin
  GetMatches(edtCity.Text, edtStreetNumber.Text, edtStreetName.Text);
end;

procedure TfrmPossibleDups.FormShow(Sender: TObject);
begin
  qryCities.Close;
  qryCities.Open;

  btnNewJob.Visible := pctUser.IsAccountManager;
  btnAddOn.Visible := not(btnNewJob.Visible);
  btnNewJob.Visible := not(btnNewJob.Visible);
end;

procedure TfrmPossibleDups.GetMatches(const aCity, aStreetNumber,
  aStreetName: String);
begin
  if Length(aCity) = 0 then exit;

  qryPossibleDups.Close;
  qryPossibleDups.Parameters.ParamByName('City').Value := aCity;
  qryPossibleDups.Parameters.ParamByName('StreetNumber').Value := aStreetNumber;
  qryPossibleDups.Parameters.ParamByName('StreetName').Value := aStreetName;
  qryPossibleDups.Open;
end;

procedure TfrmPossibleDups.PermitForm2Click(Sender: TObject);
var
  iRecordID: integer;
  frmPermitMaint : TfrmPermitMaint;
begin
  inherited;
  if tvMatches.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvMatches.Controller.SelectedRecords[0].RecordIndex;

  Screen.Cursor := crSQLWait;
  frmPermitMaint := TfrmPermitMaint.Create(Self);
  try
    frmPermitMaint.ContractorName :=
      VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesContractor.Index));
    frmPermitMaint.ContractorID :=
      StrToIntDef(VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesContractorID.Index)),0);
    frmPermitMaint.PermitID :=
      StrToIntDef(VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesPermitID.Index)), 0);
    frmPermitMaint.ShowModal;
  finally
    frmPermitMaint.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPossibleDups.pmPossiblePopup(Sender: TObject);
var
  iRecordID: integer;
  sPermitID: String;
begin
  inherited;
  if tvMatches.Controller.SelectedRecordCount < 1 then
  begin
    PermitForm2.Enabled := False;
    exit;
  end;

  iRecordID := tvMatches.Controller.SelectedRecords[0].RecordIndex;
  sPermitID := VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesPermitID.Index));

  PermitForm2.Enabled := (Length(sPermitID) > 0) and (sPermitID <> '0');
end;

procedure TfrmPossibleDups.ProductInputForm2Click(Sender: TObject);
var
  iRecordID : integer;
  sJobID: String;
  frmProductLines : TfrmProductLines;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  iRecordID := tvMatches.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesJobID.Index));
  frmProductLines := TfrmProductLines.Create(Self);
  try
    frmProductLines.JobID := StrToIntDef(sJobID,0);
    frmProductLines.UserID := FUserID;
    frmProductLines.ShowAppliance := False;
    frmProductLines.ShowCounterTop := False;
    frmProductLines.ShowFloor := False;
    frmProductLines.ShowDesign := False;
    frmProductLines.ShowWindow := False;
    frmProductLines.Show;
  finally
//    frmProductLines.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPossibleDups.SetCity(const Value: String);
begin
  FCity := Value;
end;

procedure TfrmPossibleDups.SetDashboardUser(const Value: String);
begin
  FDashboardUser := Value;
end;

procedure TfrmPossibleDups.SetStreetName(const Value: String);
begin
  FStreetName := Value;
end;

procedure TfrmPossibleDups.SetStreetNumber(const Value: String);
begin
  FStreetNumber := Value;
end;

procedure TfrmPossibleDups.SetUserID(const Value: string);
begin
  FUserID := Value;
end;

procedure TfrmPossibleDups.tvMatchesCabinetJobStageStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'03') or
      ContainsText(VarToStr(ARecord.Values[AItem.Index]),'04') or
       ContainsText(VarToStr(ARecord.Values[AItem.Index]),'05') or
        ContainsText(VarToStr(ARecord.Values[AItem.Index]),'06') or
         ContainsText(VarToStr(ARecord.Values[AItem.Index]),'07') or
          ContainsText(VarToStr(ARecord.Values[AItem.Index]),'08') then
    aStyle := styGreen;

  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'09') or
      ContainsText(VarToStr(ARecord.Values[AItem.Index]),'10') or
       ContainsText(VarToStr(ARecord.Values[AItem.Index]),'11') then
    aStyle := styRed;
end;

procedure TfrmPossibleDups.tvMatchesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmPossibleDups.tvMatchesCustomerJobStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Awarded') then aStyle := styGreen;
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Bidding') then aStyle := styYellow;
  if Length(VarToStr(ARecord.Values[AItem.Index])) = 0 then aStyle := styRed;
end;

procedure TfrmPossibleDups.tvMatchesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmPossibleDups.tvMatchesLoginDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Days: integer;
begin
  Days := DaysBetween(Date,ARecord.Values[AItem.Index]);
  if ABS(Days) > (365 * 2) then AStyle := styRed;
end;

end.
