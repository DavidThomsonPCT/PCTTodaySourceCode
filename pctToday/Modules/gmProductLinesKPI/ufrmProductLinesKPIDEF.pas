unit ufrmProductLinesKPIDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxLabel, cxCurrencyEdit,
  System.UITypes, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxBlobEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid;

type
  TfrmProductLinesKPIDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsKPI: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlKPI: TJvCaptionPanel;
    qryProductLineInfo: TFDQuery;
    dsProductLineInfo: TDataSource;
    pnlRepInfo: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    lblProductLine: TcxDBTextEdit;
    qryProductLineList: TFDQuery;
    dsProductLineList: TDataSource;
    cbProductLine: TcxDBLookupComboBox;
    qryDaysCount: TFDQuery;
    dsDaysCount: TDataSource;
    edtM1Days: TcxDBCurrencyEdit;
    edtM2Days: TcxDBCurrencyEdit;
    edtM3Days: TcxDBCurrencyEdit;
    edtM4Days: TcxDBCurrencyEdit;
    cxLabel2: TcxLabel;
    lblYear: TcxDBTextEdit;
    cbYear: TcxDBLookupComboBox;
    qryYearList: TFDQuery;
    dsYearList: TDataSource;
    Label1: TLabel;
    edtM1Bid: TcxDBCurrencyEdit;
    Label2: TLabel;
    edtM1Sold: TcxDBCurrencyEdit;
    Label3: TLabel;
    edtM1Finalized: TcxDBCurrencyEdit;
    Label4: TLabel;
    edtM1Shipped: TcxDBCurrencyEdit;
    edtM2Bid: TcxDBCurrencyEdit;
    edtM2Sold: TcxDBCurrencyEdit;
    edtM2Finalized: TcxDBCurrencyEdit;
    edtM2Shipped: TcxDBCurrencyEdit;
    edtM3Bid: TcxDBCurrencyEdit;
    edtM3Sold: TcxDBCurrencyEdit;
    edtM3Finalized: TcxDBCurrencyEdit;
    edtM3Shipped: TcxDBCurrencyEdit;
    edtM4Bid: TcxDBCurrencyEdit;
    edtM4Sold: TcxDBCurrencyEdit;
    edtM4Finalized: TcxDBCurrencyEdit;
    edtM4Shipped: TcxDBCurrencyEdit;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    Label5: TLabel;
    pnlHistory: TJvCaptionPanel;
    qryHistory: TFDQuery;
    dsHistory: TDataSource;
    tvHistory: TcxGridDBTableView;
    lvHistory: TcxGridLevel;
    grdHistory: TcxGrid;
    tvHistoryProductLineID: TcxGridDBColumn;
    tvHistoryYear: TcxGridDBColumn;
    tvHistoryProductLine: TcxGridDBColumn;
    tvHistoryLoggedDate: TcxGridDBColumn;
    tvHistoryLoggedBy: TcxGridDBColumn;
    tvHistoryComment: TcxGridDBColumn;
    datKPI: TFDQuery;
    qryAlreadyExists: TFDQuery;
    cxLabel7: TcxLabel;
    cxDBCurrencyEdit1: TcxDBCurrencyEdit;
    cxDBCurrencyEdit2: TcxDBCurrencyEdit;
    cxDBCurrencyEdit3: TcxDBCurrencyEdit;
    cxDBCurrencyEdit4: TcxDBCurrencyEdit;
    cxDBCurrencyEdit5: TcxDBCurrencyEdit;
    cxLabel8: TcxLabel;
    cxDBCurrencyEdit6: TcxDBCurrencyEdit;
    cxDBCurrencyEdit7: TcxDBCurrencyEdit;
    cxDBCurrencyEdit8: TcxDBCurrencyEdit;
    cxDBCurrencyEdit9: TcxDBCurrencyEdit;
    cxDBCurrencyEdit10: TcxDBCurrencyEdit;
    cxLabel9: TcxLabel;
    cxDBCurrencyEdit11: TcxDBCurrencyEdit;
    cxDBCurrencyEdit12: TcxDBCurrencyEdit;
    cxDBCurrencyEdit13: TcxDBCurrencyEdit;
    cxDBCurrencyEdit14: TcxDBCurrencyEdit;
    cxDBCurrencyEdit15: TcxDBCurrencyEdit;
    cxLabel10: TcxLabel;
    cxDBCurrencyEdit16: TcxDBCurrencyEdit;
    cxDBCurrencyEdit17: TcxDBCurrencyEdit;
    cxDBCurrencyEdit18: TcxDBCurrencyEdit;
    cxDBCurrencyEdit19: TcxDBCurrencyEdit;
    cxDBCurrencyEdit20: TcxDBCurrencyEdit;
    cxLabel11: TcxLabel;
    cxDBCurrencyEdit21: TcxDBCurrencyEdit;
    cxDBCurrencyEdit22: TcxDBCurrencyEdit;
    cxDBCurrencyEdit23: TcxDBCurrencyEdit;
    cxDBCurrencyEdit24: TcxDBCurrencyEdit;
    cxDBCurrencyEdit25: TcxDBCurrencyEdit;
    cxLabel12: TcxLabel;
    cxDBCurrencyEdit26: TcxDBCurrencyEdit;
    cxDBCurrencyEdit27: TcxDBCurrencyEdit;
    cxDBCurrencyEdit28: TcxDBCurrencyEdit;
    cxDBCurrencyEdit29: TcxDBCurrencyEdit;
    cxDBCurrencyEdit30: TcxDBCurrencyEdit;
    cxLabel13: TcxLabel;
    cxDBCurrencyEdit31: TcxDBCurrencyEdit;
    cxDBCurrencyEdit32: TcxDBCurrencyEdit;
    cxDBCurrencyEdit33: TcxDBCurrencyEdit;
    cxDBCurrencyEdit34: TcxDBCurrencyEdit;
    cxDBCurrencyEdit35: TcxDBCurrencyEdit;
    cxLabel14: TcxLabel;
    cxDBCurrencyEdit36: TcxDBCurrencyEdit;
    cxDBCurrencyEdit37: TcxDBCurrencyEdit;
    cxDBCurrencyEdit38: TcxDBCurrencyEdit;
    cxDBCurrencyEdit39: TcxDBCurrencyEdit;
    cxDBCurrencyEdit40: TcxDBCurrencyEdit;
    Label6: TLabel;
    edtDesignEngineeringRework: TcxDBCurrencyEdit;
    Label7: TLabel;
    edtSalesRework: TcxDBCurrencyEdit;
    Label8: TLabel;
    edtSalesEngineeringRework: TcxDBCurrencyEdit;
    cxLabel16: TcxLabel;
    edtReworkGoal: TcxDBCurrencyEdit;
    cxLabel17: TcxLabel;
    edtCloseRatioGoal: TcxDBCurrencyEdit;
    cxLabel21: TcxLabel;
    edtMarginGoal: TcxDBCurrencyEdit;
    cxLabel18: TcxLabel;
    edtActiveBids: TcxDBCurrencyEdit;
    cxLabel19: TcxLabel;
    edtActiveSales: TcxDBCurrencyEdit;
    cxLabel20: TcxLabel;
    edtReadyShip: TcxDBCurrencyEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure cbYearPropertiesChange(Sender: TObject);
    procedure qryDaysCountCalcFields(DataSet: TDataSet);
    procedure tvHistoryCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datKPIAfterPost(DataSet: TDataSet);
    procedure datKPIBeforePost(DataSet: TDataSet);
  private
    FUserID: String;
    FYear: integer;
    FProductLineID: integer;
    FCancel: boolean;
    procedure GetKPIData(const aYear, aProductLineID: Integer);
    procedure GetHistoryData(const aYear, aProductLineID: integer);
    function AlreadyExists(const aYear, aProductLineID: integer): boolean;
    { Private declarations }
  public
    { Public declarations }
    property Year: integer read FYear write FYear;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmProductLinesKPIDEF: TfrmProductLinesKPIDEF;

implementation

uses uGasBinder, udmProductLinesKPI, ufrmHistoryComment;

{$R *.dfm}

procedure TfrmProductLinesKPIDEF.acCancelExecute(Sender: TObject);
begin
//  datKPI.Cancel;
  FCancel := True;
  Close;
end;

procedure TfrmProductLinesKPIDEF.acNewExecute(Sender: TObject);
begin
  GetKPIData(0,0);
end;

procedure TfrmProductLinesKPIDEF.acSaveExecute(Sender: TObject);
begin
  if datKPI.State in [dsEdit, dsinsert] then datKPI.Post;
end;

procedure TfrmProductLinesKPIDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datKPI.Active and (datKPI.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

function TfrmProductLinesKPIDEF.AlreadyExists(const aYear,
  aProductLineID: integer): boolean;
begin
  Result := False;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Year').AsInteger := aYear;
  qryAlreadyExists.ParamByName('ProductLineID').AsInteger := aProductLineID;
  qryAlreadyExists.Open();
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('Count').AsInteger <> 0;
  end;
  qryAlreadyExists.Close;
end;

procedure TfrmProductLinesKPIDEF.cbYearPropertiesChange(Sender: TObject);
var
  iYear: integer;
begin
  iYear := StrToInt(cbYear.Text);

  qryDaysCount.Close;
  qryDaysCount.ParamByName('Year').AsInteger := iYear;
  qryDaysCount.Open();
end;

procedure TfrmProductLinesKPIDEF.datKPIAfterPost(DataSet: TDataSet);
begin
  FProductLineID := DataSet.FieldByName('ProductLineID').AsInteger;
  FYear := DataSet.FieldByName('Year').AsInteger;
end;

procedure TfrmProductLinesKPIDEF.datKPIBeforePost(DataSet: TDataSet);
begin
  if ((DataSet.FieldByName('Year').IsNull) or (DataSet.FieldByName('Year').AsInteger = 0)) and
      (DataSet.FieldByName('ProductLineID').IsNull) and
        ((DataSet.FieldByName('BidTotal').IsNull) or (DataSet.FieldByName('BidTotal').AsInteger = 0)) then exit;

  if DataSet.FieldByName('Year').IsNull then
  begin
    MessageDlg('Please Select a Year.', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('ProductLineID').IsNull then
  begin
    MessageDlg('Please Select a ProductLine.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.State in [dsInsert]) and
    (AlreadyExists(DataSet.FieldByName('Year').AsInteger, DataSet.FieldByName('ProductLineID').AsInteger)) then
  begin
    MessageDlg('ProductLine already has KPIs for this Year', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmProductLinesKPIDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if not(FCancel) then
  begin
    if datKPI.State in [dsEdit, dsinsert] then
    begin
      if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then datKPI.Post;
    end;
  end;
end;

procedure TfrmProductLinesKPIDEF.FormShow(Sender: TObject);
begin
  cbProductLine.Left := lblProductLine.Left;
  cbProductLine.Top := lblProductLine.Top;

  cbYear.Left := lblYear.Left;
  cbYear.Top := lblYear.Top;

  qryProductLineInfo.Close;
  qryProductLineInfo.ParamByName('ProductLineID').AsInteger := FProductLineID;
  qryProductLineInfo.Open();

  qryProductLineList.Close;
  qryProductLineList.Open();

  qryDaysCount.Close;
  qryDaysCount.ParamByName('Year').AsInteger := FYear;
  qryDaysCount.Open();

  qryYearList.Close;
  qryYearList.Open();

  GetKPIData(FYear, FProductLineID);
  GetHistoryData(FYear, FProductLineID);
end;

procedure TfrmProductLinesKPIDEF.GetHistoryData(const aYear, aProductLineID: integer);
begin
  qryHistory.Close;
  qryHistory.ParamByName('Year').AsInteger := aYear;
  qryHistory.ParamByName('ProductLineID').AsInteger := aProductLineID;
  qryHistory.Open();
end;

procedure TfrmProductLinesKPIDEF.GetKPIData(const aYear, aProductLineID: integer);
begin
  datKPI.Close;
  datKPI.ParamByName('Year').AsInteger := aYear;
  datKPI.ParamByName('ProductLineID').AsInteger := aProductLineID;
  datKPI.Open;

  lblProductLine.Visible := datKPI.RecordCount = 1;
  cbProductLine.Visible := not(lblProductLine.Visible);
  lblYear.Visible := lblProductLine.Visible;
  cbYear.Visible := cbProductLine.Visible;
end;

procedure TfrmProductLinesKPIDEF.qryDaysCountCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('TotalDays').AsInteger :=
    DataSet.FieldByName('1').AsInteger+
     DataSet.FieldByName('2').AsInteger+
      DataSet.FieldByName('3').AsInteger+
       DataSet.FieldByName('4').AsInteger;
end;

procedure TfrmProductLinesKPIDEF.tvHistoryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmProductLinesKPIDEF.tvHistoryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.



