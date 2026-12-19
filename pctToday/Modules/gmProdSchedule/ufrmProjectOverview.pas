unit ufrmProjectOverview;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, System.Actions, Vcl.ActnList, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxDBEdit, cxLabel, Data.DB, Data.Win.ADODB, Vcl.ComCtrls,
  Vcl.ToolWin, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxCalendar, cxCurrencyEdit, cxCheckBox, Vcl.StdCtrls,
  PCTPrint, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPSContainerLnk,
  cxClasses, dxPScxDBEditorLnks, dxPSTextLnk, cxMemo, cxStyles, cxDBData,
  cxGridLevel, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxImageComboBox;

type
  TfrmProjectOverview = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    qryProjectInfo: TADODataSet;
    datOverview: TADODataSet;
    dsProjectInfo: TDataSource;
    dsOverview: TDataSource;
    cxLabel1: TcxLabel;
    edtContractor: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edtJob_Name: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    edtJob_Location: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    qryProjectTypes: TADODataSet;
    dsProjectTypes: TDataSource;
    cbProjectTypeID: TcxDBLookupComboBox;
    cxLabel6: TcxLabel;
    edtFoundationStartDate: TcxDBDateEdit;
    qryUpgradesProgram: TADODataSet;
    dsUpgradesProgram: TDataSource;
    cxLabel8: TcxLabel;
    edtNumberOfUnits: TcxDBCurrencyEdit;
    cxLabel9: TcxLabel;
    edtNumOfPlans: TcxDBCurrencyEdit;
    cxLabel10: TcxLabel;
    edtNumOfModels: TcxDBCurrencyEdit;
    cxLabel12: TcxLabel;
    edtModelHomeStart: TcxDBDateEdit;
    cxLabel13: TcxLabel;
    PCTPrint1: TPCTPrint;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    cxLabel14: TcxLabel;
    edtNumOfBMRs: TcxDBCurrencyEdit;
    edtSalesPriceRangeFrom: TcxDBCurrencyEdit;
    edtSalesPriceRangeTo: TcxDBCurrencyEdit;
    datProjectCompetitors: TADODataSet;
    dsProjectCompetitors: TDataSource;
    qryCompetitorList: TADODataSet;
    dsCompetitorList: TDataSource;
    grdCompetitor: TcxGrid;
    tvCompetitor: TcxGridDBTableView;
    tvCompetitorProjectID: TcxGridDBColumn;
    tvCompetitorCompetitorID: TcxGridDBColumn;
    lvCompetitor: TcxGridLevel;
    qryMerchs: TADODataSet;
    dsMerchs: TDataSource;
    tvCompetitorBidAmount: TcxGridDBColumn;
    JvCaptionPanel3: TJvCaptionPanel;
    edtAverageHomeSqFt: TcxDBCurrencyEdit;
    cxLabel16: TcxLabel;
    cxLabel17: TcxLabel;
    edtAverageHomeSqFtPrice: TcxDBCurrencyEdit;
    cxLabel5: TcxLabel;
    cbOCIPDeduction: TcxDBImageComboBox;
    cxLabel15: TcxLabel;
    edtBuildersMarkUp: TcxDBCurrencyEdit;
    cxLabel7: TcxLabel;
    cbUpgradesProgramID: TcxDBLookupComboBox;
    cxLabel11: TcxLabel;
    cbMerchOpportunitiesID: TcxDBLookupComboBox;
    cxLabel18: TcxLabel;
    cbApplianceSpec: TcxDBComboBox;
    cxLabel19: TcxLabel;
    edtViabilityScore: TcxDBCurrencyEdit;
    cxLabel20: TcxLabel;
    mProjectNotes: TcxDBMemo;
    GroupBox1: TGroupBox;
    ckApps: TcxDBCheckBox;
    ckSS: TcxDBCheckBox;
    ckTL: TcxDBCheckBox;
    ckWD: TcxDBCheckBox;
    ckCP: TcxDBCheckBox;
    ckDS: TcxDBCheckBox;
    ckCabs: TcxDBCheckBox;
    cxLabel21: TcxLabel;
    edtEstimatedProjectValue: TcxDBCurrencyEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datOverviewCalcFields(DataSet: TDataSet);
    procedure datProjectCompetitorsNewRecord(DataSet: TDataSet);
  private
    FJobID: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
  end;

var
  frmProjectOverview: TfrmProjectOverview;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmProjectOverview.acCancelExecute(Sender: TObject);
begin
  datOverview.Cancel;
  datProjectCompetitors.Cancel;
end;

procedure TfrmProjectOverview.acSaveExecute(Sender: TObject);
begin
  if datOverview.State in dsEditModes then datOverview.Post;
  if datProjectCompetitors.State in dsEditModes then datProjectCompetitors.Post;
end;

procedure TfrmProjectOverview.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datOverview.Active and (datOverview.State in dsEditModes)) or
     (datProjectCompetitors.Active and (datProjectCompetitors.State in dsEditModes));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProjectOverview.datOverviewCalcFields(DataSet: TDataSet);
begin
  if (DataSet.FieldByName('HomeSqFtRangeFrom').AsFloat = 0) or (DataSet.FieldByName('HomeSqFtRangeTo').AsFloat = 0) then exit;

  DataSet.FieldByName('AverageHomeSqft').AsFloat :=
    ((DataSet.FieldByName('SalesPriceRangeFrom').AsFloat / DataSet.FieldByName('HomeSqFtRangeFrom').AsFloat) +
      (DataSet.FieldByName('SalesPriceRangeTo').AsFloat / DataSet.FieldByName('HomeSqFtRangeTo').AsFloat)) / 2;
end;

procedure TfrmProjectOverview.datProjectCompetitorsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := qryProjectInfo.FieldByName('ProjectID').AsInteger;
end;

procedure TfrmProjectOverview.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datOverview.State in dsEditModes) or ((datProjectCompetitors.State in dsEditModes)) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datOverview.State in dsEditModes then datOverview.Post;
      if datProjectCompetitors.State in dsEditModes then datOverview.Post;
    end
    else
    begin
      datOverview.Cancel;
      datProjectCompetitors.Cancel;
    end;
  end;
end;

procedure TfrmProjectOverview.FormShow(Sender: TObject);
begin
  qryProjectTypes.Close;
  qryProjectTypes.Open;

  qryUpgradesProgram.Close;
  qryUpgradesProgram.Open;

  qryProjectInfo.Close;
  qryProjectInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryProjectInfo.Open;

  datOverview.Close;
  datOverview.Parameters.ParamByName('JobID').Value := FJobID;
  datOverview.Open;

  qryCompetitorList.Close;
  qryCompetitorList.Open;

  qryMerchs.Close;
  qryMerchs.Open;

  datProjectCompetitors.Close;
  datProjectCompetitors.Parameters.ParamByName('ProjectID').Value := qryProjectInfo.FieldByName('ProjectID').AsInteger;
  datProjectCompetitors.Open;
end;

end.
