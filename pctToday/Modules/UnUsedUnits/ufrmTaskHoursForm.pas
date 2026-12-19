unit ufrmTaskHoursForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxDBEdit, cxLabel, cxControls, cxContainer,
  cxEdit, cxTextEdit, JvExExtCtrls, JvExtComponent, JvCaptionPanel, ToolWin,
  cxGraphics, cxImageComboBox, cxCurrencyEdit, cxStyles, dxSkinscxPCPainter,
  cxCustomData, cxFilter, cxData, cxDataStorage, DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk,
  dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon, Data.Win.ADODB,
  Vcl.AppEvnts, System.Actions, Vcl.ActnList;

type
  TfrmTaskHoursForm = class(TForm)
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    edContractor: TcxDBTextEdit;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    edPart: TcxDBTextEdit;
    lblSalesRep: TcxLabel;
    lblContractor: TcxLabel;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    edSalesRep: TcxDBTextEdit;
    lblPlannedShipDate: TcxLabel;
    edPlannedShipDate: TcxDBDateEdit;
    lblPlannedInstallDate: TcxLabel;
    edPlannedInstallDate: TcxDBDateEdit;
    pnlOS: TJvCaptionPanel;
    lblOSMaterialCost: TcxLabel;
    edTrim: TcxDBCurrencyEdit;
    lblOSShopLaborCost: TcxLabel;
    edScribeFitHours: TcxDBCurrencyEdit;
    lblOSFinishCost: TcxLabel;
    edWoodTopHours: TcxDBCurrencyEdit;
    lblOSDeliveryCost: TcxLabel;
    edMiscTaskHours: TcxDBCurrencyEdit;
    lblOSInstallCost: TcxLabel;
    ed2ndInstallHours: TcxDBCurrencyEdit;
    lblOSSubTotal: TcxLabel;
    edTotalInstallHours: TcxDBCurrencyEdit;
    cbEnvironment: TcxDBComboBox;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    edConst: TcxDBCurrencyEdit;
    cxLabel3: TcxLabel;
    edTUD: TcxDBCurrencyEdit;
    cxLabel4: TcxLabel;
    edTotalServices: TcxDBCurrencyEdit;
    edConstructionType: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    cbLoggedInDate: TcxDBDateEdit;
    Logged_In_Date: TcxLabel;
    edLoggedInBy: TcxDBTextEdit;
    JvCaptionPanel1: TJvCaptionPanel;
    ToolBar2: TToolBar;
    ToolButton3: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton6: TToolButton;
    grdInstallHours: TcxGrid;
    tvInstallHours: TcxGridDBTableView;
    tvInstallHoursID: TcxGridDBColumn;
    tvInstallHoursJobNum: TcxGridDBColumn;
    tvInstallHoursPart: TcxGridDBColumn;
    tvInstallHoursTrainee: TcxGridDBColumn;
    tvInstallHoursTaskName: TcxGridDBColumn;
    tvInstallHoursHours: TcxGridDBColumn;
    tvInstallHoursDate: TcxGridDBColumn;
    gvExceptions: TcxGridDBTableView;
    gvExceptionsID: TcxGridDBColumn;
    gvExceptionsEmpDepartment: TcxGridDBColumn;
    gvExceptionsTrainee: TcxGridDBColumn;
    gvExceptionsPosition: TcxGridDBColumn;
    gvExceptionsTrainingDate: TcxGridDBColumn;
    gvExceptionsTotalHours: TcxGridDBColumn;
    lvInstallHours: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    qryJobInfo: TADODataSet;
    datTaskHours: TADODataSet;
    qryInstallHours: TADODataSet;
    dsJobInfo: TDataSource;
    dsTaskHours: TDataSource;
    dsInstallHours: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    procedure FormShow(Sender: TObject);
    procedure tvInstallHoursCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datTaskHoursNewRecord(DataSet: TDataSet);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edConstExit(Sender: TObject);
    procedure ed2ndInstallHoursExit(Sender: TObject);
  private
    FJobID: integer;
    FUserID: string;
    procedure SetJobID(const Value: integer);
    procedure SetUserID(const Value: string);
    { Private declarations }
  public
    { Public declarations }
    sJobID : string;
    property JobID: integer read FJobID write SetJobID;
    property UserID: string read FUserID write SetUserID;
  end;

var
  frmTaskHoursForm: TfrmTaskHoursForm;

implementation

uses uGasBinder, udmInstallSchedule;

{$R *.dfm}

procedure TfrmTaskHoursForm.acCancelExecute(Sender: TObject);
begin
  datTaskHours.Cancel;
  datTaskHours.Close;
  datTaskHours.Parameters.ParamByName('JobID').Value := FJobID;
  datTaskHours.Open;
end;

procedure TfrmTaskHoursForm.acSaveExecute(Sender: TObject);
begin
  if datTaskHours.State in [dsInsert, dsEdit] then datTaskHours.Post;
  datTaskHours.Close;
  datTaskHours.Parameters.ParamByName('JobID').Value := FJobID;
  datTaskHours.Open;
end;

procedure TfrmTaskHoursForm.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := (datTaskHours.Active) and (datTaskHours.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmTaskHoursForm.datTaskHoursNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('Logged_In_By').AsString := FUserID;
  DataSet.FieldByName('Logged_In_Date').AsDateTime := Now;
end;

procedure TfrmTaskHoursForm.ed2ndInstallHoursExit(Sender: TObject);
begin
  edTotalServices.Value := ed2ndInstallHours.Value + edTUD.Value;
end;

procedure TfrmTaskHoursForm.edConstExit(Sender: TObject);
begin
  edTotalInstallHours.Value :=
    edConst.Value + edTrim.Value + edScribeFitHours.Value +
      edWoodTopHours.Value + edMiscTaskHours.Value;
end;

procedure TfrmTaskHoursForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datTaskHours.State in [dsInsert, dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
     datTaskHours.Post
    else
     datTaskHours.Cancel;
  end;
  inherited;
end;

procedure TfrmTaskHoursForm.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  qryInstallHours.Close;
  qryInstallHours.Parameters.ParamByName('JobNum').Value := qryJobInfo.FieldByName('JobNum').AsInteger;
  qryInstallHours.Open;

  datTaskHours.Close;
  datTaskHours.Parameters.ParamByName('JobID').Value := FJobID;
  datTaskHours.Open;

  with tvInstallHours.DataController.Filter do
  begin
    Root.Clear;
    Root.BoolOperatorKind := fboAND;
    Root.AddItem(tvInstallHoursTaskName, foEqual, 'Install', 'Install');
    Active := True;
  end;
  PCTExpandAll1.Click;
end;

procedure TfrmTaskHoursForm.tvInstallHoursCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmTaskHoursForm.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmTaskHoursForm.SetUserID(const Value: string);
begin
  FUserID := Value;
end;

end.
