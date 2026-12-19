unit ufrmMixedConstruction;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxCurrencyEdit, cxDBEdit,
  cxTextEdit, cxLabel, Vcl.StdCtrls, udmMixedConstruction, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges, ufrmTaskList,
  dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, cxMemo,
  cxCheckBox, dxBarBuiltInMenu, cxPC, cxVariants, Vcl.Menus, cxButtons,
  System.Actions, Vcl.ActnList, ufrmTasks, cxDBLookupComboBox, System.UITypes,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ComCtrls, Vcl.ToolWin;

type
  TfrmMixedConstruction = class(TForm)
    pnlJobInfo: TJvCaptionPanel;
    lblFinalDate: TLabel;
    lblFinalAmount: TLabel;
    lblFinalLF: TLabel;
    Label36: TLabel;
    lblJobnum: TcxLabel;
    lblSalesRep: TcxLabel;
    lblContractor: TcxLabel;
    lblJobName: TcxLabel;
    edtFinalizedAmount: TcxDBCurrencyEdit;
    edtFinalizedLF: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    edtConstructionType: TcxDBTextEdit;
    lblClosedbyMfg: TcxLabel;
    cxLabel2: TcxLabel;
    edtFinalizedDate: TcxDBTextEdit;
    edtMfgStartDate: TcxDBTextEdit;
    edtClosedByMfg: TcxDBTextEdit;
    dsJobData: TDataSource;
    datJobData: TFDQuery;
    JvCaptionPanel1: TJvCaptionPanel;
    datMain: TFDQuery;
    dsMain: TDataSource;
    datFinishes: TFDQuery;
    dsFinishes: TDataSource;
    datWood: TFDQuery;
    dsWood: TDataSource;
    datPanels: TFDQuery;
    dsPanels: TDataSource;
    datHardware: TFDQuery;
    dsHardware: TDataSource;
    datMiscTasks: TFDQuery;
    dsMiscTasks: TDataSource;
    datMainTotals: TFDQuery;
    dsMainTotals: TDataSource;
    updMfgPartsQty: TFDCommand;
    MainMenu1: TMainMenu;
    Module1: TMenuItem;
    asks1: TMenuItem;
    updManufTaskQuantities: TFDCommand;
    qryFinish: TFDQuery;
    dsFinish: TDataSource;
    Finishes1: TMenuItem;
    qryFinishesTotals: TFDQuery;
    dsFinishesTotals: TDataSource;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtSalesRep: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    updPaintCans: TFDCommand;
    ActionManager1: TActionManager;
    acSave: TAction;
    acCancel: TAction;
    pnlMain: TPanel;
    pnlRight: TPanel;
    pcTotals: TcxPageControl;
    tsMain: TcxTabSheet;
    grdMainTotals: TcxGrid;
    tvMainTotals: TcxGridDBTableView;
    tvMainTotalsPart: TcxGridDBColumn;
    tvMainTotalsTotalPartQty: TcxGridDBColumn;
    lvMainTotals: TcxGridLevel;
    tsFinishes: TcxTabSheet;
    grdFinishesTotals: TcxGrid;
    tvFinishesTotals: TcxGridDBTableView;
    tvFinishesTotalsPart: TcxGridDBColumn;
    tvFinishesTotalsPartID: TcxGridDBColumn;
    tvFinishesTotalsFinishesID: TcxGridDBColumn;
    tvFinishesTotalsTotalPartQty: TcxGridDBColumn;
    lvFinishesTotals: TcxGridLevel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    grdParts: TcxGrid;
    tvMain: TcxGridDBTableView;
    tvMainConstructionTypeID: TcxGridDBColumn;
    tvMainConstructionType: TcxGridDBColumn;
    tvMainPartTypeID: TcxGridDBColumn;
    tvMainPartType: TcxGridDBColumn;
    tvMainPartID: TcxGridDBColumn;
    tvMainPart: TcxGridDBColumn;
    tvMainTotalPartQty: TcxGridDBColumn;
    tvMainComments: TcxGridDBColumn;
    tvMainDisplaySequence: TcxGridDBColumn;
    tvFinishes: TcxGridDBTableView;
    tvFinishesConstructionTypeID: TcxGridDBColumn;
    tvFinishesConstructionType: TcxGridDBColumn;
    tvFinishesPartTypeID: TcxGridDBColumn;
    tvFinishesPartType: TcxGridDBColumn;
    tvFinishesPartID: TcxGridDBColumn;
    tvFinishesPart: TcxGridDBColumn;
    tvFinishesFinishType: TcxGridDBColumn;
    tvFinishesFinishesID: TcxGridDBColumn;
    tvFinishesCalculated: TcxGridDBColumn;
    tvFinishesDisplaySequence: TcxGridDBColumn;
    tvFinishesTotalPartQty: TcxGridDBColumn;
    tvFinishesComments: TcxGridDBColumn;
    tvWood: TcxGridDBTableView;
    tvWoodConstructionTypeID: TcxGridDBColumn;
    tvWoodConstructionType: TcxGridDBColumn;
    tvWoodPartTypeID: TcxGridDBColumn;
    tvWoodPartType: TcxGridDBColumn;
    tvWoodPartID: TcxGridDBColumn;
    tvWoodPart: TcxGridDBColumn;
    tvWoodTotalPartQty: TcxGridDBColumn;
    tvWoodComments: TcxGridDBColumn;
    tvWoodCalculated: TcxGridDBColumn;
    tvWoodDisplaySequence: TcxGridDBColumn;
    tvPanels: TcxGridDBTableView;
    tvPanelsConstructionTypeID: TcxGridDBColumn;
    tvPanelsConstructionType: TcxGridDBColumn;
    tvPanelsPartTypeID: TcxGridDBColumn;
    tvPanelsPartType: TcxGridDBColumn;
    tvPanelsPartID: TcxGridDBColumn;
    tvPanelsPart: TcxGridDBColumn;
    tvPanelsTotalPartQty: TcxGridDBColumn;
    tvPanelsComments: TcxGridDBColumn;
    tvPanelsCalculated: TcxGridDBColumn;
    tvPanelsDisplaySequence: TcxGridDBColumn;
    tvHardware: TcxGridDBTableView;
    tvHardwareConstructionTypeID: TcxGridDBColumn;
    tvHardwareConstructionType: TcxGridDBColumn;
    tvHardwarePartTypeID: TcxGridDBColumn;
    tvHardwarePartType: TcxGridDBColumn;
    tvHardwarePartID: TcxGridDBColumn;
    tvHardwarePart: TcxGridDBColumn;
    tvHardwareTotalPartQty: TcxGridDBColumn;
    tvHardwareComments: TcxGridDBColumn;
    tvHardwareCalculated: TcxGridDBColumn;
    tvHardwareDisplaySequence: TcxGridDBColumn;
    tvMiscTasks: TcxGridDBTableView;
    tvMiscTasksConstructionTypeID: TcxGridDBColumn;
    tvMiscTasksConstructionType: TcxGridDBColumn;
    tvMiscTasksPartTypeID: TcxGridDBColumn;
    tvMiscTasksPartType: TcxGridDBColumn;
    tvMiscTasksPartID: TcxGridDBColumn;
    tvMiscTasksPart: TcxGridDBColumn;
    tvMiscTasksTotalPartQty: TcxGridDBColumn;
    tvMiscTasksComments: TcxGridDBColumn;
    tvMiscTasksCalculated: TcxGridDBColumn;
    tvMiscTasksDisplaySequence: TcxGridDBColumn;
    lvMain: TcxGridLevel;
    lvFinishes: TcxGridLevel;
    lvWood: TcxGridLevel;
    lvPanels: TcxGridLevel;
    lvHardware: TcxGridLevel;
    lvMiscTasks: TcxGridLevel;
    btnFilter: TcxButton;
    datJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    procedure tvMainEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure grdPartsActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure tvMainTotalsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvMainEditValueChanged(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure tvFinishesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvWoodEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPanelsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvHardwareEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvMiscTasksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnFilterClick(Sender: TObject);
    procedure asks1Click(Sender: TObject);
    procedure Finishes1Click(Sender: TObject);
    procedure tvFinishesFocusedRecordChanged(Sender: TcxCustomGridTableView;
      APrevFocusedRecord, AFocusedRecord: TcxCustomGridRecord;
      ANewItemRecordFocusingChanged: Boolean);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datJobInfoNewRecord(DataSet: TDataSet);
    procedure tvMainDblClick(Sender: TObject);
  private
    dmMixedConstruction : TdmMixedConstruction;
    FJobID: integer;
    FUserID: string;
    FFilter: integer;
    procedure GetMixedData;
    procedure UpdateTotalValue(const aPartID: integer);
    procedure DoFilter;
    procedure UpdateMfgPartsQty(const aPartQty: TFDQuery);
    procedure UpdateManufTaskQuantities(const aJobID: integer);
    procedure UpdateJobInfo(const aJobID: integer);
    procedure ShowTaskList(const aPartID: Integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
    constructor Create(AOwner: TComponent); override;
  end;

var
  frmMixedConstruction: TfrmMixedConstruction;

implementation

{$R *.dfm}

{ TfrmMixedConstruction }

procedure TfrmMixedConstruction.acCancelExecute(Sender: TObject);
begin
  datMain.Cancel;
  datMain.CancelUpdates;
  datMainTotals.Cancel;
  datMainTotals.CancelUpdates;

  datFinishes.Cancel;
  datFinishes.CancelUpdates;

  datWood.Cancel;
  datWood.CancelUpdates;

  datPanels.Cancel;
  datPanels.CancelUpdates;

  datHardware.Cancel;
  datHardware.CancelUpdates;

  datMiscTasks.Cancel;
  datMiscTasks.CancelUpdates;
end;

procedure TfrmMixedConstruction.acSaveExecute(Sender: TObject);
begin
  if datMain.State in dsEditModes then datMain.Post;
  if datMain.ChangeCount > 0 then UpdateMfgPartsQty(datMain);

  if datFinishes.State in dsEditModes then datFinishes.Post;
  if datFinishes.ChangeCount > 0 then UpdateMfgPartsQty(datFinishes);

  if datWood.State in dsEditModes then datWood.Post;
  if datWood.ChangeCount > 0 then UpdateMfgPartsQty(datWood);

  if datPanels.State in dsEditModes then datPanels.Post;
  if datPanels.ChangeCount > 0 then UpdateMfgPartsQty(datPanels);

  if datHardware.State in dsEditModes then datHardware.Post;
  if datHardware.ChangeCount > 0 then UpdateMfgPartsQty(datHardware);

  if datMiscTasks.State in dsEditModes then datMiscTasks.Post;
  if datMiscTasks.ChangeCount > 0 then UpdateMfgPartsQty(datMiscTasks);

  if (datMain.ChangeCount > 0) or (datFinishes.ChangeCount > 0) or
      (datWood.ChangeCount > 0) or (datPanels.ChangeCount > 0) or
       (datHardware.ChangeCount > 0) or (datMiscTasks.ChangeCount > 0)  then
  begin
    UpdateManufTaskQuantities(FJobID);
    UpdateJobInfo(FJobID);
    GetMixedData;
  end;
end;

procedure TfrmMixedConstruction.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datMain.Active and ((datMain.State in dsEditModes) or (datMain.ChangeCount > 0))) or
     (datMainTotals.Active and ((datMainTotals.State in dsEditModes) or (datMainTotals.ChangeCount > 0))) or
      (datFinishes.Active and ((datFinishes.State in dsEditModes) or (datFinishes.ChangeCount > 0))) or
       (datWood.Active and ((datWood.State in dsEditModes) or (datWood.ChangeCount > 0))) or
        (datPanels.Active and ((datPanels.State in dsEditModes) or (datPanels.ChangeCount > 0))) or
         (datHardware.Active and ((datHardware.State in dsEditModes) or (datHardware.ChangeCount > 0))) or
          (datMiscTasks.Active and ((datMiscTasks.State in dsEditModes) or (datMiscTasks.ChangeCount > 0)));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmMixedConstruction.asks1Click(Sender: TObject);
var
  frmTasks: TfrmTasks;
begin
  frmTasks := TfrmTasks.Create(Self);
  try
    frmTasks.dmMixedConstruction := dmMixedConstruction;
    frmTasks.JobID := FJobID;
    frmTasks.ShowModal;
  finally
    frmTasks.Release;
  end;
end;

procedure TfrmMixedConstruction.btnFilterClick(Sender: TObject);
begin
  FFilter := FFilter + 1;
  if FFilter > 3 then FFilter := 1;
  DoFilter;
end;

constructor TfrmMixedConstruction.Create(AOwner: TComponent);
begin
  inherited;
  dmMixedConstruction := TdmMixedConstruction.Create(Self);

//  FJobID := 420832;
  FUserID := 'TestUser';
end;

procedure TfrmMixedConstruction.datJobInfoNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
end;

procedure TfrmMixedConstruction.DoFilter;
begin
  var sFilter := '';

  case FFilter of
    1: sFilter := 'Framed';
    2: sFilter := 'Frameless';
    3: sFilter := '';
  end;

  if grdParts.ActiveLevel.Index = 0 then
  begin
    tvMain.DataController.Filter.BeginUpdate;
    try
      tvMain.DataController.Filter.Root.Clear;
      tvMain.DataController.Filter.Root.AddItem(tvMainConstructionType, foEqual, sFilter,sFilter);
    finally
      tvMain.DataController.Filter.Active := FFilter < 3;
      if FFilter = 3 then tvMain.DataController.Filter.Root.Clear;
      tvMain.DataController.Filter.EndUpdate;
    end;
  end
  else
  if grdParts.ActiveLevel.Index = 1 then
  begin
    tvFinishes.DataController.Filter.BeginUpdate;
    try
      tvFinishes.DataController.Filter.Root.Clear;
      tvFinishes.DataController.Filter.Root.AddItem(tvFinishesConstructionType, foEqual, sFilter,sFilter);
    finally
      tvFinishes.DataController.Filter.Active := FFilter < 3;
      if FFilter = 3 then tvFinishes.DataController.Filter.Root.Clear;
      tvFinishes.DataController.Filter.EndUpdate;
    end;
  end
  else
  if grdParts.ActiveLevel.Index = 2 then
  begin
    tvWood.DataController.Filter.BeginUpdate;
    try
      tvWood.DataController.Filter.Root.Clear;
      tvWood.DataController.Filter.Root.AddItem(tvWoodConstructionType, foEqual, sFilter,sFilter);
    finally
      tvWood.DataController.Filter.Active := FFilter < 3;
      if FFilter = 3 then tvWood.DataController.Filter.Root.Clear;
      tvWood.DataController.Filter.EndUpdate;
    end;
  end;
  if grdParts.ActiveLevel.Index = 3 then
  begin
    tvPanels.DataController.Filter.BeginUpdate;
    try
      tvPanels.DataController.Filter.Root.Clear;
      tvPanels.DataController.Filter.Root.AddItem(tvPanelsConstructionType, foEqual, sFilter,sFilter);
    finally
      tvPanels.DataController.Filter.Active := FFilter < 3;
      if FFilter = 3 then tvPanels.DataController.Filter.Root.Clear;
      tvPanels.DataController.Filter.EndUpdate;
    end;
  end
  else
  if grdParts.ActiveLevel.Index = 4 then
  begin
    tvHardware.DataController.Filter.BeginUpdate;
    try
      tvHardware.DataController.Filter.Root.Clear;
      tvHardware.DataController.Filter.Root.AddItem(tvHardwareConstructionType, foEqual, sFilter,sFilter);
    finally
      tvHardware.DataController.Filter.Active := FFilter < 3;
      if FFilter = 3 then tvHardware.DataController.Filter.Root.Clear;
      tvHardware.DataController.Filter.EndUpdate;
    end;
  end
  else
  if grdParts.ActiveLevel.Index = 5 then
  begin
    tvMiscTasks.DataController.Filter.BeginUpdate;
    try
      tvMiscTasks.DataController.Filter.Root.Clear;
      tvMiscTasks.DataController.Filter.Root.AddItem(tvMiscTasksConstructionType, foEqual, sFilter,sFilter);
    finally
      tvMiscTasks.DataController.Filter.Active := FFilter < 3;
      if FFilter = 3 then tvMiscTasks.DataController.Filter.Root.Clear;
      tvMiscTasks.DataController.Filter.EndUpdate;
    end;
  end
  else
end;

procedure TfrmMixedConstruction.Finishes1Click(Sender: TObject);
begin
  MessageDlg('Not yet...', mtInformation, [mbOK], 0);
end;

procedure TfrmMixedConstruction.FormClose(Sender: TObject;
  var Action: TCloseAction);
var
  Qry: TFDQuery;
begin
  for var I := 0 to ComponentCount - 1 do
  begin
    if Components[I] is TFDQuery then
    begin
      Qry := TFDQuery(Components[I]);
      if Qry.State in dsEditModes then Qry.Post;
      if Qry.ChangeCount > 0 then
      begin
        if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) in [mrYes, mrNo, mrNone]) then
        begin
          if Qry.ChangeCount > 0 then UpdateMfgPartsQty(Qry);
          UpdateManufTaskQuantities(FJobID);
          UpdateJobInfo(FJobID);
        end;
      end;
    end;
  end;
end;

procedure TfrmMixedConstruction.FormShow(Sender: TObject);
begin
  pcTotals.HideTabs := True;
  pcTotals.ActivePageIndex := 0;

  GetMixedData;
end;

procedure TfrmMixedConstruction.GetMixedData;
begin
  FFilter := 3;
  datJobInfo.Close;
  datJobInfo.ParamByName('JobID').AsInteger := FJobID;
  datJobInfo.Open();

  datJobData.Close;
  datJobData.ParamByName('JobID').AsInteger := FJobID;
  datJobData.Open();

  qryFinish.Close;
  qryFinish.Open();

  datMain.Close;
  datMain.ParamByName('JobID').AsInteger := FJobID;
  datMain.Open();

  datMainTotals.Close;
  datMainTotals.ParamByName('JobID').AsInteger := FJobID;
  datMainTotals.Open();

  updPaintCans.ParamByName('JobID').AsInteger := FJobID;
  updPaintCans.Execute();

  datFinishes.Close;
  datFinishes.ParamByName('JobID').AsInteger := FJobID;
  datFinishes.Open();

  qryFinishesTotals.Close;
  qryFinishesTotals.ParamByName('JobID').AsInteger := FJobID;
  qryFinishesTotals.Open();

  datWood.Close;
  datWood.ParamByName('JobID').AsInteger := FJobID;
  datWood.Open();

  datPanels.Close;
  datPanels.ParamByName('JobID').AsInteger := FJobID;
  datPanels.Open();

  datHardware.Close;
  datHardware.ParamByName('JobID').AsInteger := FJobID;
  datHardware.Open();

  datMiscTasks.Close;
  datMiscTasks.ParamByName('JobID').AsInteger := FJobID;
  datMiscTasks.Open();
end;

procedure TfrmMixedConstruction.grdPartsActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  if ALevel.Index <  3 then
    pcTotals.ActivePageIndex := ALevel.Index;
end;

procedure TfrmMixedConstruction.ShowTaskList(const aPartID: Integer);
var
  frmTaskList: TfrmTaskList;
begin
  frmTaskList := TfrmTaskList.Create(Self);
  try
    frmTaskList.PartID := aPartID;
    frmTaskList.ShowModal;
  finally
    frmTaskList.Release;
  end;
end;

procedure TfrmMixedConstruction.tvFinishesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvFinishesComments) or
      (AItem = tvFinishesTotalPartQty) or
       (AItem = tvFinishesFinishesID) then AAllow := True;
end;

procedure TfrmMixedConstruction.tvFinishesFocusedRecordChanged(
  Sender: TcxCustomGridTableView; APrevFocusedRecord,
  AFocusedRecord: TcxCustomGridRecord; ANewItemRecordFocusingChanged: Boolean);
var
  iRecordID : integer;
  sFinishesID: String;
begin
  if tvFinishes.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvFinishes.Controller.SelectedRecords[0].RecordIndex;
  sFinishesID := VarToStr(tvFinishes.DataController.GetValue(iRecordID, tvFinishesFinishesID.Index));
  if Length(sFinishesID) > 0 then
  begin
    qryFinishesTotals.Filter := 'FinishesID = ' + sFinishesID;
    qryFinishesTotals.Filtered := True;
  end;
end;

procedure TfrmMixedConstruction.tvHardwareEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvHardwareComments) or (AItem = tvHardwareTotalPartQty) then AAllow := True;
end;

procedure TfrmMixedConstruction.tvMainDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sPartID : String;
begin
  if tvMain.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvMain.Controller.SelectedRecords[0].RecordIndex;
  sPartID := VarToStr(tvMain.DataController.GetValue(iRecordID, tvMainPartID.Index));
  SHowTaskList(StrToInt(sPartID));
end;

procedure TfrmMixedConstruction.tvMainEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvMainComments) or (AItem = tvMainTotalPartQty) then AAllow := True;
end;

procedure TfrmMixedConstruction.tvMainEditValueChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
var
  RecIdx, PartID: Integer;
begin
  if AItem <> tvMainTotalPartQty then Exit;

  Sender.DataController.PostEditingData;   // push the editor value into the record
  RecIdx := Sender.DataController.FocusedRecordIndex;
  PartID := Sender.DataController.Values[RecIdx, tvMainPartID.Index];

  if (PartID = 144) or (PartID = 145) then UpdateTotalValue(146);
  if (PartID = 1143) then  UpdateTotalValue(147);
  if (PartID = 1145) then  UpdateTotalValue(148);
  if (PartID = 154) then  UpdateTotalValue(149);
  if (PartID = 150) or (PartID = 151) then UpdateTotalValue(152);
  if (PartID = 144) or (PartID = 176) or (PartID = 177) or (PartID = 171) then UpdateTotalValue(168);
  if (PartID = 145) then UpdateTotalValue(169);
  if (PartID = 174) or (PartID = 176) then UpdateTotalValue(178);
end;

procedure TfrmMixedConstruction.tvMainTotalsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmMixedConstruction.tvMiscTasksEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvMiscTasksComments) or (AItem = tvMiscTasksTotalPartQty) then AAllow := True;
end;

procedure TfrmMixedConstruction.tvPanelsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvPanelsComments) or (AItem = tvPanelsTotalPartQty) then AAllow := True;
end;

procedure TfrmMixedConstruction.tvWoodEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvWoodComments) or (AItem = tvWoodTotalPartQty) then AAllow := True;
end;

procedure TfrmMixedConstruction.UpdateJobInfo(const aJobID: integer);
begin
  Screen.Cursor := crSQLWait;
  try
    datJobInfo.Edit;
    datJobInfo.FieldByName('FinalTaskPostBy').AsString := 'Incomplete';
    datJobInfo.FieldByName('FinalTaskPostDate').AsDateTime := Now();
    datJobInfo.FieldByName('HasJobEntryParts').AsBoolean := True;
    datJobInfo.FieldByName('HasJobEntryTasks').AsBoolean := True;
    datJobInfo.Post;
  finally
    Screen.Cursor := crDefault;
  end;

//  datJobInfo.Edit;
//  datJobInfo.FieldByName('ClearEstimateBy').AsString := gasBinder.UserID;
//  datJobInfo.FieldByName('ClearEstimateDate').AsDateTime := Now();
//  datJobInfo.Post;

//  datJobInfo.Edit;
//  datJobInfo.FieldByName('EstimateCompleteBy').AsString := gasBinder.UserID;
//  datJobInfo.FieldByName('EstimateCompleteDate').AsDateTime := Now();
//  datJobInfo.Post;
end;

procedure TfrmMixedConstruction.UpdateManufTaskQuantities(
  const aJobID: integer);
begin
  updManufTaskQuantities.ParamByName('JobID').AsInteger := aJobID;
  updManufTaskQuantities.Execute();
end;

procedure TfrmMixedConstruction.UpdateMfgPartsQty(const aPartQty: TFDQuery);
begin
  aPartQty.First;
  aPartQty.Filter := 'TotalPartQty IS NOT NULL';
  aPartQty.Filtered := True;
  while not aPartQty.eof do
  begin
    updMfgPartsQty.ParamByName('JobID').AsInteger := FJobID;
    updMfgPartsQty.ParamByName('PartID').AsInteger := aPartQty.FieldByName('PartID').AsInteger;
    updMfgPartsQty.ParamByName('TotalPartQty').AsFloat := aPartQty.FieldByName('TotalPartQty').AsFloat;
    updMfgPartsQty.ParamByName('FinishesID').AsInteger := aPartQty.FieldByName('FinishesID').AsInteger;
    updMfgPartsQty.ParamByName('Comments').AsString := aPartQty.FieldByName('Comments').AsString;
    updMfgPartsQty.Execute();
    aPartQty.Next;
  end;
end;

procedure TfrmMixedConstruction.UpdateTotalValue(const aPartID: integer);
var
  DC: TcxCustomDataController;
  I, PID: Integer;
  Total: Double;
begin
  DC := tvMain.DataController;
  Total := 0;
  for I := 0 to DC.RecordCount - 1 do
  begin
    PID := DC.Values[I, tvMainPartID.Index];

    if (PID = 144) or (PID = 145) then
      Total := Total + StrToFloat(VarToStr(DC.Values[I, tvMainTotalPartQty.Index]));

    if PID = 1143 then
      Total := StrToFloat(VarToStr(DC.Values[I, tvMainTotalPartQty.Index])) / 32;

    if PID = 1145 then
      Total := StrToFloat(VarToStr(DC.Values[I, tvMainTotalPartQty.Index])) / 32;

    if PID = 154 then
      Total := StrToFloat(VarToStr(DC.Values[I, tvMainTotalPartQty.Index])) / 8;

    if (PID = 150) or (PID = 151) then
      Total := Total + StrToFloat(VarToStr(DC.Values[I, tvMainTotalPartQty.Index]));

    if (PID = 144) or (PID = 176) or (PID = 177) or (PID = 171) then
    begin
      if PID = 144 then
        Total := Total + StrToFloat(VarToStr(DC.Values[I, tvMainTotalPartQty.Index])) * 6;
      if PID = 176 then
        Total := Total + StrToFloat(VarToStr(DC.Values[I, tvMainTotalPartQty.Index])) * 4;
      if PID = 177 then
        Total := Total + StrToFloat(VarToStr(DC.Values[I, tvMainTotalPartQty.Index])) * 4;
      if PID = 171 then
        Total := Total + StrToFloat(VarToStr(DC.Values[I, tvMainTotalPartQty.Index])) * 3;
    end;

    if (PID = 145) then
      Total := StrToFloat(VarToStr(DC.Values[I, tvMainTotalPartQty.Index])) * 6;

    if (PID = 174) or (PID = 176) then
      Total := Total + StrToFloat(VarToStr(DC.Values[I, tvMainTotalPartQty.Index]));

  end;

  if datMainTotals.Locate('PartID',aPartID,[]) then
  begin
    datMainTotals.Edit;
    datMainTotals.FieldByName('TotalPartQty').AsFloat := Total;
    datMainTotals.Post;
  end;
end;

end.
