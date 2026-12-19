unit ufrmWorkorderScorecard;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxGraphics, Menus, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData,
  cxTextEdit, cxCalendar, cxMemo, cxDBLookupComboBox, cxDropDownEdit,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, StdCtrls, cxButtons,
  cxDBEdit, cxContainer, cxMaskEdit, ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, ComCtrls, ToolWin, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, dxSkinscxPCPainter,
  cxCurrencyEdit, cxHyperLinkEdit, cxLabel, cxLookAndFeels, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Data.Win.ADODB, System.ImageList, Vcl.ImgList,
  System.Actions, Vcl.ActnList, dxUIAClasses;

type
  TfrmWorkorderScorecard = class(TForm)
    pnlJobInfo: TJvCaptionPanel;
    lblSiteReady: TLabel;
    lblMfgStart: TLabel;
    lblCommittedDelivery: TLabel;
    lblPlannedInstall: TLabel;
    lblDriver: TLabel;
    lblShipped: TLabel;
    lblCommittedInstallComp: TLabel;
    lblRegion: TLabel;
    lblInstallCrew: TLabel;
    lblLFSizeFinal: TLabel;
    lblJobLocation: TLabel;
    lblJobName: TLabel;
    lblSalesRep: TLabel;
    lblPart: TLabel;
    lblJobNum: TLabel;
    lblContractor: TLabel;
    edPlannedInstallDate: TcxDBDateEdit;
    edDriver: TcxDBTextEdit;
    edShipped: TcxDBDateEdit;
    edSiteReady: TcxDBDateEdit;
    edCommittedDelivery: TcxDBDateEdit;
    edCommCabInst: TcxDBDateEdit;
    edInstallCrew: TcxDBComboBox;
    edRegion: TcxDBTextEdit;
    edMfgStart: TcxDBDateEdit;
    edJobName: TcxDBTextEdit;
    edJobLocation: TcxDBTextEdit;
    edLFSizeFinal: TcxDBTextEdit;
    edContractor: TcxDBTextEdit;
    edJobnum: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    edSalesRep: TcxDBTextEdit;
    pnlWorkOrders: TJvCaptionPanel;
    grdWO: TcxGrid;
    tvWO: TcxGridDBTableView;
    tvWOWoNum: TcxGridDBColumn;
    tvWOType: TcxGridDBColumn;
    tvWOWO_Commit_Delivery: TcxGridDBColumn;
    tvWOWO_Commit_Install: TcxGridDBColumn;
    tvWOMissing_Items: TcxGridDBColumn;
    tvWOMissing_Comments: TcxGridDBColumn;
    tvWOReceived: TcxGridDBColumn;
    tvWOEngineered: TcxGridDBColumn;
    tvWOManufactured: TcxGridDBColumn;
    tvWOFinished: TcxGridDBColumn;
    tvWOCompleted: TcxGridDBColumn;
    tvWOCrew_Delivery: TcxGridDBColumn;
    tvWOCrew_Install: TcxGridDBColumn;
    tvWOCrew_Tech: TcxGridDBColumn;
    tvWOWO_Delivery_Complete: TcxGridDBColumn;
    tvWOWO_Install_Complete: TcxGridDBColumn;
    tvWOWO_LoggedInBy: TcxGridDBColumn;
    tvWOWO_LoggedInDate: TcxGridDBColumn;
    lvWO: TcxGridLevel;
    cxLabel17: TcxLabel;
    memComments: TcxDBMemo;
    tvWOTarget_Shop_Complete: TcxGridDBColumn;
    cmdInsertWorkOrder: TADOCommand;
    datJobInfo: TADODataSet;
    qryWorkOrders: TADODataSet;
    dsJobInfo: TDataSource;
    dsWorkOrders: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    imgList: TImageList;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    btnAddWO: TToolButton;
    ToolButton3: TToolButton;
    btnGoldenKey: TToolButton;
    qryAllowWoSc: TADODataSet;
    edShopComplete: TcxDBDateEdit;
    edShopCompleteBy: TcxDBTextEdit;
    edShopCompleteDate: TcxDBDateEdit;
    Date: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    acNewWO: TAction;
    tvWOID: TcxGridDBColumn;
    updAllTasksToComplete: TADOCommand;
    procedure FormShow(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure tvWODblClick(Sender: TObject);
    procedure btnGoldenKeyClick(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acCancelExecute(Sender: TObject);
    procedure datJobInfoBeforePost(DataSet: TDataSet);
    procedure acNewWOExecute(Sender: TObject);
    procedure edShopCompletePropertiesCloseUp(Sender: TObject);
  private
    FTab: String;
    FJobID: integer;
    FUserID: String;
    { Private declarations }
    function GetNextWONumber(): integer;
    procedure GetJobInfo(const aJobID: integer);
    procedure GetWorkOrders(const aJobID: integer);
    function IsAdmin(const aUserID: String): boolean;
    procedure SetJobID(const Value: integer);
    procedure SetTab(const Value: String);
    procedure SetUserID(const Value: String);
  public
    { Public declarations }
    FIsAdmin: boolean;
    property JobID: integer read FJobID write SetJobID;
    property Tab: String read FTab write SetTab;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmWorkorderScorecard: TfrmWorkorderScorecard;

implementation

uses udmMfgQuantities, uGasBinder, ufrmWorkorderScorecardForm,
  ufrmMfgWorkOrderForm, ufrmUncompletedTasks;

{$R *.dfm}

procedure TfrmWorkorderScorecard.acCancelExecute(Sender: TObject);
begin
  datJobInfo.Cancel;
end;

procedure TfrmWorkorderScorecard.acNewWOExecute(Sender: TObject);
var
  sClass, sType, sWONum: String;
  frmMfgWorkOrderForm : TfrmMfgWorkOrderForm;
begin
  Screen.Cursor := crSQLWait;

  dmMfgQuantities.qrySearch.Close;
  dmMfgQuantities.qrySearch.sql.Clear;
  dmMfgQuantities.qrySearch.sql.Add(
    'SELECT TOP(1)CalendarDays '+
    'FROM Calendar '+
    'WHERE WorkorderDays like ''Workday'' '+
    ' AND CalendarDays < '''+edCommittedDelivery.Text+''' '+
    'ORDER BY CalendarDays DESC ');
  dmMfgQuantities.qrySearch.Open;

  sWONum := IntToStr(GetNextWONumber());
  cmdInsertWorkOrder.Parameters.ParamByName('WONum').Value := sWONum;
  cmdInsertWorkOrder.Parameters.ParamByName('JobNum').Value := edJobNum.Text;
  cmdInsertWorkOrder.Parameters.ParamByName('Part').Value := edPart.Text;
  cmdInsertWorkOrder.Parameters.ParamByName('JobID').Value := FJobID;
  cmdInsertWorkOrder.Parameters.ParamByName('UserID').Value := gasBinder.UserID;
  cmdInsertWorkOrder.Parameters.ParamByName('Class').Value := 'Shop';
  if not(dmMfgQuantities.qrySearch.FieldByName('CalendarDays').IsNull) then
    cmdInsertWorkOrder.Parameters.ParamByName('Target').Value := dmMfgQuantities.qrySearch.FieldByName('CalendarDays').AsDateTime;
  cmdInsertWorkOrder.Execute;

  frmMfgWorkOrderForm := TfrmMfgWorkOrderForm.Create(Self);
  try
    frmMfgWorkOrderForm.JobID := FJobID;
    frmMfgWorkOrderForm.WoNum := sWONum;
    frmMfgWorkOrderForm.ShowModal;
  finally
    frmMfgWorkOrderForm.Release;
  end;

  GetJobInfo(FJobID);
  GetWorkOrders(FJobID);
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkorderScorecard.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datJobInfo.Active and (datJobInfo.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
  acNewWO.Enabled := not(acSave.Enabled);
end;

function TfrmWorkorderScorecard.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmWorkorderScorecard.btnGoldenKeyClick(Sender: TObject);
begin
  edShopComplete.Enabled := True;
  frmWorkorderScorecard.Caption := 'Workorder Scorecard - Admin Mode';
end;

procedure TfrmWorkorderScorecard.btnPostClick(Sender: TObject);
begin
  if datJobInfo.State in [dsInsert, dsEdit] then datJobInfo.Post;
end;

procedure TfrmWorkorderScorecard.datJobInfoBeforePost(DataSet: TDataSet);
var
  frmUncompletedTasks: TfrmUncompletedTasks;
begin

  if not VarIsNull(DataSet.FieldByName('Closed_by_Mfg').Value) then
  begin
//    if Trunc(DataSet.FieldByName('Closed_by_Mfg').AsDateTime) <
//       (Trunc(DataSet.FieldByName('Committed_Delivery_Date').AsDateTime) - 2) then
//    begin
//      MessageDlg('Mfg Closed Date cannot be entered until 2 days before the Committed Delivery Date.', mtWarning, [mbOK], 0);
//    end
//    else
    begin
      if not(DataSet.FieldByName('Closed_by_Mfg').IsNull) then
      begin
        DataSet.FieldByName('ClosedByMfg_LogBy').AsString := gasBinder.UserID;
        DataSet.FieldByName('ClosedByMfg_LogDate').AsDateTime := Now;

        frmUncompletedTasks :=  TfrmUncompletedTasks.Create(Self);
        try
          frmUncompletedTasks.JobID := FJobID;
          frmUncompletedTasks.UserID := FUserID;
          frmUncompletedTasks.ShowModal;
        finally
          frmUncompletedTasks.Release;
        end;
//        updAllTasksToComplete.Parameters.ParamByName('JobID').Value := FJobID;
//        updAllTasksToComplete.Parameters.ParamByName('UserID').Value := FUserID;
//        updAllTasksToComplete.Execute;
      end;
    end;
  end;
end;

procedure TfrmWorkorderScorecard.edShopCompletePropertiesCloseUp(
  Sender: TObject);
begin
  if datJobInfo.State in [dsEdit, dsInsert] then
  begin
    if Length(edShopComplete.Text) = 0 then
    begin
      datJobInfo.FieldByName('ClosedByMfg_LogBy').Clear;
      datJobInfo.FieldByName('ClosedByMfg_LogDate').Clear;
    end
    else
    begin
      datJobInfo.FieldByName('ClosedByMfg_LogBy').AsString := FUserID;
      datJobInfo.FieldByName('ClosedByMfg_LogDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmWorkorderScorecard.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datJobInfo.State in [dsInsert,dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datJobinfo.Post;
    end;
  end;
end;

procedure TfrmWorkorderScorecard.FormShow(Sender: TObject);
var bAllow : Boolean;
begin
  Toolbar1.SetFocus;

  GetJobInfo(FJobID);
  GetWorkOrders(FJobID);
  FIsAdmin := IsAdmin(FUserID);

  if edShopComplete.Text <> '' then
    edShopComplete.Enabled := False
  else
    edShopComplete.Enabled := True;

  btnGoldenKey.Enabled := FIsAdmin;

  //edShopComplete.Enabled := FTab = 'WO';
end;

procedure TfrmWorkorderScorecard.GetJobInfo(const aJobID: integer);
begin
  Screen.Cursor := crSQLWait;
  try
    datJobInfo.Close;
    datJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
    datJobInfo.Open;
  finally
    Screen.Cursor := crDefault;
  end;
end;

function TfrmWorkorderScorecard.GetNextWONumber: integer;
var
  sp: TADOStoredProc;
  Msgs: TStringList;
begin
  Result := -1;         // Assume Error

  sp := TADOStoredProc.Create(nil);
  with sp do
  begin
    try
      Connection := dmMfgQuantities.dbMPCS;
      ProcedureName := 'spGetNextWONumber';
      with Parameters.AddParameter do
      begin
        Name := '@RETURN_VALUE';
        Direction := pdReturnValue;
        DataType := ftInteger;
        Value := 0;
      end;

      try
        ExecProc;
        // The procedure returns a -1 if an error occurs.
        Result := Parameters.ParamByName('@RETURN_VALUE').Value;
      except
        on E: Exception do
        begin
          raise Exception.Create('Cannot generate new WO# '+
            ' Error: ' + E.Message);
          Result := -1;
        end;
      end;
    finally
      sp.Free;
    end;
  end;
end;

procedure TfrmWorkorderScorecard.GetWorkOrders(const aJobID: integer);
begin
  Screen.Cursor := crSQLWait;
  try
    qryWorkOrders.Close;
    qryWorkOrders.Parameters.ParamByName('JobID').Value := aJobID;
    qryWorkOrders.Open;
  finally
    Screen.Cursor := crDefault;
  end;
end;

function TfrmWorkorderScorecard.IsAdmin(const aUserID: String): boolean;
begin
  Screen.Cursor := crSQLWait;
  Result := False;
  qryAllowWoSc.Close;
  qryAllowWoSc.Parameters.ParamByName('UserID').Value := aUserID;
  qryAllowWoSc.Open;
  if qryAllowWoSc.RecordCount = 1 then
  begin
    Result := qryAllowWoSc.FieldByName('AllowWoSc').AsBoolean;
  end;
  qryAllowWoSc.Close;
  Screen.Cursor := crDefault;
end;

procedure TfrmWorkorderScorecard.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmWorkorderScorecard.SetTab(const Value: String);
begin
  FTab := Value;
end;

procedure TfrmWorkorderScorecard.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmWorkorderScorecard.tvWODblClick(Sender: TObject);
var
  WONum : String;
  i : Integer;
begin
  WoNum := (TcxGridDBTableView(lvWO.GridView).DataController.dataset.FieldValues['WONum']);
  if Length(WONum) = 4 then
  begin
    try
      frmWorkorderScorecardForm := TfrmWorkorderScorecardForm.Create(Self);
      frmWorkorderScorecardForm.sJobID  := IntToStr(FJobID);
      frmWorkorderScorecardForm.sJobNum := edJobNum.Text;
      frmWorkorderScorecardForm.sPart   := edPart.Text;
      frmWorkorderScorecardForm.sType   := TcxGridDBTableView(lvWO.GridView).DataController.dataset.FieldValues['Type'];
      frmWorkorderScorecardForm.sWoNum  := WONum;
      frmWorkorderScorecardForm.ShowModal;
    finally
      frmWorkorderScorecardForm.Release;
    end;
  end
  else
  begin
    frmMfgWorkOrderForm := TfrmMfgWorkOrderForm.Create(Self);
    try
      frmMfgWorkOrderForm.JobID := FJobID;
      frmMfgWorkOrderForm.WoNum := WONum;
      frmMfgWorkOrderForm.ShowModal;
    finally
      frmMfgWorkOrderForm.Release;
    end;
  end;
  GetJobInfo(FJobID);
  GetWorkOrders(FJobID);
end;

end.
