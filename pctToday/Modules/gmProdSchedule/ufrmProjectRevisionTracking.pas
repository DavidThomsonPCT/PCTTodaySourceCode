unit ufrmProjectRevisionTracking;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  Vcl.ExtCtrls, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxDropDownEdit, cxDBEdit, cxMaskEdit, cxCalendar, cxTextEdit, cxLabel,
  Vcl.StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Vcl.ToolWin,
  Vcl.ComCtrls, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxCurrencyEdit, cxMemo, PCTCollapseAll,
  PCTExpandAll;

type
  TfrmProjectRevisionTracking = class(TForm)
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    pnlJobInfo: TJvCaptionPanel;
    Label4: TLabel;
    Label20: TLabel;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblContractor: TcxLabel;
    edtContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    cxLabel1: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    edNumUnits: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edNumPlans: TcxDBTextEdit;
    edNumModels: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    dbModelHome: TcxDBDateEdit;
    cxLabel7: TcxLabel;
    cxLabel11: TcxLabel;
    edHomeRange: TcxDBTextEdit;
    cxLabel12: TcxLabel;
    edSalesRange: TcxDBTextEdit;
    cbProdSalesInitial: TcxDBComboBox;
    cxLabel14: TcxLabel;
    edtArchitect: TcxDBTextEdit;
    edtDesigner: TcxDBTextEdit;
    cxLabel40: TcxLabel;
    pnlToolBar: TPanel;
    pnlProductLine: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnNew: TToolButton;
    ToolButton1: TToolButton;
    pnlTracking: TJvCaptionPanel;
    tvTracking: TcxGridDBTableView;
    lvTracking: TcxGridLevel;
    grdTracking: TcxGrid;
    qryTracking: TADODataSet;
    dsTracking: TDataSource;
    tvTrackingJobID: TcxGridDBColumn;
    tvTrackingProductLineID: TcxGridDBColumn;
    tvTrackingProductLine: TcxGridDBColumn;
    tvTrackingCategoryID: TcxGridDBColumn;
    tvTrackingCategoryName: TcxGridDBColumn;
    tvTrackingSequence: TcxGridDBColumn;
    tvTrackingRevision: TcxGridDBColumn;
    tvTrackingRevisionStatus: TcxGridDBColumn;
    tvTrackingLoggedBy: TcxGridDBColumn;
    tvTrackingLoggedDate: TcxGridDBColumn;
    tvTrackingRevisionChanges: TcxGridDBColumn;
    tvTrackingAppliedToo: TcxGridDBColumn;
    tvTrackingKeyID: TcxGridDBColumn;
    tvTrackingSortedCategoryName: TcxGridDBColumn;
    btnExpand: TPCTExpandAll;
    btnCollapse: TPCTCollapseAll;
    edtStage: TcxDBTextEdit;
    edtProjectName: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure tvTrackingDblClick(Sender: TObject);
    procedure tvTrackingEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvTrackingCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure qryTrackingAfterOpen(DataSet: TDataSet);
  private
    FUserID: string;
    FProductLineID: integer;
    FJobID: integer;
    FCabinets, FSolidSurface, FTile, FWood, FCarpet, FWindow, FAppliance, FDesign: boolean;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmProjectRevisionTracking: TfrmProjectRevisionTracking;

implementation

{$R *.dfm}

uses udmProdSchedule, ugasBinder, ufrmRevisionTrackingDEF;

procedure TfrmProjectRevisionTracking.btnNewClick(Sender: TObject);
var
  frmRevisionTrackingDEF : TfrmRevisionTrackingDEF;
begin
  Screen.Cursor := crSQLWait;
  frmRevisionTrackingDEF := TfrmRevisionTrackingDEF.Create(Self);
  try
    frmRevisionTrackingDEF.JobID := FJobID;
    frmRevisionTrackingDEF.ProductLineID := FProductLineID;
    frmRevisionTrackingDEF.CategoryID := 0;
    frmRevisionTrackingDEF.Revision := 0;
    frmRevisionTrackingDEF.UserID := FUserID;
    frmRevisionTrackingDEF.ShowModal;
  finally
    frmRevisionTrackingDEF.Release;
    qryTracking.Close;
    qryTracking.Open;

  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProjectRevisionTracking.FormShow(Sender: TObject);
begin
  FCabinets := FProductLineID = 1;
  FAppliance := FProductLineID = 2;
  FSolidSurface := FProductLineID = 3;
  FTile := FProductLineID = 5;
  FWood := FProductLineID = 6;
  FCarpet := FProductLineID = 7;
  FWindow := FProductLineID = 8;
  FDesign := FProductLineID = 9;

  if FCabinets then
  begin
    pnlProductLine.Caption := 'Cabinets';
    pnlProductLine.Color := gasBinder.styCabinets.Color;
  end
  else
  if FAppliance then
  begin
    pnlProductLine.Caption := 'Appliance';
    pnlProductLine.Color := gasBinder.styAppliance.Color;
  end
  else
  if FSolidSurface then
  begin
    pnlProductLine.Caption := 'Solid Surface';
    pnlProductLine.Color := gasBinder.stySolidSurface.Color;
  end
  else
  if FTile then
  begin
    pnlProductLine.Caption := 'Tile';
    pnlProductLine.Color := gasBinder.styTile.Color;
  end
  else
  if FWood then
  begin
    pnlProductLine.Caption := 'Wood';
    pnlProductLine.Color := gasBinder.styWood.Color;
  end
  else
  if FCarpet then
  begin
    pnlProductLine.Caption := 'Carpet';
    pnlProductLine.Color := gasBinder.styCarpet.Color;
  end
  else
  if FWindow then
  begin
    pnlProductLine.Caption := 'Window Covering';
    pnlProductLine.Color := gasBinder.styWindow.Color;
  end
  else
  if FDesign then
  begin
    pnlProductLine.Caption := 'Design Services';
    pnlProductLine.Color := gasBinder.styDesign.Color;
  end;

  with tvTracking.DataController.Filter do
  begin
    Clear;
    tvTracking.DataController.Filter.AddItem(Root,tvTrackingProductLine, foEqual, pnlProductLine.Caption,pnlProductLine.Caption);
    Active := True;
  end;

  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  qryTracking.Close;
  qryTracking.Parameters.ParamByName('JobID').Value := FJobID;
  qryTracking.Open;
end;

procedure TfrmProjectRevisionTracking.qryTrackingAfterOpen(DataSet: TDataSet);
begin
  tvTracking.DataController.Groups.FullExpand;
end;

procedure TfrmProjectRevisionTracking.tvTrackingCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProjectRevisionTracking.tvTrackingDblClick(Sender: TObject);
var
  iRecordID, iJobID, iProductLineID, iCategoryID, iRevision: Integer;
  frmRevisionTrackingDEF : TfrmRevisionTrackingDEF;
begin
  if tvTracking.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvTracking.Controller.SelectedRecords[0].RecordIndex;
  iJobID := StrToIntDef(VarToStr(tvTracking.DataController.GetValue(iRecordID, tvTrackingJobID.Index)),0);
  iProductLineID := StrToIntDef(VarToStr(tvTracking.DataController.GetValue(iRecordID, tvTrackingProductLineID.Index)),0);
  iCategoryID := StrToIntDef(VarToStr(tvTracking.DataController.GetValue(iRecordID, tvTrackingCategoryID.Index)),0);
  iRevision := StrToIntDef(VarToStr(tvTracking.DataController.GetValue(iRecordID, tvTrackingRevision.Index)),0);

  frmRevisionTrackingDEF := TfrmRevisionTrackingDEF.Create(Self);
  try
    frmRevisionTrackingDEF.JobID := iJobID;
    frmRevisionTrackingDEF.ProductLineID := iProductLineID;
    frmRevisionTrackingDEF.CategoryID := iCategoryID;
    frmRevisionTrackingDEF.Revision := iRevision;
    frmRevisionTrackingDEF.UserID := FUserID;
    frmRevisionTrackingDEF.ShowModal;
  finally
    frmRevisionTrackingDEF.Release;
    qryTracking.Close;
    qryTracking.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmProjectRevisionTracking.tvTrackingEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.

