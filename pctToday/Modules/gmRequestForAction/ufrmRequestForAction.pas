unit ufrmRequestForAction;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.ImageList, Vcl.ImgList,
  cxImageList, cxVariants, System.DateUtils, cxDateUtils, dxPScxDBEditorLnks,
  dxPSTextLnk, System.Types, cxGridExportLink, JvCreateProcess, cxButtonEdit,
  cxEditRepositoryItems, System.UITypes;

type
  TfrmRequestForAction = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvRequestForAction: TcxGridDBTableView;
    lvRequestForAction: TcxGridLevel;
    grdRequestForAction: TcxGrid;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    SaveDialog1: TSaveDialog;
    tvRequestForActionID: TcxGridDBColumn;
    tvRequestForActionType: TcxGridDBColumn;
    tvRequestForActionJobID: TcxGridDBColumn;
    tvRequestForActionJobNum: TcxGridDBColumn;
    tvRequestForActionPart: TcxGridDBColumn;
    tvRequestForActionContactName: TcxGridDBColumn;
    tvRequestForActionContactEmail: TcxGridDBColumn;
    tvRequestForActionContactPhone: TcxGridDBColumn;
    tvRequestForActionSubmittedBy: TcxGridDBColumn;
    tvRequestForActionSubmittedOn: TcxGridDBColumn;
    tvRequestForActionRoomNumber: TcxGridDBColumn;
    tvRequestForActionCabinetNumber: TcxGridDBColumn;
    tvRequestForActionCauseOfRequest: TcxGridDBColumn;
    tvRequestForActionRequestedLogistics: TcxGridDBColumn;
    tvRequestForActionBillable: TcxGridDBColumn;
    tvRequestForActionObservation: TcxGridDBColumn;
    tvRequestForActionProcessedDate: TcxGridDBColumn;
    tvRequestForActionProcessedBy: TcxGridDBColumn;
    tvRequestForActionJob_Name: TcxGridDBColumn;
    tvRequestForActionJob_Location: TcxGridDBColumn;
    tvRequestForActionBuyer: TcxGridDBColumn;
    tvRequestForActionOwner: TcxGridDBColumn;
    tvRequestForActionContractor: TcxGridDBColumn;
    qryRequests: TFDQuery;
    dsRequests: TDataSource;
    cxEditRepository1: TcxEditRepository;
    btnMC: TcxEditRepositoryButtonItem;
    btnWO: TcxEditRepositoryButtonItem;
    tvRequestForActionProcess: TcxGridDBColumn;
    btnError: TcxEditRepositoryButtonItem;
    tvRequestForActionProcessType: TcxGridDBColumn;
    pmCancel: TPopupMenu;
    CancelRequest1: TMenuItem;
    updCancel: TFDCommand;
    tvRequestForActionCancelReason: TcxGridDBColumn;
    InsMiscCharge: TFDCommand;
    tvRequestForActionMiscChargeID: TcxGridDBColumn;
    FDQuery1: TFDQuery;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvRequestForActionDblClick(Sender: TObject);
    procedure tvRequestForActionEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvRequestForActionCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExportClick(Sender: TObject);
    procedure btnExcelClick(Sender: TObject);
    procedure tvRequestForActionStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvRequestForActionProcessGetProperties(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AProperties: TcxCustomEditProperties);
    procedure btnErrorPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure btnMCPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure btnWOPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure CancelRequest1Click(Sender: TObject);
  private
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRequestForAction: TfrmRequestForAction;

implementation

uses uGasBinder, udmRequestForAction, ufrmRequestForActionDEF, uGridOperations,
  ufrmCancelReason, ufrmRequestWorkOrderDEF, ufrmMiscChargesDEF;

{$R *.dfm}

procedure TfrmRequestForAction.btnErrorPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  ShowMessage('Fix Error');
end;

procedure TfrmRequestForAction.btnExcelClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdRequestForAction, False, True, True, 'xls');
  end;
end;

procedure TfrmRequestForAction.btnExportClick(Sender: TObject);
begin
  inherited;
  SaveDialog1.Filter := 'Excel Files (*.xls)|*.XLS';
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdRequestForAction, False, True, True, 'xls');
  end;
end;

procedure TfrmRequestForAction.btnMCPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  iRecordID, iMiscChargeID: Integer;
  sID, sJobID: String;
  frmMiscChargesDEF: TfrmMiscChargesDEF;
begin
  inherited;
  if tvRequestForAction.Controller.SelectedRecordCount < 1 then exit;

  if (MessageDlg('Create Misc. Charge?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
  begin
    iRecordID := tvRequestForAction.Controller.SelectedRecords[0].RecordIndex;
    sID := VarToStr(tvRequestForAction.DataController.GetValue(iRecordID, tvRequestForActionID.Index));

    FDQuery1.Close;
    FDQuery1.ParamByName('RequestID').AsInteger := StrToIntDef(sID,0);
    FDQuery1.ParamByName('UserID').AsString := gasBinder.UserID;
    FDQuery1.Open();
    iMiscChargeID := FDQuery1.FieldByName('MiscChargeID').AsInteger;
    FDQuery1.Close;


//    InsMiscCharge.ParamByName('RequestID').AsInteger := StrToIntDef(sID,0);
//    InsMiscCharge.ParamByName('UserID').AsString := gasBinder.UserID;
//    InsMiscCharge.Execute();

    if (MessageDlg('Launch Misc. Changes App?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      Screen.Cursor := crHourGlass;
      frmMiscChargesDEF := TfrmMiscChargesDEF.Create(Self);
      try
        frmMiscChargesDEF.ID := iMiscChargeID;
        frmMiscChargesDEF.UserID := gasBinder.UserID;
        frmMiscChargesDEF.ShowModal;
      finally
        frmMiscChargesDEF.Release;
        btnRefreshGrid.Click;
      end;
      Screen.Cursor := crDefault;
    end;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmRequestForAction.btnWOPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  frmRequestWorkOrderDEF: TfrmRequestWorkOrderDEF;
  iWONum, iRecordID: Integer;
  sID: String;
begin
  inherited;
  if tvRequestForAction.Controller.SelectedRecordCount < 1 then exit;

  if (MessageDlg('Create Work Order?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    iRecordID := tvRequestForAction.Controller.SelectedRecords[0].RecordIndex;
    sID := VarToStr(tvRequestForAction.DataController.GetValue(iRecordID, tvRequestForActionID.Index));
    frmRequestWorkOrderDEF := TfrmRequestWorkOrderDEF.Create(Self);
    try
      frmRequestWorkOrderDEF.RequestID := StrToIntDef(sID,0);
      frmRequestWorkOrderDEF.UserID := gasBinder.UserID;
      frmRequestWorkOrderDEF.ShowModal;
    finally
      iWONum := frmRequestWorkOrderDEF.WONum;
      frmRequestWorkOrderDEF.Release;
    end;
  end;
end;

procedure TfrmRequestForAction.CancelRequest1Click(Sender: TObject);
var
  frmCancelReason: TfrmCancelReason;
  iRecordID: Integer;
  sID: String;
begin
  inherited;
  if tvRequestForAction.Controller.SelectedRecordCount < 1 then exit;

  frmCancelReason := TfrmCancelReason.Create(Self);
  try
    frmCancelReason.CancelReason := qryRequests.FieldByName('CancelReason').AsString;
    if frmCancelReason.ShowModal = mrOk then
    begin
      iRecordID := tvRequestForAction.Controller.SelectedRecords[0].RecordIndex;
      sID := VarToStr(tvRequestForAction.DataController.GetValue(iRecordID, tvRequestForActionID.Index));
      updCancel.ParamByName('ID').AsInteger := StrToIntDef(sID,0);
      updCancel.ParamByName('UserID').AsString := gasBinder.UserID;
      updCancel.ParamByName('Reason').AsString := frmCancelReason.CancelReason;
      updCancel.Execute();
    end;
  finally
    frmCancelReason.Release;
    btnRefreshGrid.Click;
  end;
end;

procedure TfrmRequestForAction.FormCreate(Sender: TObject);
begin
  FormRev := '1.0i';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmRequestForAction.FormShow(Sender: TObject);
begin
  inherited;
  try
    tvRequestForAction.DataController.Filter.Root.Clear;
    tvRequestForAction.DataController.Filter.Root.AddItem
          (tvRequestForActionProcessedDate, foEqual, NULL,'Not Process');
  finally
    tvRequestForAction.DataController.Filter.Active := True;
    tvRequestForAction.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvRequestForAction);
  GetData;
end;

procedure TfrmRequestForAction.GetData;
begin
  qryRequests.Close;
  qryRequests.Open();
end;

procedure TfrmRequestForAction.tvRequestForActionCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmRequestForAction.tvRequestForActionDblClick(Sender: TObject);
var
  iRecordID: Integer;
  sID: String;
  frmRequestForActionDEF: TfrmRequestForActionDEF;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  inherited;
  Screen.Cursor := crHourGlass;

  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);
  if HitTest is TcxCustomGridHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvRequestForAction.Controller.SelectedRecords[0].RecordIndex;
      sID := VarToStr(tvRequestForAction.DataController.GetValue(iRecordID, tvRequestForActionID.Index));
      frmRequestForActionDEF := TfrmRequestForActionDEF.Create(Self);
      try
        frmRequestForActionDEF.ID := StrToIntDef(sID,0);
        frmRequestForActionDEF.UserID := gasBinder.UserID;
        frmRequestForActionDEF.ShowModal;
      finally
        frmRequestForActionDEF.Release;
        btnRefreshGrid.Click;
      end;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmRequestForAction.tvRequestForActionEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = tvRequestForActionProcess then AAllow := True;
end;

procedure TfrmRequestForAction.tvRequestForActionProcessGetProperties(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
begin
  inherited;
  if ARecord.Values[tvRequestForActionProcessType.Index] = 'MC' then
    AProperties := btnMC.Properties
  else
  if ARecord.Values[tvRequestForActionProcessType.Index] = 'WO' then
    AProperties := btnWO.Properties
  else
  if ARecord.Values[tvRequestForActionProcessType.Index] = 'Error' then
    AProperties := btnError.Properties;
end;

procedure TfrmRequestForAction.tvRequestForActionStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  JobID: TcxCustomGridTableItem;
begin
  inherited;
  JobID := (Sender as TcxGridDBTableView).GetColumnByFieldName('JobID');

  if (JobID <> nil) and
     (Length(VarToStr(ARecord.Values[JobID.Index])) = 0) then
    aStyle := dmRequestForAction.styRed;
end;

end.


