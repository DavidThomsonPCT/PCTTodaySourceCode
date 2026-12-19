unit ufrmtagTimeTracking;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit, cxCalendar,
  cxButtonEdit, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Actions, Vcl.ActnList,
  cxTextEdit, System.DateUtils, PCTRefreshButton, Vcl.StdCtrls, System.UITypes,
  cxDBLookupComboBox, Vcl.AppEvnts, dxUIAClasses, dxBarBuiltInMenu, cxPC,
  cxEditRepositoryItems, Vcl.Menus, cxButtons, DBPlanner, Planner,
  AdvSmoothCalendar, cxContainer, dxCore, cxDateUtils, cxLabel, cxMaskEdit,
  cxDropDownEdit, dxDateTimeWheelPicker, cxTimeEdit, PCTResetGrid, cxTL;

type
  TfrmtagTimeTracking = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    datTime: TFDQuery;
    dsTime: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnltagTracker: TJvCaptionPanel;
    btnGridRefresh: TPCTRefreshButton;
    qrytagMain: TFDQuery;
    dstagMain: TDataSource;
    datOpenList: TFDQuery;
    dsOpenList: TDataSource;
    datOpenListID: TFDAutoIncField;
    datOpenListAppID: TIntegerField;
    datOpenListAppName: TStringField;
    datOpenListStatus: TStringField;
    datOpenListPriority: TStringField;
    datOpenListStopTime: TDateTimeField;
    datOpenListStartTime: TDateTimeField;
    updOpenTime: TFDCommand;
    grdOpen: TcxGrid;
    tvOpen: TcxGridDBTableView;
    tvOpenID: TcxGridDBColumn;
    tvOpenAppID: TcxGridDBColumn;
    tvOpenAppName: TcxGridDBColumn;
    tvOpenStatus: TcxGridDBColumn;
    tvOpenPriority: TcxGridDBColumn;
    tvOpenStart: TcxGridDBColumn;
    tvOpenStop: TcxGridDBColumn;
    tvOpenStartTime: TcxGridDBColumn;
    tvOpenStopTime: TcxGridDBColumn;
    lvOpen: TcxGridLevel;
    pnlRight: TPanel;
    Splitter1: TSplitter;
    btnShow: TcxButton;
    cxPageControl1: TcxPageControl;
    tsDetails: TcxTabSheet;
    grdTime: TcxGrid;
    tvTime: TcxGridDBTableView;
    tvTimeID: TcxGridDBColumn;
    tvTimetagMainID: TcxGridDBColumn;
    tvTimeTaskDate: TcxGridDBColumn;
    tvTimeUserID: TcxGridDBColumn;
    tvTimeStart: TcxGridDBColumn;
    tvTimeEnd: TcxGridDBColumn;
    tvTimeMinutesWorked: TcxGridDBColumn;
    tvTimeHoursWorked: TcxGridDBColumn;
    lvTime: TcxGridLevel;
    btnShowPlanner: TButton;
    Panel1: TPanel;
    cxLabel1: TcxLabel;
    dtStartDate: TcxDateEdit;
    dtEndDate: TcxDateEdit;
    btnGetTime: TcxButton;
    ToolButton2: TToolButton;
    btnGridReset: TPCTResetGrid;
    cxStyleRepository1: TcxStyleRepository;
    GridTableViewStyleSheetDevExpress: TcxGridTableViewStyleSheet;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    cxStyle6: TcxStyle;
    cxStyle7: TcxStyle;
    cxStyle8: TcxStyle;
    cxStyle9: TcxStyle;
    cxStyle10: TcxStyle;
    cxStyle11: TcxStyle;
    cxStyle12: TcxStyle;
    cxStyle13: TcxStyle;
    cxStyle14: TcxStyle;
    tvOpenIT: TcxGridDBColumn;
    datOpenListIT: TStringField;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure tvTimeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvTimetagMainIDPropertiesChange(Sender: TObject);
    procedure tvOpenStartPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure tvOpenStopPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure btnGridRefreshClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnShowClick(Sender: TObject);
    procedure btnShowPlannerClick(Sender: TObject);
    procedure btnGetTimeClick(Sender: TObject);
    procedure tvOpenEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datTimeNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    bShow: boolean;
    FtagMainID : integer;
    FUserID: String;
    procedure GetTaskTime(const aUserID: String; const aStartDate,
      aEndDate: TDateTime);
  public
    { Public declarations }
  end;

var
  frmtagTimeTracking: TfrmtagTimeTracking;

implementation

{$R *.dfm}

uses udmtagTimeTracking, ufrmTimeTracker;

procedure TfrmtagTimeTracking.acCancelExecute(Sender: TObject);
begin
  datTime.Cancel;
end;

procedure TfrmtagTimeTracking.acSaveExecute(Sender: TObject);
begin
  if datTime.State in dsEditModes then datTime.Post;
end;

procedure TfrmtagTimeTracking.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datTime.Active and (datTime.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmtagTimeTracking.btnGetTimeClick(Sender: TObject);
begin
  GetTaskTime(FUserID, dtStartDate.Date, dtEndDate.Date);
end;

procedure TfrmtagTimeTracking.btnGridRefreshClick(Sender: TObject);
begin
  qrytagMain.Refresh;
  datOpenList.Close;
  datOpenList.Open();
  GetTaskTime(FUserID, StartOfTheWeek(Now), EndOfTheWeek(Now));
end;

procedure TfrmtagTimeTracking.btnShowClick(Sender: TObject);
begin
  if bShow then
  begin
    pnlRight.Visible := True;
    Splitter1.Visible := True;
    btnShow.Caption := '<';
    bShow := False;
    self.Width := self.Width + (grdTime.Width + Splitter1.Width);
  end
  else
  begin
    pnlRight.Visible := False;
    Splitter1.Visible := False;
    btnShow.Caption := '>';
    bShow := True;
    self.Width := self.Width - (grdTime.Width + Splitter1.Width);
  end;
  Self.Left := (Self.Monitor.Width - Self.Width) div 2;
  Self.Top := (Self.Monitor.Height - Self.Height) div 2;
end;

procedure TfrmtagTimeTracking.btnShowPlannerClick(Sender: TObject);
var
  frmTimeTracker: TfrmTimeTracker;
begin
  frmTimeTracker := TfrmTimeTracker.Create(Self);
  try
    frmTimeTracker.UserID := FUserID;
    frmTimeTracker.ShowModal;
  finally
    frmTimeTracker.Release;
    qrytagMain.Close;
    qrytagMain.Open();

    datOpenList.Close;
    datOpenList.Open();

    GetTaskTime(FUserID, dtStartDate.Date, dtEndDate.Date);  end;
end;

procedure TfrmtagTimeTracking.datTimeNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('UserID').AsString := FUserID;
end;

procedure TfrmtagTimeTracking.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datTime.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datTime.Post;
    end
    else
    begin
      datTime.Cancel;
    end;
  end;
end;

procedure TfrmtagTimeTracking.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
  FUserID := 'DavidT';
end;

procedure TfrmtagTimeTracking.FormShow(Sender: TObject);
var
  AItemList: TcxFilterCriteriaItemList;
begin
  bShow := False;
  btnShow.Click;
  dtStartDate.Date := StartOfTheWeek(Now);
  dtEndDate.Date := EndOfTheWeek(Now);

  qrytagMain.Close;
  qrytagMain.Open();

  datOpenList.Close;
  datOpenList.Open();

  GetTaskTime(FUserID, dtStartDate.Date, dtEndDate.Date);

  tvOpen.DataController.Filter.BeginUpdate;
  try
    tvOpen.DataController.Filter.Root.Clear;
    AItemList := tvOpen.DataController.Filter.Root.AddItemList(fboOr);
    AItemList.AddItem(tvOpenStatus, foEqual, '2 - Write-Up','2 - Write-Up');
    AItemList.AddItem(tvOpenStatus, foEqual, '3 - Programming','3 - Programming');
    AItemList.AddItem(tvOpenStatus, foEqual, '5 - Releasing','5 - Releasing');
    AItemList.AddItem(tvOpenStatus, foEqual, 'Recurring','Recurring');
    AItemList := tvOpen.DataController.Filter.Root.AddItemList(fboAnd);
    AItemList.AddItem(tvOpenIT, foEqual, 'DavidT','DavidT');
  finally
    tvOpen.DataController.Filter.Active := True;
    tvOpen.DataController.Filter.EndUpdate;
  end;


  tvTime.DataController.Filter.BeginUpdate;
  try
    tvTime.DataController.Filter.Root.Clear;
    tvTime.DataController.Filter.Root.AddItem(tvTimeTaskDate, foEqual, Today, 'Today');
  finally
    tvTime.DataController.Filter.Active := True;
    tvTime.DataController.Filter.EndUpdate;
  end;

//  SaveGridtoRegistry(tvOpen);
end;

procedure TfrmtagTimeTracking.GetTaskTime(const aUserID: String;
  const aStartDate, aEndDate: TDateTime);
begin
  datTime.Close;
  datTime.ParamByName('UserID').AsString := aUserID;
  datTime.ParamByName('StartDate').AsDateTime := aStartDate;
  datTime.ParamByName('EndDate').AsDateTime :=  aEndDate;
  datTime.Open();
end;

procedure TfrmtagTimeTracking.tvOpenEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvOpenStart) or
      (AItem = tvOpenStop) or
        (AItem = tvOpenStartTime) or
          (AItem = tvOpenStopTime) then
    AAllow := True;
end;

procedure TfrmtagTimeTracking.tvOpenStartPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  datOpenList.Edit;
  if datOpenList.FieldByName('StartTime').IsNull then datOpenList.FieldByName('StartTime').AsDateTime := Now;
  datOpenList.Post;
end;

procedure TfrmtagTimeTracking.tvOpenStopPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  iRecordID : integer;
  sMainID, sAppID: String;
begin
  datOpenList.Edit;
  if datOpenList.FieldByName('StopTime').IsNull then datOpenList.FieldByName('StopTime').AsDateTime := Now;
  datOpenList.Post;

  iRecordID := tvOpen.Controller.SelectedRecords[0].RecordIndex;
  sMainID := VarToStr(tvOpen.DataController.GetValue(iRecordID, tvOpenID.Index));
  sAppID := VarToStr(tvOpen.DataController.GetValue(iRecordID, tvOpenAppID.Index));

  updOpenTime.ParamByName('MainID').AsInteger := StrToIntDef(sMainID,0);
  updOpenTime.ParamByName('StartTime').AsDateTime := datOpenList.FieldByName('StartTime').AsDateTime;
  updOpenTime.ParamByName('EndTime').AsDateTime := datOpenList.FieldByName('StopTime').AsDateTime;
  updOpenTime.ParamByName('UserID').AsString := 'DavidT';
  updOpenTime.Execute();

  datOpenList.Close;
  datOpenList.Open();

  datTime.Close;
  datTime.Open();
end;

procedure TfrmtagTimeTracking.tvTimeEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvTimeTaskDate) or (AItem = tvTimeMinutesWorked) or
      (AItem = tvTimeStart) or (AItem = tvTimeEnd) or
       (AItem= tvTimetagMainID) then AAllow := True;
end;

procedure TfrmtagTimeTracking.tvTimetagMainIDPropertiesChange(Sender: TObject);
begin
  FtagMainID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
end;

end.
