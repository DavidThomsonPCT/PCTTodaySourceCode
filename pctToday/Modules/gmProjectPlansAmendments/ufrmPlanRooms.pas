unit ufrmPlanRooms;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxMemo, cxDBEdit, cxCurrencyEdit, cxTextEdit, cxLabel, Vcl.StdCtrls,
  cxImage, System.Actions, Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, System.StrUtils,
  cxButtonEdit, System.UITypes, cxDBLookupComboBox, cxCalendar, Vcl.Menus,
  cxButtons;

type
  TfrmPlanRooms = class(TForm)
    qryPlanInfo: TFDQuery;
    dsPlanInfo: TDataSource;
    qryRooms: TFDQuery;
    dsRooms: TDataSource;
    pnlMain: TPanel;
    pnl: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    edtPlan: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edtPlanName: TcxDBTextEdit;
    JvCaptionPanel2: TJvCaptionPanel;
    grdRooms: TcxGrid;
    tvRooms: TcxGridDBTableView;
    tvRoomsID: TcxGridDBColumn;
    tvRoomsContractAddendumID: TcxGridDBColumn;
    tvRoomsRoomNumber: TcxGridDBColumn;
    tvRoomsRoomName: TcxGridDBColumn;
    tvRoomsRoomTypeID: TcxGridDBColumn;
    tvRoomsRoomType: TcxGridDBColumn;
    tvRoomsRoomLocationID: TcxGridDBColumn;
    tvRoomsLocation: TcxGridDBColumn;
    tvRoomsNotes: TcxGridDBColumn;
    tvRoomsBase: TcxGridDBColumn;
    tvRoomsUpper: TcxGridDBColumn;
    tvRoomsFullHeight: TcxGridDBColumn;
    tvRoomsIsland: TcxGridDBColumn;
    tvRoomsPeninsula: TcxGridDBColumn;
    tvRoomsMisc: TcxGridDBColumn;
    tvRoomsTotal: TcxGridDBColumn;
    tvRoomsAssignedOptions: TcxGridDBColumn;
    tvRoomsAssignOptions: TcxGridDBColumn;
    lvRooms: TcxGridLevel;
    Panel1: TPanel;
    cxDBImage1: TcxDBImage;
    btnAddRoom: TButton;
    cxLabel3: TcxLabel;
    edtContractAddendum: TcxDBTextEdit;
    tvRoomsInstallRoomType: TcxGridDBColumn;
    btnInstallEstimate: TButton;
    procedure FormShow(Sender: TObject);
    procedure tvRoomsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvRoomsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvRoomsStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure btnAddRoomClick(Sender: TObject);
    procedure tvRoomsDblClick(Sender: TObject);
    procedure cxDBImage1DblClick(Sender: TObject);
    procedure tvRoomsAssignOptionsPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
  private
    FProjectID: integer;
    FContractAddendumID: integer;
    FPlanID: integer;
    FUserID: string;
    FPlansContractAddendumID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property PlanID: integer read FPlanID write FPlanID;
    property ContractAddendumID: integer read FContractAddendumID write FContractAddendumID;
    property PlansContractAddendumID: integer read FPlansContractAddendumID write FPlansContractAddendumID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmPlanRooms: TfrmPlanRooms;

implementation

{$R *.dfm}

uses udmProjectPlansAmendments, ufrmPlanRoomDEF, ufrmLargeImage, ufrmAssignOptiontoRooms;

procedure TfrmPlanRooms.btnAddRoomClick(Sender: TObject);
var
  frmPlanRoomDEF: TfrmPlanRoomDEF;
begin
  frmPlanRoomDEF := TfrmPlanRoomDEF.Create(self);
  try
    frmPlanRoomDEF.ProjectID := FProjectID;
    frmPlanRoomDEF.PlanID := FPlanID;
    frmPlanRoomDEF.ContractAddendumID := FContractAddendumID;
    frmPlanRoomDEF.RoomID := 0;
    frmPlanRoomDEF.ShowModal;
  finally
    frmPlanRoomDEF.Release;
    qryRooms.Close;
    qryRooms.ParamByName('PlanID').AsInteger := FPlanID;
    qryRooms.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
    qryRooms.Open();
  end;
end;

procedure TfrmPlanRooms.cxDBImage1DblClick(Sender: TObject);
var
  iRecordID: integer;
  sID: string;
  frmLargeImage: TfrmLargeImage;
begin
  inherited;
  if tvRooms.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvRooms.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvRooms.DataController.GetValue(iRecordID, tvRoomsID.Index));

  frmLargeImage := TfrmLargeImage.Create(Self);
  try
    frmLargeImage.RoomID := StrToIntDef(sID,0);
    frmLargeImage.ShowModal;
  finally
    frmLargeImage.release;
  end;
end;

procedure TfrmPlanRooms.FormShow(Sender: TObject);
begin
  qryPlanInfo.Close;
  qryPlanInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  qryPlanInfo.ParamByName('PlanID').AsInteger := FPlanID;
  qryPlanInfo.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
  qryPlanInfo.Open();

  qryRooms.Close;
  qryRooms.ParamByName('PlanID').AsInteger := FPlanID;
  qryRooms.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
  qryRooms.Open();
end;

procedure TfrmPlanRooms.tvRoomsAssignOptionsPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  iRecordID: integer;
  frmAssignOptiontoRooms: TfrmAssignOptiontoRooms;
  sRoomID : String;
begin
  if tvRooms.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvRooms.Controller.SelectedRecords[0].RecordIndex;
  sRoomID := VarToStr(tvRooms.DataController.GetValue(iRecordID, tvRoomsID.Index));

  frmAssignOptiontoRooms := TfrmAssignOptiontoRooms.Create(self);
  try
    frmAssignOptiontoRooms.ProjectID := FProjectID;
    frmAssignOptiontoRooms.PlanID := FPlanID;
    frmAssignOptiontoRooms.ContractAddendumID := FContractAddendumID;
    frmAssignOptiontoRooms.RoomID := StrToIntDef(sRoomID,0);
    frmAssignOptiontoRooms.ShowModal;
  finally
    frmAssignOptiontoRooms.Release;
  end;
end;

procedure TfrmPlanRooms.tvRoomsCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmPlanRooms.tvRoomsDblClick(Sender: TObject);
var
  iRecordID: integer;
  frmPlanRoomDEF: TfrmPlanRoomDEF;
  sRoomID : String;
begin
  if tvRooms.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvRooms.Controller.SelectedRecords[0].RecordIndex;
  sRoomID := VarToStr(tvRooms.DataController.GetValue(iRecordID, tvRoomsID.Index));

  frmPlanRoomDEF := TfrmPlanRoomDEF.Create(self);
  try
    frmPlanRoomDEF.ProjectID := FProjectID;
    frmPlanRoomDEF.PlanID := FPlanID;
    frmPlanRoomDEF.ContractAddendumID := FContractAddendumID;
    frmPlanRoomDEF.RoomID := StrToIntDef(sRoomID,0);
    frmPlanRoomDEF.ShowModal;
  finally
    frmPlanRoomDEF.Release;
    qryRooms.Close;
    qryRooms.ParamByName('PlanID').AsInteger := FPlanID;
    qryRooms.ParamByName('ContractAddendumID').AsInteger := FContractAddendumID;
    qryRooms.Open();
  end;
end;

procedure TfrmPlanRooms.tvRoomsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvRoomsAssignOptions then AAllow := True;
end;

procedure TfrmPlanRooms.tvRoomsStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  RoomType: TcxCustomGridTableItem;
begin
  RoomType := (Sender as TcxGridDBTableView).GetColumnByFieldName('Location');

  if (RoomType <> nil) then
  begin
     if ContainsText(VarToStr(ARecord.Values[RoomType.Index]),'Main') then aStyle := dmProjectPlansAmendments.styRoomMain;
     if ContainsText(VarToStr(ARecord.Values[RoomType.Index]),'Optional') then aStyle := dmProjectPlansAmendments.styRoomOptional;
     if ContainsText(VarToStr(ARecord.Values[RoomType.Index]),'Structural') then aStyle := dmProjectPlansAmendments.styRoomStructural;
  end;
end;

end.
