unit ufrmSalesRepKPIDEF;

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
  TfrmSalesRepKPIDEF = class(TForm)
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
    qryRepInfo: TFDQuery;
    dsRepInfo: TDataSource;
    pnlRepInfo: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    lblSalesRep: TcxDBTextEdit;
    edtName: TcxDBTextEdit;
    qryRepList: TFDQuery;
    dsRepList: TDataSource;
    cbSalesRep: TcxDBLookupComboBox;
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
    datHistory: TFDQuery;
    dsHistory: TDataSource;
    tvHistory: TcxGridDBTableView;
    lvHistory: TcxGridLevel;
    grdHistory: TcxGrid;
    tvHistoryID: TcxGridDBColumn;
    tvHistoryYear: TcxGridDBColumn;
    tvHistorySalesRep: TcxGridDBColumn;
    tvHistoryLoggedDate: TcxGridDBColumn;
    tvHistoryLoggedBy: TcxGridDBColumn;
    tvHistoryComment: TcxGridDBColumn;
    datKPI: TFDQuery;
    qryAlreadyExists: TFDQuery;
    cxLabel7: TcxLabel;
    edtM5Bid: TcxDBCurrencyEdit;
    edtM5Sold: TcxDBCurrencyEdit;
    edtM5Finalized: TcxDBCurrencyEdit;
    edtM5Shipped: TcxDBCurrencyEdit;
    cxDBCurrencyEdit5: TcxDBCurrencyEdit;
    cxLabel8: TcxLabel;
    edtM6Bid: TcxDBCurrencyEdit;
    edtM6Sold: TcxDBCurrencyEdit;
    edtM6Finalized: TcxDBCurrencyEdit;
    edtM6Shipped: TcxDBCurrencyEdit;
    cxDBCurrencyEdit10: TcxDBCurrencyEdit;
    cxLabel9: TcxLabel;
    edtM7Bid: TcxDBCurrencyEdit;
    edtM7Sold: TcxDBCurrencyEdit;
    edtM7Finalized: TcxDBCurrencyEdit;
    edtM7Shipped: TcxDBCurrencyEdit;
    cxDBCurrencyEdit15: TcxDBCurrencyEdit;
    cxLabel10: TcxLabel;
    edtM8Bid: TcxDBCurrencyEdit;
    edtM8Sold: TcxDBCurrencyEdit;
    edtM8Finalized: TcxDBCurrencyEdit;
    edtM8Shipped: TcxDBCurrencyEdit;
    cxDBCurrencyEdit20: TcxDBCurrencyEdit;
    cxLabel11: TcxLabel;
    edtM9Bid: TcxDBCurrencyEdit;
    edtM9Sold: TcxDBCurrencyEdit;
    edtM9Finalized: TcxDBCurrencyEdit;
    edtM9Shipped: TcxDBCurrencyEdit;
    cxDBCurrencyEdit25: TcxDBCurrencyEdit;
    cxLabel12: TcxLabel;
    edtM10Bid: TcxDBCurrencyEdit;
    edtM10Sold: TcxDBCurrencyEdit;
    edtM10Finalized: TcxDBCurrencyEdit;
    edtM10Shipped: TcxDBCurrencyEdit;
    cxDBCurrencyEdit30: TcxDBCurrencyEdit;
    cxLabel13: TcxLabel;
    edtM11Bid: TcxDBCurrencyEdit;
    edtM11Sold: TcxDBCurrencyEdit;
    edtM11Finalized: TcxDBCurrencyEdit;
    edtM11Shipped: TcxDBCurrencyEdit;
    cxDBCurrencyEdit35: TcxDBCurrencyEdit;
    cxLabel14: TcxLabel;
    edtM12Bid: TcxDBCurrencyEdit;
    edtM12Sold: TcxDBCurrencyEdit;
    edtM12Finalized: TcxDBCurrencyEdit;
    edtM12Shipped: TcxDBCurrencyEdit;
    cxDBCurrencyEdit40: TcxDBCurrencyEdit;
    cxLabel15: TcxLabel;
    cxLabel16: TcxLabel;
    cxLabel17: TcxLabel;
    edtReworkGoal: TcxDBCurrencyEdit;
    edtCloseRatioGoal: TcxDBCurrencyEdit;
    cbProductLineID: TcxDBLookupComboBox;
    qryProductLine: TFDQuery;
    dsProductLine: TDataSource;
    qryHistoryProductline: TFDQuery;
    dsHistoryProductline: TDataSource;
    tvHistoryProductlineID: TcxGridDBColumn;
    cxLabel18: TcxLabel;
    edtActiveBids: TcxDBCurrencyEdit;
    cxLabel19: TcxLabel;
    edtActiveSales: TcxDBCurrencyEdit;
    cxLabel20: TcxLabel;
    edtReadyShip: TcxDBCurrencyEdit;
    cxLabel21: TcxLabel;
    edtMarginGoal: TcxDBCurrencyEdit;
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
    procedure datHistoryNewRecord(DataSet: TDataSet);
  private
    FUserID: String;
    FYear: integer;
    FSalesRep: String;
    FCancel: boolean;
    FProductlineID: integer;
    procedure GetKPIData(const aYear, aProductLineID: integer;const aSalesRep: String);
    procedure GetHistoryData(const aYear, aProductlineID: integer; const aSalesRep:String);
    function AlreadyExists(const aYear, aProductlineID: integer; const aSalesRep:String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property Year: integer read FYear write FYear;
    property SalesRep: String read FSalesRep write FSalesRep;
    property ProductlineID: integer read FProductlineID write FProductlineID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmSalesRepKPIDEF: TfrmSalesRepKPIDEF;

implementation

uses uGasBinder, udmSalesRepsKPI, ufrmHistoryComment;

{$R *.dfm}

procedure TfrmSalesRepKPIDEF.acCancelExecute(Sender: TObject);
begin
//  datKPI.Cancel;
  datHistory.Cancel;
  FCancel := True;
  Close;
end;

procedure TfrmSalesRepKPIDEF.acNewExecute(Sender: TObject);
begin
  GetKPIData(0,0,'');
end;

procedure TfrmSalesRepKPIDEF.acSaveExecute(Sender: TObject);
begin
  if datKPI.State in dsEditModes then datKPI.Post;
  if datHistory.State in dsEditModes then datHistory.Post;
end;

procedure TfrmSalesRepKPIDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datKPI.Active and (datKPI.State in dsEditModes)) or
     (datHistory.Active and (datHistory.State in dsEditModes));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

function TfrmSalesRepKPIDEF.AlreadyExists(const aYear, aProductlineID: integer;
  const aSalesRep: String): boolean;
begin
  Result := False;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Year').AsInteger := aYear;
  qryAlreadyExists.ParamByName('SalesRep').AsString := aSalesRep;
  qryAlreadyExists.ParamByName('ProductlineID').AsInteger := aProductlineID;
  qryAlreadyExists.Open();
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('Count').AsInteger <> 0;
  end;
  qryAlreadyExists.Close;
end;

procedure TfrmSalesRepKPIDEF.cbYearPropertiesChange(Sender: TObject);
var
  iYear: integer;
begin
  iYear := StrToInt(cbYear.Text);

  qryDaysCount.Close;
  qryDaysCount.ParamByName('Year').AsInteger := iYear;
  qryDaysCount.Open();
end;

procedure TfrmSalesRepKPIDEF.datHistoryNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUSerID;
  DataSet.FieldByName('Year').AsInteger := FYear;
  Dataset.FieldByName('SalesRep').AsString := FSalesRep;
end;

procedure TfrmSalesRepKPIDEF.datKPIAfterPost(DataSet: TDataSet);
begin
  FSalesRep := DataSet.FieldByName('SalesRep').AsString;
  FYear := DataSet.FieldByName('Year').AsInteger;
end;

procedure TfrmSalesRepKPIDEF.datKPIBeforePost(DataSet: TDataSet);
begin
  if ((DataSet.FieldByName('Year').IsNull) or (DataSet.FieldByName('Year').AsInteger = 0)) and
      (Length(DataSet.FieldByName('SalesRep').AsString) = 0) and
        ((DataSet.FieldByName('BidTotal').IsNull) or (DataSet.FieldByName('BidTotal').AsInteger = 0)) then exit;

  if DataSet.FieldByName('Year').IsNull then
  begin
    MessageDlg('Please Select a Year.', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('SalesRep').IsNull then
  begin
    MessageDlg('Please Select a SalesRep.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.State in [dsInsert]) and
    (AlreadyExists(DataSet.FieldByName('Year').AsInteger, DataSet.FieldByName('ProductlineID').AsInteger, DataSet.FieldByName('SalesRep').AsString)) then
  begin
    MessageDlg('SalesRep already has KPIs for this Year', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmSalesRepKPIDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if not(FCancel) then
  begin
    if datKPI.State in [dsEdit, dsinsert] then
    begin
      if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then datKPI.Post;
    end;
  end;
end;

procedure TfrmSalesRepKPIDEF.FormShow(Sender: TObject);
begin
  cbSalesRep.Left := lblSalesRep.Left;
  cbSalesRep.Top := lblSalesRep.Top;

  cbYear.Left := lblYear.Left;
  cbYear.Top := lblYear.Top;

  qryRepInfo.Close;
  qryRepInfo.ParamByName('SalesRep').AsString := FSalesRep;
  qryRepInfo.Open();

  qryRepList.Close;
  qryRepList.Open();

  qryDaysCount.Close;
  qryDaysCount.ParamByName('Year').AsInteger := FYear;
  qryDaysCount.Open();

  qryYearList.Close;
  qryYearList.Open();

  qryProductLine.Close;
  qryProductLine.Open();

  qryHistoryProductLine.Close;
  qryHistoryProductLine.Open();

  GetKPIData(FYear, FProductlineID, FSalesRep);
  GetHistoryData(FYear, FProductlineID, FSalesRep);
end;

procedure TfrmSalesRepKPIDEF.GetHistoryData(const aYear, aProductlineID: integer;
  const aSalesRep: String);
begin
  datHistory.Close;
  datHistory.ParamByName('Year').AsInteger := aYear;
  datHistory.ParamByName('SalesRep').AsString := aSalesRep;
  datHistory.ParamByName('ProductlineID').AsInteger := aProductlineID;
  datHistory.Open();
end;

procedure TfrmSalesRepKPIDEF.GetKPIData(const aYear, aProductLineID: integer;
  const aSalesRep: String);
begin
  datKPI.Close;
  datKPI.ParamByName('Year').AsInteger := aYear;
  datKPI.ParamByName('SalesRep').AsString := aSalesRep;
  datKPI.ParamByName('ProductLineID').AsInteger := aProductLineID;
  datKPI.Open;

  lblSalesRep.Visible := datKPI.RecordCount = 1;
  cbSalesRep.Visible := not(lblSalesRep.Visible);
  lblYear.Visible := lblSalesRep.Visible;
  cbYear.Visible := cbSalesRep.Visible;
  cbProductlineID.Enabled := cbSalesRep.Visible;
end;

procedure TfrmSalesRepKPIDEF.qryDaysCountCalcFields(DataSet: TDataSet);
begin
  DataSet.FieldByName('TotalDays').AsInteger :=
    DataSet.FieldByName('1').AsInteger+
     DataSet.FieldByName('2').AsInteger+
      DataSet.FieldByName('3').AsInteger+
       DataSet.FieldByName('4').AsInteger;
end;

procedure TfrmSalesRepKPIDEF.tvHistoryCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSalesRepKPIDEF.tvHistoryEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvHistoryComment) or
       (AItem = tvHistoryProductlineID) then
    AAllow := True;
end;

end.



