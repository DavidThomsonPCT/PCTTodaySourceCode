unit ufrmJobAudits;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  Data.Win.ADODB, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  PCTResetGrid, PCTRefreshButton, PCTExpandAll, PCTCollapseAll, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.ExtCtrls, cxCurrencyEdit, cxTextEdit, System.StrUtils,
  Vcl.Menus, Vcl.StdCtrls, cxButtons, cxCalendar, cxCheckBox;

type
  TfrmJobAudits = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    ToolButton2: TToolButton;
    btnExportExcel: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton1: TToolButton;
    ToolButton6: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    tvLotsStatus: TcxGridDBTableView;
    lvLotsStatus: TcxGridLevel;
    grdAudits: TcxGrid;
    qryLotsStatus: TADODataSet;
    dsLotsStatus: TDataSource;
    tvLotsStatusJobID: TcxGridDBColumn;
    tvLotsStatusJobNum: TcxGridDBColumn;
    tvLotsStatusPart: TcxGridDBColumn;
    tvLotsStatusBuilder: TcxGridDBColumn;
    tvLotsStatusProjectName: TcxGridDBColumn;
    tvLotsStatusOrderProcessingPM: TcxGridDBColumn;
    tvLotsStatusFinalizedStage: TcxGridDBColumn;
    tvLotsStatusMissing: TcxGridDBColumn;
    qryGetUserFirstName: TADODataSet;
    lvFinalized: TcxGridLevel;
    tvFinalized: TcxGridDBTableView;
    lvDelivery: TcxGridLevel;
    tvDelivery: TcxGridDBTableView;
    lvSelections: TcxGridLevel;
    tvSelections: TcxGridDBTableView;
    qryFinalized: TADODataSet;
    dsFinalized: TDataSource;
    tvFinalizedJobID: TcxGridDBColumn;
    tvFinalizedJobNum: TcxGridDBColumn;
    tvFinalizedPart: TcxGridDBColumn;
    tvFinalizedBuilder: TcxGridDBColumn;
    tvFinalizedProjectName: TcxGridDBColumn;
    tvFinalizedOrderProcessingPM: TcxGridDBColumn;
    tvFinalizedFinalizedStage: TcxGridDBColumn;
    tvFinalizedMissing: TcxGridDBColumn;
    qryDelivery: TADODataSet;
    dsDelivery: TDataSource;
    tvDeliveryJobID: TcxGridDBColumn;
    tvDeliveryJobNum: TcxGridDBColumn;
    tvDeliveryPart: TcxGridDBColumn;
    tvDeliveryBuilder: TcxGridDBColumn;
    tvDeliveryProjectName: TcxGridDBColumn;
    tvDeliveryOrderProcessingPM: TcxGridDBColumn;
    tvDeliveryFinalizedStage: TcxGridDBColumn;
    tvDeliveryMissing: TcxGridDBColumn;
    qrySelections: TADODataSet;
    dsSelections: TDataSource;
    tvSelectionsJobID: TcxGridDBColumn;
    tvSelectionsJobNum: TcxGridDBColumn;
    tvSelectionsPart: TcxGridDBColumn;
    tvSelectionsBuilder: TcxGridDBColumn;
    tvSelectionsProjectName: TcxGridDBColumn;
    tvSelectionsOrderProcessingPM: TcxGridDBColumn;
    tvSelectionsFinalizedStage: TcxGridDBColumn;
    tvSelectionsMissing: TcxGridDBColumn;
    cxButton1: TcxButton;
    tvLotsStatusReleaseDate: TcxGridDBColumn;
    tvLotsStatusBuyerNotificationDate: TcxGridDBColumn;
    tvLotsStatusSelectionCompleteDate: TcxGridDBColumn;
    tvLotsStatusGreenFolderCompleteDate: TcxGridDBColumn;
    tvLotsStatusCustomerCuttOffDate: TcxGridDBColumn;
    tvFinalizedReleaseDate: TcxGridDBColumn;
    tvFinalizedBuyerNotificationDate: TcxGridDBColumn;
    tvFinalizedSelectionCompleteDate: TcxGridDBColumn;
    tvFinalizedGreenFolderCompleteDate: TcxGridDBColumn;
    tvFinalizedCustomerCuttOffDate: TcxGridDBColumn;
    tvDeliveryReleaseDate: TcxGridDBColumn;
    tvDeliveryBuyerNotificationDate: TcxGridDBColumn;
    tvDeliverySelectionCompleteDate: TcxGridDBColumn;
    tvDeliveryGreenFolderCompleteDate: TcxGridDBColumn;
    tvDeliveryCustomerCuttOffDate: TcxGridDBColumn;
    tvSelectionsReleaseDate: TcxGridDBColumn;
    tvSelectionsBuyerNotificationDate: TcxGridDBColumn;
    tvSelectionsSelectionCompleteDate: TcxGridDBColumn;
    tvSelectionsGreenFolderCompleteDate: TcxGridDBColumn;
    tvSelectionsCustomerCuttOffDate: TcxGridDBColumn;
    lvAll: TcxGridLevel;
    tvAll: TcxGridDBTableView;
    qryAll: TADODataSet;
    dsAll: TDataSource;
    tvAllJobID: TcxGridDBColumn;
    tvAllJobNum: TcxGridDBColumn;
    tvAllPart: TcxGridDBColumn;
    tvAllBuilder: TcxGridDBColumn;
    tvAllProjectName: TcxGridDBColumn;
    tvAllOrderProcessingPM: TcxGridDBColumn;
    tvAllPCTDesigner: TcxGridDBColumn;
    tvAllFinalizedStage: TcxGridDBColumn;
    tvAllMissing: TcxGridDBColumn;
    tvAllReleaseDate: TcxGridDBColumn;
    tvAllBuyerNotificationDate: TcxGridDBColumn;
    tvAllSelectionCompleteDate: TcxGridDBColumn;
    tvAllGreenFolderCompleteDate: TcxGridDBColumn;
    tvAllCustomerCutOffDate: TcxGridDBColumn;
    tvAllSelectionsMeetingNeeded: TcxGridDBColumn;
    tvAllAuditType: TcxGridDBColumn;
    tvSelectionsConstructionCutOffDate: TcxGridDBColumn;
    tvAllConstructionCutOffDate: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvLotsStatusCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvLotsStatusEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure cxButton1Click(Sender: TObject);
  private
    FUserID: String;
    FAuditType: String;
    function GetUserFirstName(const aUserID: String): String;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
    property AuditType: String read FAuditType write FAuditType;
  end;

var
  frmJobAudits: TfrmJobAudits;

implementation

{$R *.dfm}

uses udmProdSchedule, ufrmAuditedFields, uGridOperations;

procedure TfrmJobAudits.cxButton1Click(Sender: TObject);
var
  frmAuditedFields: TfrmAuditedFields;
begin
  frmAuditedFields := TfrmAuditedFields.Create(Self);
  try
    frmAuditedFields.AuditTab := FAuditType;
    frmAuditedFields.ShowModal;
  finally
    frmAuditedFields.Release;
  end;
end;

procedure TfrmJobAudits.FormShow(Sender: TObject);
var
  fFilter : TcxFilterCriteriaItemList;
begin

  if FUserID = 'KrystenR' then
  begin
    begin
      with tvAll.DataController.Filter do
      begin
        Clear;
        Root.BoolOperatorKind := fboAND;
        Root.AddItem(tvAllOrderProcessingPM, foEqual, 'Krysten', 'Krysten');
        fFilter := Root.AddItemList(fboOR);
        fFilter.AddItem(tvAllAuditType, foEqual, FAuditType, FAuditType);
        Active := True;
      end;
    end;
  end
  else
  if FUserID = 'PaolaC' then
  begin
    begin
      with tvAll.DataController.Filter do
      begin
        Clear;
        Root.BoolOperatorKind := fboAND;
        Root.AddItem(tvAllOrderProcessingPM, foEqual, 'Paola', 'Paola');
        fFilter := Root.AddItemList(fboOR);
        fFilter.AddItem(tvAllAuditType, foEqual, FAuditType, FAuditType);
        Active := True;
      end;
    end;
  end
  else
  if FUserID = 'AshleaD' then
  begin
    begin
      with tvAll.DataController.Filter do
      begin
        Clear;
        Root.BoolOperatorKind := fboAND;
        Root.AddItem(tvAllOrderProcessingPM, foEqual, 'Ashlea', 'Ashlea');
        fFilter := Root.AddItemList(fboOR);
        fFilter.AddItem(tvAllAuditType, foEqual, FAuditType, FAuditType);
        Active := True;
      end;
    end;
  end
  else
  if FUserID = 'KristinA' then
  begin
    begin
      with tvAll.DataController.Filter do
      begin
        Clear;
        Root.BoolOperatorKind := fboAND;
        Root.AddItem(tvAllPCTDesigner, foEqual, 'Kristin', 'Kristin');
        Root.AddItem(tvAllAuditType, foEqual, FAuditType, FAuditType);
        Active := True;
      end;
    end;
  end
  else
  if FUserID = 'CarolinaM' then
  begin
    begin
      with tvAll.DataController.Filter do
      begin
        Clear;
        Root.BoolOperatorKind := fboAND;
        Root.AddItem(tvAllPCTDesigner, foEqual, 'Carolina', 'Carolina');
        Root.AddItem(tvAllAuditType, foEqual, FAuditType, FAuditType);
        Active := True;
      end;
    end;
  end
  else
  if FUserID = 'MichelleW' then
  begin
    begin
      with tvAll.DataController.Filter do
      begin
        Clear;
        Root.BoolOperatorKind := fboAND;
        Root.AddItem(tvAllAuditType, foEqual, FAuditType, FAuditType);
        Active := True;
      end;
    end;
  end
  else
  if FUserID = 'NoreenW' then
  begin
    begin
      with tvAll.DataController.Filter do
      begin
        Clear;
        Root.BoolOperatorKind := fboAnd;
        Root.AddItem(tvAllAuditType, foEqual, FAuditType, FAuditType);
        Active := True;
      end;
    end;
  end
  else
  if FUserID = 'Thomas' then
  begin
    begin
      with tvAll.DataController.Filter do
      begin
        Clear;
        Root.BoolOperatorKind := fboAND;
        Root.AddItem(tvAllAuditType, foEqual, FAuditType, FAuditType);
        Active := True;
      end;
    end;
  end
  else
  begin
    with tvAll.DataController.Filter do
    begin
      Clear;
      Root.BoolOperatorKind := fboAND;
      Root.AddItem(tvAllAuditType, foEqual, FAuditType, FAuditType);
      Active := True;
    end;
  end;

//  qryLotsStatus.Close;
//  qryLotsStatus.Open;
//
//  qryFinalized.Close;
//  qryFinalized.Open;
//
//  qryDelivery.Close;
//  qryDelivery.Open;
//
//  qrySelections.Close;
//  qrySelections.Open;
//
  SaveGridtoRegistry(tvAll);
  qryAll.Close;
  qryAll.Open;
end;

function TfrmJobAudits.GetUserFirstName(const aUserID: String): String;
begin
  Result := '';
  qryGetUserFirstName.Close;
  qryGetUserFirstName.Parameters.ParamByName('UserID').Value := aUserID;
  qryGetUserFirstName.Open;
  if qryGetUserFirstName.RecordCount = 1  then
    Result := qryGetUserFirstName.FieldByName('PreferredFirstName').AsString;
  qryGetUserFirstName.Close;
end;

procedure TfrmJobAudits.tvLotsStatusCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmJobAudits.tvLotsStatusEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
