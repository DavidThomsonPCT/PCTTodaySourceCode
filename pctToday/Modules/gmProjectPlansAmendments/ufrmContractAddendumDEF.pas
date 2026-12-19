unit ufrmContractAddendumDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxMemo, cxTextEdit, cxCurrencyEdit, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ToolWin, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, PCTExpandAll, PCTCollapseAll, cxDBLookupComboBox,
  System.UITypes, dxUIAClasses, Vcl.Menus, cxLookupEdit, cxDBLookupEdit,
  cxButtons, System.StrUtils;

type
  TfrmContractAddendumDEF = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    alContractAddendum: TActionList;
    acSaveAmendment: TAction;
    acCancelAmendment: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    Label1: TLabel;
    datContractAddendum: TFDQuery;
    dsContractAddendum: TDataSource;
    edtAddendum: TcxDBCurrencyEdit;
    mComments: TcxDBMemo;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    edtLoggedDate: TcxDBDateEdit;
    edtLoggedBy: TcxDBTextEdit;
    cmdAdd: TFDCommand;
    qryAddendumExists: TFDQuery;
    Label5: TLabel;
    edtBidRevision: TcxDBTextEdit;
    Label6: TLabel;
    edtReleasePhase: TcxDBTextEdit;
    qryNextAddendum: TFDQuery;
    qryPlansContractAddendum: TFDQuery;
    dsPlansContractAddendum: TDataSource;
    pnlAmendmentPlanInfo: TJvCaptionPanel;
    grdPlansAmendments: TcxGrid;
    tvPlansAmendments: TcxGridDBTableView;
    tvPlansAmendmentsID: TcxGridDBColumn;
    tvPlansAmendmentsProjectID: TcxGridDBColumn;
    tvPlansAmendmentsPlanID: TcxGridDBColumn;
    tvPlansAmendmentsPlanName: TcxGridDBColumn;
    tvPlansAmendmentsAddendum: TcxGridDBColumn;
    tvPlansAmendmentsBaseHouseAmount: TcxGridDBColumn;
    tvPlansAmendmentsNotes: TcxGridDBColumn;
    lvPlansAmendments: TcxGridLevel;
    qryPlans: TFDQuery;
    dsPlans: TDataSource;
    tvPlansAmendmentsSortOrder: TcxGridDBColumn;
    tvPlansAmendmentsContractAddendumID: TcxGridDBColumn;
    cmdCopyPlanRoom: TFDCommand;
    tvPlansAmendmentsOCIPAmount: TcxGridDBColumn;
    qryShowOCIP: TFDQuery;
    tvPlansAmendmentsPCOStatus: TcxGridDBColumn;
    pmRooms: TPopupMenu;
    Rooms1: TMenuItem;
    Label7: TLabel;
    tvPlansAmendmentsCancelledDate: TcxGridDBColumn;
    qryChangeOrder: TFDQuery;
    dsChangeOrder: TDataSource;
    Label8: TLabel;
    Label9: TLabel;
    edtFileName: TcxDBTextEdit;
    edtVersion: TcxDBCurrencyEdit;
    cbChangeOrderID: TcxDBLookupComboBox;
    edtProposalFilename: TcxDBTextEdit;
    btnAddPlan: TcxButton;
    JvCaptionPanel2: TJvCaptionPanel;
    tvChangelog: TcxGridDBTableView;
    lvChangelog: TcxGridLevel;
    grdChangelog: TcxGrid;
    datChangelog: TFDQuery;
    dsChangelog: TDataSource;
    tvChangelogID: TcxGridDBColumn;
    tvChangelogContractAddendumID: TcxGridDBColumn;
    tvChangelogPCOStatusID: TcxGridDBColumn;
    tvChangelogLoggedBy: TcxGridDBColumn;
    tvChangelogLoggedDate: TcxGridDBColumn;
    tvChangelogNotes: TcxGridDBColumn;
    qryPCOStatus: TFDQuery;
    dsPCOStatus: TDataSource;
    cxStyleRepository1: TcxStyleRepository;
    styApproved: TcxStyle;
    styRequested: TcxStyle;
    styComplete: TcxStyle;
    acNew: TAction;
    btnNew: TcxButton;
    tvPlansAmendmentsBaseHouseLF: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure alContractAddendumUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveAmendmentExecute(Sender: TObject);
    procedure acCancelAmendmentExecute(Sender: TObject);
    procedure datContractAddendumNewRecord(DataSet: TDataSet);
    procedure tvPlansAmendmentsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datContractAddendumAfterPost(DataSet: TDataSet);
    procedure datContractAddendumBeforePost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure qryPlansContractAddendumAfterOpen(DataSet: TDataSet);
    procedure tvPlansAmendmentsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPlansAmendmentsDblClick(Sender: TObject);
    procedure Rooms1Click(Sender: TObject);
    procedure btnAddPlanClick(Sender: TObject);
    procedure datChangelogNewRecord(DataSet: TDataSet);
    procedure tvChangelogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangelogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvChangelogCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvChangelogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangelogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangelogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvChangelogPCOStatusIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure datChangelogAfterPost(DataSet: TDataSet);
    procedure acNewExecute(Sender: TObject);
  private
    FProjectID: integer;
    FContractAddendumID: integer;
    FUserID: String;
    FPlanID: integer;
    FChangeOrderID: integer;
    function AddendumAlreadyExists(const aProjectID, aAddendum: integer): boolean;
    function GetNextAddendum(const aProjectID: integer): integer;
    function ShowOCIP(const aProjectID: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property PlanID: integer read FPlanID write FPlanID;
    property ContractAddendumID: integer read FContractAddendumID write FContractAddendumID;
    property ChangeOrderID: integer read FChangeOrderID write FChangeOrderID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmContractAddendumDEF: TfrmContractAddendumDEF;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments, ufrmPlanRooms, ufrmBaseHousePCOStatusDEF, ufrmPlanDEF;

procedure TfrmContractAddendumDEF.acCancelAmendmentExecute(Sender: TObject);
begin
  datContractAddendum.Cancel;
  datChangelog.Cancel;
end;

procedure TfrmContractAddendumDEF.acNewExecute(Sender: TObject);
begin
  if datContractAddendum.State in [dsEdit, dsInsert] then datContractAddendum.Post;
  if datChangelog.State in [dsEdit, dsInsert] then datChangelog.Post;
  datContractAddendum.Insert;
end;

procedure TfrmContractAddendumDEF.acSaveAmendmentExecute(Sender: TObject);
begin
  if datContractAddendum.State in [dsEdit, dsInsert] then datContractAddendum.Post;
  if datChangelog.State in [dsEdit, dsInsert] then datChangelog.Post;
end;

procedure TfrmContractAddendumDEF.alContractAddendumUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSaveAmendment.Enabled :=
    (datContractAddendum.Active and (datContractAddendum.State in dsEditModes)) or
     (datChangelog.Active and (datChangelog.State in dsEditModes));

  acCancelAmendment.Enabled := acSaveAmendment.Enabled;
end;

procedure TfrmContractAddendumDEF.btnAddPlanClick(Sender: TObject);
var
  frmPlanDEF : TfrmPlanDEF;
begin
  frmPlanDEF := TfrmPlanDEF.Create(Self);
  try
    frmPlanDEF.ProjectID := FProjectID;
    frmPlanDEF.PlanID := 0;
    frmPlanDEF.UserID := FUserID;
    frmPlanDEF.ShowModal;
  finally
    frmPlanDEF.Release;
    qryPlansContractAddendum.Close;
    qryPlansContractAddendum.ParamByName('ProjectID').AsInteger := FProjectID;
    qryPlansContractAddendum.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
    qryPlansContractAddendum.Open();
  end;
end;

procedure TfrmContractAddendumDEF.datChangelogAfterPost(DataSet: TDataSet);
begin
  datContractAddendum.Edit;
  datContractAddendum.FieldByName('PCOStatusID').AsInteger := DataSet.FieldByName('PCOStatusID').AsInteger;
  datContractAddendum.Post;
end;

procedure TfrmContractAddendumDEF.datChangelogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ContractAddendumID').AsInteger := FContractAddendumID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmContractAddendumDEF.datContractAddendumAfterPost(DataSet: TDataSet);
begin
  FContractAddendumID := DataSet.FieldByName('ID').AsInteger;

  cmdAdd.ParamByName('ProjectID').AsInteger := DataSet.FieldByName('ProjectID').AsInteger;
  cmdAdd.ParamByName('ContractAddendumID').AsInteger := DataSet.FieldByName('ID').AsInteger;
  cmdAdd.ParamByName('UserID').AsString := FUserID;
  cmdAdd.Execute();

  cmdCopyPlanRoom.ParamByName('ProjectID').AsInteger := DataSet.FieldByName('ProjectID').AsInteger;
  cmdCopyPlanRoom.ParamByName('ContractAddendumID').AsInteger := DataSet.FieldByName('ID').AsInteger;
  cmdCopyPlanRoom.Execute();

  datContractAddendum.Close;
  datContractAddendum.ParamByName('ProjectID').AsInteger := FProjectID;
  datContractAddendum.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
  datContractAddendum.Open();

  qryPlansContractAddendum.Close;
  qryPlansContractAddendum.ParamByName('ProjectID').AsInteger := FProjectID;
  qryPlansContractAddendum.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
  qryPlansContractAddendum.Open();
end;

procedure TfrmContractAddendumDEF.datContractAddendumBeforePost(DataSet: TDataSet);
begin
  if DataSet.State in [dsInsert] then
  begin
    if AddendumAlreadyExists(DataSet.FieldByName('ProjectID').AsInteger, DataSet.FieldByName('Addendum').AsInteger) then
    begin
      MessageDlg('This Addendum already exists.', mtError, [mbOK], 0);
      Abort;
    end;
  end;
end;

procedure TfrmContractAddendumDEF.datContractAddendumNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('Addendum').AsInteger := GetNextAddendum(FProjectID);
  DataSet.FieldByName('ChangeOrderID').AsInteger := FChangeOrderID;
end;

procedure TfrmContractAddendumDEF.qryPlansContractAddendumAfterOpen(
  DataSet: TDataSet);
begin
  tvPlansAmendments.DataController.Groups.FullExpand;
end;

procedure TfrmContractAddendumDEF.Rooms1Click(Sender: TObject);
var
  iRecordID: integer;
  sContractAddendumID, sPlanID, sPlanContractAddendumID: String;
  frmPlanRooms: TfrmPlanRooms;
begin
  if tvPlansAmendments.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvPlansAmendments.Controller.SelectedRecords[0].RecordIndex;
  sContractAddendumID := VarToStr(tvPlansAmendments.DataController.GetValue(iRecordID, tvPlansAmendmentsContractAddendumID.Index));
  sPlanID := VarToStr(tvPlansAmendments.DataController.GetValue(iRecordID, tvPlansAmendmentsPlanID.Index));
  sPlanContractAddendumID := VarToStr(tvPlansAmendments.DataController.GetValue(iRecordID, tvPlansAmendmentsID.Index));

  frmPlanRooms := TfrmPlanRooms.Create(self);
  try
    frmPlanRooms.ProjectID := FProjectID;
    frmPlanRooms.PlanID := StrTointDef(sPlanID,0);
    frmPlanRooms.ContractAddendumID := StrTointDef(sContractAddendumID,0);
    frmPlanRooms.PlansContractAddendumID := StrTointDef(sPlanContractAddendumID,0);
    frmPlanRooms.UserID := FUserID;
    frmPlanRooms.ShowModal;
  finally
    frmPlanRooms.Release;
    qryPlansContractAddendum.Close;
    qryPlansContractAddendum.ParamByName('ProjectID').AsInteger := FProjectID;
    qryPlansContractAddendum.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
    qryPlansContractAddendum.Open();
  end;
  Screen.Cursor := crDefault;
end;

function TfrmContractAddendumDEF.ShowOCIP(const aProjectID: integer): boolean;
begin
  Result := False;
  qryShowOCIP.Close;
  qryShowOCIP.ParamByName('ProjectID').AsInteger := aProjectID;
  qryShowOCIP.Open();
  if qryShowOCIP.RecordCount = 1 then
    Result := qryShowOCIP.FieldByName('OCIPRequired').AsBoolean;
  qryShowOCIP.Close;
end;

procedure TfrmContractAddendumDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datContractAddendum.State in dsEditModes) or (datChangelog.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datContractAddendum.State in [dsEdit, dsInsert] then datContractAddendum.Post;
      if datChangelog.State in [dsEdit, dsInsert] then datChangelog.Post;
    end
    else
    begin
      datContractAddendum.Cancel;
      datChangelog.Cancel;
    end;
  end;
end;

procedure TfrmContractAddendumDEF.FormShow(Sender: TObject);
begin
  qryPCOStatus.Close;
  qryPCOStatus.Open();

  tvPlansAmendments.DataController.Filter.BeginUpdate;
  try
    tvPlansAmendments.DataController.Filter.Root.Clear;
    tvPlansAmendments.DataController.Filter.Root.AddItem
          (tvPlansAmendmentsCancelledDate, foEqual, NULL,'Blank');
  finally
    tvPlansAmendments.DataController.Filter.Active := True;
    tvPlansAmendments.DataController.Filter.EndUpdate;
  end;

  qryPlans.Close;
  qryPlans.Open();

  datContractAddendum.Close;
  datContractAddendum.ParamByName('ProjectID').AsInteger := FProjectID;
  datContractAddendum.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
  datContractAddendum.Open();
  if datContractAddendum.RecordCount = 0 then datContractAddendum.Insert;

  qryPlansContractAddendum.Close;
  qryPlansContractAddendum.ParamByName('ProjectID').AsInteger := FProjectID;
  qryPlansContractAddendum.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
  qryPlansContractAddendum.Open();

  qryChangeOrder.Close;
  qryChangeOrder.ParamByName('ProjectID').AsInteger := FProjectID;
  qryChangeOrder.Open();

  tvPlansAmendmentsOCIPAmount.Visible := ShowOCIP(FProjectID);
  ToolBar1.SetFocus;

  datChangelog.Close;
  datChangelog.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
  datChangelog.Open();
end;

function TfrmContractAddendumDEF.GetNextAddendum(const aProjectID: integer): integer;
begin
  Result := -1;
  qryNextAddendum.Close;
  qryNextAddendum.ParamByName('ProjectID').AsInteger := aProjectID;
  qryNextAddendum.Open();
  if qryNextAddendum.RecordCount = 1 then
  begin
    Result := qryNextAddendum.FieldByName('MaxAddendum').AsInteger +1;
  end;
  qryNextAddendum.Close;
end;

procedure TfrmContractAddendumDEF.tvChangelogCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmContractAddendumDEF.tvChangelogColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmContractAddendumDEF.tvChangelogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmContractAddendumDEF.tvChangelogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;

  if ((tvChangeLog.Controller.FocusedRowIndex = -1) and
      ((AItem = tvChangeLogPCOStatusID) or
       (AItem = tvChangeLogNotes))) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmContractAddendumDEF.tvChangelogEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmContractAddendumDEF.tvChangelogKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if tvChangeLog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmContractAddendumDEF.tvChangelogPCOStatusIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  var cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if ContainsText(cellValue, '6') then aStyle := styRequested
  else
  if ContainsText(cellValue, '1') then aStyle := styApproved
  else
  if ContainsText(cellValue, '5') then aStyle := styComplete
end;

procedure TfrmContractAddendumDEF.tvPlansAmendmentsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmContractAddendumDEF.tvPlansAmendmentsDblClick(Sender: TObject);
var
  iRecordID: integer;
  sContractAddendumID, sPlanID, sPlanContractAddendumID: String;
  frmBaseHousePCOStatusDEF: TfrmBaseHousePCOStatusDEF;
begin
  if tvPlansAmendments.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvPlansAmendments.Controller.SelectedRecords[0].RecordIndex;
  sContractAddendumID := VarToStr(tvPlansAmendments.DataController.GetValue(iRecordID, tvPlansAmendmentsContractAddendumID.Index));
  sPlanID := VarToStr(tvPlansAmendments.DataController.GetValue(iRecordID, tvPlansAmendmentsPlanID.Index));
  sPlanContractAddendumID := VarToStr(tvPlansAmendments.DataController.GetValue(iRecordID, tvPlansAmendmentsID.Index));

  frmBaseHousePCOStatusDEF := TfrmBaseHousePCOStatusDEF.Create(self);
  try
    frmBaseHousePCOStatusDEF.ProjectID := FProjectID;
    frmBaseHousePCOStatusDEF.PlanID := StrTointDef(sPlanID,0);
    frmBaseHousePCOStatusDEF.ContractAddendumID := StrTointDef(sContractAddendumID,0);
    frmBaseHousePCOStatusDEF.PlansContractAddendumID := StrTointDef(sPlanContractAddendumID,0);
    frmBaseHousePCOStatusDEF.UserID := FUserID;
    frmBaseHousePCOStatusDEF.ShowModal;
  finally
    frmBaseHousePCOStatusDEF.Release;
    qryPlansContractAddendum.Close;
    qryPlansContractAddendum.ParamByName('ProjectID').AsInteger := FProjectID;
    qryPlansContractAddendum.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
    qryPlansContractAddendum.Open();
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmContractAddendumDEF.tvPlansAmendmentsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

function TfrmContractAddendumDEF.AddendumAlreadyExists(const aProjectID,
  aAddendum: integer): boolean;
begin
  Result := False;
  qryAddendumExists.Close;
  qryAddendumExists.ParamByName('ProjectID').AsInteger := aProjectID;
  qryAddendumExists.ParamByName('Addendum').AsInteger := aAddendum;
  qryAddendumExists.Open();
  if qryAddendumExists.RecordCount = 1 then
  begin
    Result := qryAddendumExists.FieldByName('AddendumCount').AsInteger > 0;
  end;
  qryAddendumExists.Close;
end;

end.
