unit ufrmCabinetContractDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, dxBarBuiltInMenu, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, Vcl.StdCtrls, cxPC,
  Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxContainer,
  cxEdit, cxTextEdit, cxDBEdit, cxLabel, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Vcl.Menus, cxButtons,
  System.Actions, Vcl.ActnList, Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls,
  Vcl.PlatformDefaultStyleActnCtrls, System.UITypes, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxCurrencyEdit, cxMemo;

type
  TfrmCabinetContractDEF = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    btnAddRoom: TJvCaptionPanel;
    JvCaptionPanel3: TJvCaptionPanel;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    edtProjectName: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    edtBuyerName: TcxDBTextEdit;
    cxLabel7: TcxLabel;
    edtBuyerAddress: TcxDBTextEdit;
    cxLabel8: TcxLabel;
    edtBuyerCity: TcxDBTextEdit;
    cxLabel9: TcxLabel;
    edtBuyerPhone: TcxDBTextEdit;
    edtBuyerState: TcxDBTextEdit;
    edtBuyerZip: TcxDBTextEdit;
    cxLabel10: TcxLabel;
    edtBuyerCell: TcxDBTextEdit;
    cxLabel12: TcxLabel;
    edtJobAddress: TcxDBTextEdit;
    cxLabel13: TcxLabel;
    edtJobLocation: TcxDBTextEdit;
    cxDBTextEdit16: TcxDBTextEdit;
    edtJobZip: TcxDBTextEdit;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    cxLabel11: TcxLabel;
    cxLabel14: TcxLabel;
    cxLabel15: TcxLabel;
    cxLabel16: TcxLabel;
    cxLabel17: TcxLabel;
    cxLabel18: TcxLabel;
    cxLabel19: TcxLabel;
    cxLabel20: TcxLabel;
    cxLabel21: TcxLabel;
    cxLabel22: TcxLabel;
    cxLabel23: TcxLabel;
    cxLabel24: TcxLabel;
    cxLabel25: TcxLabel;
    cxLabel26: TcxLabel;
    qryExterior: TFDQuery;
    qryInterior: TFDQuery;
    dsExterior: TDataSource;
    dsInterior: TDataSource;
    cbExterior: TcxDBLookupComboBox;
    cbInterior: TcxDBLookupComboBox;
    qryDoorBoxes: TFDQuery;
    dsDoorBoxes: TDataSource;
    cbDoorBoxes: TcxDBLookupComboBox;
    qryLowerDoors: TFDQuery;
    dsLowerDoors: TDataSource;
    qryUpperDoors: TFDQuery;
    dsUpperDoors: TDataSource;
    cbLowerDoors: TcxDBLookupComboBox;
    cbUpperDoors: TcxDBLookupComboBox;
    cbDrawerSlidesID: TcxDBLookupComboBox;
    qryDrawerSlides: TFDQuery;
    dsDrawerSlides: TDataSource;
    cbOuterEdgeDetailID: TcxDBLookupComboBox;
    cbDecorativePanelID: TcxDBLookupComboBox;
    btnAddRooms: TcxButton;
    datContract: TFDQuery;
    dsContract: TDataSource;
    cbHingesID: TcxDBLookupComboBox;
    edtCabinetTopping: TcxDBTextEdit;
    qryCrownUppers: TFDQuery;
    dsCrownUppers: TDataSource;
    cbCrownOnUpperID: TcxDBLookupComboBox;
    cbConstruction: TcxDBComboBox;
    qryFactoryFinishes: TFDQuery;
    dsFactoryFinishes: TDataSource;
    cbFactoryFinishID: TcxDBLookupComboBox;
    cbDrawerFaceID: TcxDBLookupComboBox;
    qryHinges: TFDQuery;
    dsHinges: TDataSource;
    ActionManager1: TActionManager;
    ActionToolBar1: TActionToolBar;
    acSave: TAction;
    acCancel: TAction;
    qryContractRooms: TFDQuery;
    dsContractRooms: TDataSource;
    cxPageControl2: TcxPageControl;
    tsContractRooms: TcxTabSheet;
    tsProductionRooms: TcxTabSheet;
    grdContractRooms: TcxGrid;
    tvContractRooms: TcxGridDBTableView;
    tvContractRoomsID: TcxGridDBColumn;
    tvContractRoomsContractID: TcxGridDBColumn;
    tvContractRoomsRoomNumber: TcxGridDBColumn;
    tvContractRoomsRoomTypeID: TcxGridDBColumn;
    tvContractRoomsRoomType: TcxGridDBColumn;
    tvContractRoomsRoomLocationID: TcxGridDBColumn;
    tvContractRoomsRoomLocation: TcxGridDBColumn;
    tvContractRoomsProjectRoomID: TcxGridDBColumn;
    tvContractRoomsProjectRoom: TcxGridDBColumn;
    tvContractRoomsInstallRoomTypeID: TcxGridDBColumn;
    tvContractRoomsInstallRoomType: TcxGridDBColumn;
    tvContractRoomsNotes: TcxGridDBColumn;
    tvContractRoomsBase: TcxGridDBColumn;
    tvContractRoomsUpper: TcxGridDBColumn;
    tvContractRoomsFullHeight: TcxGridDBColumn;
    tvContractRoomsIsland: TcxGridDBColumn;
    tvContractRoomsPeninsula: TcxGridDBColumn;
    tvContractRoomsMisc: TcxGridDBColumn;
    lvContractRooms: TcxGridLevel;
    tvContractRoomsTotal: TcxGridDBColumn;
    tvProductionRooms: TcxGridDBTableView;
    lvProductionRooms: TcxGridLevel;
    grdProductionRooms: TcxGrid;
    datProductionRooms: TFDQuery;
    dsProductionRooms: TDataSource;
    tvProductionRoomsProductionRoomID: TcxGridDBColumn;
    tvProductionRoomsContractAddendumID: TcxGridDBColumn;
    tvProductionRoomsRoomNumber: TcxGridDBColumn;
    tvProductionRoomsRoomTypeID: TcxGridDBColumn;
    tvProductionRoomsRoomLocationID: TcxGridDBColumn;
    tvProductionRoomsNotes: TcxGridDBColumn;
    tvProductionRoomsBase: TcxGridDBColumn;
    tvProductionRoomsUpper: TcxGridDBColumn;
    tvProductionRoomsFullHeight: TcxGridDBColumn;
    tvProductionRoomsIsland: TcxGridDBColumn;
    tvProductionRoomsPeninsula: TcxGridDBColumn;
    tvProductionRoomsMisc: TcxGridDBColumn;
    tvProductionRoomsPlanID: TcxGridDBColumn;
    tvProductionRoomsDescription: TcxGridDBColumn;
    tvProductionRoomsProjectRoomID: TcxGridDBColumn;
    tvProductionRoomsInstallRoomTypeID: TcxGridDBColumn;
    tvProductionRoomsRoomType: TcxGridDBColumn;
    tvProductionRoomsLocation: TcxGridDBColumn;
    tvProductionRoomsProjectRoomName: TcxGridDBColumn;
    tvProductionRoomsInstallRoomType: TcxGridDBColumn;
    tvProductionRoomsSelected: TcxGridDBColumn;
    datProductionRoomsContractAddendumID: TIntegerField;
    datProductionRoomsRoomNumber: TStringField;
    datProductionRoomsRoomTypeID: TIntegerField;
    datProductionRoomsRoomLocationID: TIntegerField;
    datProductionRoomsNotes: TStringField;
    datProductionRoomsBase: TFloatField;
    datProductionRoomsUpper: TFloatField;
    datProductionRoomsFullHeight: TFloatField;
    datProductionRoomsIsland: TFloatField;
    datProductionRoomsPeninsula: TFloatField;
    datProductionRoomsMisc: TFloatField;
    datProductionRoomsPlanID: TIntegerField;
    datProductionRoomsMainOptional: TStringField;
    datProductionRoomsDescription: TStringField;
    datProductionRoomsProjectRoomID: TIntegerField;
    datProductionRoomsInstallRoomTypeID: TIntegerField;
    datProductionRoomsRoomType: TStringField;
    datProductionRoomsLocation: TStringField;
    datProductionRoomsProjectRoomName: TStringField;
    datProductionRoomsInstallRoomType: TStringField;
    datProductionRoomsSelected: TBooleanField;
    updProductionRooms: TFDCommand;
    datProductionRoomsProductionRoomID: TFDAutoIncField;
    delProductionRoom: TFDCommand;
    qryDrawerFaces: TFDQuery;
    dsDrawerFaces: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure cbExteriorPropertiesChange(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datContractNewRecord(DataSet: TDataSet);
    procedure btnAddRoomsClick(Sender: TObject);
    procedure datContractAfterOpen(DataSet: TDataSet);
    procedure datContractAfterPost(DataSet: TDataSet);
    procedure tvContractRoomsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvContractRoomsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvContractRoomsDblClick(Sender: TObject);
    procedure tvProductionRoomsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProductionRoomsDblClick(Sender: TObject);
    procedure cbLowerDoorsPropertiesChange(Sender: TObject);
  private
    FJobID, FContractID: integer;
    FUserID: String;
    FProjectID: integer;
    FPLanID: integer;
    FContractAddendumID: integer;
    bProduction: boolean;
    procedure OpenLookups;
    procedure GetJobContract(const aJobID: integer);
    procedure GetRooms;
    procedure SaveProductionRooms;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property PlanID: integer read FPlanID write FPlanID;
    property ContractAddendumID: integer read FContractAddendumID write FContractAddendumID;
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCabinetContractDEF: TfrmCabinetContractDEF;

implementation

{$R *.dfm}

uses udmCabinetContract, ufrmCabinetContractRoomsDEF, ufrmCabinetProductionRoomDEF;

procedure TfrmCabinetContractDEF.acCancelExecute(Sender: TObject);
begin
  datContract.Cancel;
  datProductionRooms.Cancel;
  GetRooms;
end;

procedure TfrmCabinetContractDEF.acSaveExecute(Sender: TObject);
begin
  if datContract.State in dsEditModes then datContract.Post;
  if datProductionRooms.State in dsEditModes then datProductionRooms.Post;
  if bProduction then
  begin
    SaveProductionRooms;
    GetRooms;
  end;
end;

procedure TfrmCabinetContractDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datContract.Active and (datContract.State in dsEditModes)) or
      (datProductionRooms.Active and ((datProductionRooms.State in dsEditModes) or (datProductionRooms.ChangeCount > 0)));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCabinetContractDEF.cbExteriorPropertiesChange(Sender: TObject);
var
  iWoodtypeID: integer;
begin
  iWoodtypeID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
  qryFactoryFinishes.Close;
  qryFactoryFinishes.ParamByName('WoodTypeID').AsInteger := iWoodTypeID;
  qryFactoryFinishes.Open();
end;

procedure TfrmCabinetContractDEF.cbLowerDoorsPropertiesChange(Sender: TObject);
var
  sDoorLinkValue: String;
  iRecord: integer;
begin
  iRecord := TcxDBLookupComboBox(Sender).Properties.Grid.DataController.FocusedDataRowIndex;
//  sDoorLinkValue := VarToStr(TcxDBLookupComboBox(Sender).EditValue);
  sDoorLinkValue := VarToStr(TcxDBLookupComboBox(Sender).Properties.Grid.DataController.GetValue(iRecord,1));

  qryDrawerFaces.Close;
  qryDrawerFaces.ParamByName('DoorLinkValue').AsString := sDoorLinkValue;
  qryDrawerFaces.Open();
end;

procedure TfrmCabinetContractDEF.btnAddRoomsClick(Sender: TObject);
var
  frmCabinetContractRoomsDEF: TfrmCabinetContractRoomsDEF;
begin
  frmCabinetContractRoomsDEF := TfrmCabinetContractRoomsDEF.Create(Self);
  try
    frmCabinetContractRoomsDEF.ContractID := FContractID;
    frmCabinetContractRoomsDEF.ProjectID := 0;
    frmCabinetContractRoomsDEF.RoomID := 0;
    frmCabinetContractRoomsDEF.ShowModal;
  finally
    frmCabinetContractRoomsDEF.Release;
    qryContractRooms.Close;
    qryContractRooms.ParamByName('ContractID').AsInteger := datContract.FieldByName('ID').AsInteger;
    qryContractRooms.Open();
  end;
end;

procedure TfrmCabinetContractDEF.datContractAfterOpen(DataSet: TDataSet);
begin
  FContractID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmCabinetContractDEF.datContractAfterPost(DataSet: TDataSet);
begin
  FContractID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmCabinetContractDEF.datContractNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('VersionID').AsInteger := 0;
  DataSet.FieldByName('CabinetTopping').AsString := '5/8" Sub top';
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmCabinetContractDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datProductionRooms.State in dsEditModes then datProductionRooms.Post;
  SaveProductionRooms;

  if datContract.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datContract.Post
    else
      datContract.Cancel;
  end;
end;

procedure TfrmCabinetContractDEF.FormShow(Sender: TObject);
begin
  bProduction := FProjectID > 0;

  OpenLookups;
  GetJobContract(FJobID);
  GetRooms;

  if not(bProduction) then
  begin
    cxPageControl2.ActivePageIndex := 0;
    btnAddRooms.Visible := True;
  end
  else
  begin
    cxPageControl2.ActivePageIndex := 1;
    btnAddRooms.Visible := False;
  end;
end;

procedure TfrmCabinetContractDEF.GetJobContract(const aJobID: integer);
begin
  datContract.Close;
  datContract.ParamByName('JobID').AsInteger := FJobID;
  datContract.Open();
end;

procedure TfrmCabinetContractDEF.GetRooms;
begin
  if not(bProduction) then
  begin
    qryContractRooms.Close;
    qryContractRooms.ParamByName('ContractID').AsInteger := datContract.FieldByName('ID').AsInteger;
    qryContractRooms.Open();
  end
  else
  begin
    datProductionRooms.Close;
    datProductionRooms.ParamByName('PlanID').AsInteger := FPlanID;
    datProductionRooms.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
    datProductionRooms.Open();
  end;
end;

procedure TfrmCabinetContractDEF.OpenLookups;
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open();

  for var i := 0 to Componentcount - 1 do
  begin
    if (components[i] is TFDQuery) then
    begin
      if (TFDQuery(components[i]).Active = False) and (TFDQuery(components[i]).ParamCount =0) then TFDQuery(components[i]).Active := True;
    end;
  end;
end;

procedure TfrmCabinetContractDEF.SaveProductionRooms;
begin
  Screen.Cursor := crSQLWait;
  datProductionRooms.DisableControls;
  datProductionRooms.First;
  while not datProductionRooms.eof do
  begin
    if datProductionRooms.FieldByName('Selected').AsBoolean then
    begin
      updProductionRooms.ParamByName('PlanID').AsInteger := FPlanID;
      updProductionRooms.ParamByName('ContractID').AsInteger := FContractID;
      updProductionRooms.ParamByName('ProductionRoomID').AsInteger := datProductionRooms.FieldByName('ProductionRoomID').AsInteger;
      updProductionRooms.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
      updProductionRooms.ParamByName('RoomNumber').AsString := datProductionRooms.FieldByName('RoomNumber').AsString;
      updProductionRooms.ParamByName('RoomTypeID').AsInteger := datProductionRooms.FieldByName('RoomTypeID').AsInteger;
      updProductionRooms.ParamByName('RoomLocationID').AsInteger := datProductionRooms.FieldByName('RoomLocationID').AsInteger;
      updProductionRooms.ParamByName('ProjectRoomID').AsInteger := datProductionRooms.FieldByName('ProjectRoomID').AsInteger;
      updProductionRooms.ParamByName('InstallRoomTypeID').AsInteger := datProductionRooms.FieldByName('InstallRoomTypeID').AsInteger;
      updProductionRooms.ParamByName('Notes').AsString := datProductionRooms.FieldByName('Notes').AsString;
      updProductionRooms.ParamByName('Base').AsFloat := datProductionRooms.FieldByName('PlanID').AsFloat;
      updProductionRooms.ParamByName('Upper').AsFloat := datProductionRooms.FieldByName('Upper').AsFloat;
      updProductionRooms.ParamByName('FullHeight').AsFloat := datProductionRooms.FieldByName('FullHeight').AsFloat;
      updProductionRooms.ParamByName('Island').AsFloat := datProductionRooms.FieldByName('Island').AsFloat;
      updProductionRooms.ParamByName('Peninsula').AsFloat := datProductionRooms.FieldByName('Peninsula').AsFloat;
      updProductionRooms.ParamByName('Misc').AsFloat := datProductionRooms.FieldByName('Misc').AsFloat;
      updProductionRooms.Execute();
    end
    else
    begin
      delProductionRoom.ParamByName('PlanID').AsInteger := FPlanID;
      delProductionRoom.ParamByName('ContractID').AsInteger := FContractID;
      delProductionRoom.ParamByName('ProductionRoomID').AsInteger := datProductionRooms.FieldByName('ProductionRoomID').AsInteger;
      delProductionRoom.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
      delProductionRoom.Execute();
    end;
    datProductionRooms.Next;
  end;
  datProductionRooms.First;
  datProductionRooms.EnableControls;
  Screen.Cursor := crDefault;
end;

procedure TfrmCabinetContractDEF.tvContractRoomsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmCabinetContractDEF.tvContractRoomsDblClick(Sender: TObject);
var
  frmCabinetContractRoomsDEF: TfrmCabinetContractRoomsDEF;
  sRoomID: String;
  iRecordID : Integer;
begin
  if tvContractRooms.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvContractRooms.Controller.SelectedRecords[0].RecordIndex;
  sRoomID := tvContractRooms.DataController.GetValue(iRecordID, tvContractRoomsID.Index);

  frmCabinetContractRoomsDEF := TfrmCabinetContractRoomsDEF.Create(Self);
  try
    frmCabinetContractRoomsDEF.ContractID := FContractID;
    frmCabinetContractRoomsDEF.ProjectID := FProjectID;
    frmCabinetContractRoomsDEF.PlanID := FPlanID;
    frmCabinetContractRoomsDEF.ContractAddendumID := FContractAddendumID;
    frmCabinetContractRoomsDEF.RoomID := StrToIntDef(sRoomID,0);
    frmCabinetContractRoomsDEF.ShowModal;
  finally
    frmCabinetContractRoomsDEF.Release;
    qryContractRooms.Close;
    qryContractRooms.ParamByName('ContractID').AsInteger := datContract.FieldByName('ID').AsInteger;
    qryContractRooms.Open();
  end;
  tvContractRooms.DataController.Search.Locate(tvContractRoomsID.Index, sRoomID);
end;

procedure TfrmCabinetContractDEF.tvContractRoomsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmCabinetContractDEF.tvProductionRoomsDblClick(Sender: TObject);
var
  iRecordID: integer;
  frmCabinetProductionRoomDEF: TfrmCabinetProductionRoomDEF;
  sRoomID : String;
begin
  if tvProductionRooms.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvProductionRooms.Controller.SelectedRecords[0].RecordIndex;
  sRoomID := VarToStr(tvProductionRooms.DataController.GetValue(iRecordID, tvProductionRoomsProductionRoomID.Index));

  frmCabinetProductionRoomDEF := TfrmCabinetProductionRoomDEF.Create(self);
  try
    frmCabinetProductionRoomDEF.ProjectID := FProjectID;
    frmCabinetProductionRoomDEF.PlanID := FPlanID;
    frmCabinetProductionRoomDEF.ContractAddendumID := FContractAddendumID;
    frmCabinetProductionRoomDEF.RoomID := StrToIntDef(sRoomID,0);
    frmCabinetProductionRoomDEF.ShowModal;
  finally
    frmCabinetProductionRoomDEF.Release;
    GetRooms;
  end;
  tvProductionRooms.DataController.Search.Locate(tvProductionRoomsProductionRoomID.Index, sRoomID);
end;

procedure TfrmCabinetContractDEF.tvProductionRoomsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
var
  iRecordID: integer;
  sOptional: String;
begin
  AAllow := AItem.Caption = 'Selected';
  iRecordID := Sender.DataController.FocusedRecordIndex;
  sOptional := Sender.DataController.Values[iRecordID,16];
  AAllow := (sOptional = 'Optional') and ((Sender.DataController.Values[iRecordID,0] = 0) or AAllow);
end;

end.
