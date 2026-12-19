unit ufrmCustomerPaymentSummary;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, cxTextEdit, cxDBEdit, Vcl.StdCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxCurrencyEdit, cxCalendar, cxBlobEdit, cxHyperLinkEdit, System.StrUtils,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, dxUIAClasses;

type
  TfrmCustomerPaymentSummary = class(TForm)
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    pnlJobInfo: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    edtJobName: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    edtBuyer: TcxDBTextEdit;
    edtStreetNum: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    edtSuitePOBox: TcxDBTextEdit;
    edtJobLocation: TcxDBTextEdit;
    edtState: TcxDBTextEdit;
    edtZip: TcxDBTextEdit;
    edtJobNum: TcxDBTextEdit;
    btnAddPayment: TButton;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    tvInfo: TcxGridDBTableView;
    lvInfo: TcxGridLevel;
    grdInfo: TcxGrid;
    tvBreakdown: TcxGridDBTableView;
    lvBreakdown: TcxGridLevel;
    grdBreakdown: TcxGrid;
    qryInfo: TFDQuery;
    dsInfo: TDataSource;
    tvInfoID: TcxGridDBColumn;
    tvInfoJobNum: TcxGridDBColumn;
    tvInfoAmount: TcxGridDBColumn;
    tvInfoReceived: TcxGridDBColumn;
    tvInfoMethodID: TcxGridDBColumn;
    tvInfoMethod: TcxGridDBColumn;
    tvInfoReference: TcxGridDBColumn;
    tvInfoNotes: TcxGridDBColumn;
    tvInfoSupportDocument: TcxGridDBColumn;
    tvInfoLoggedBy: TcxGridDBColumn;
    tvInfoLoggedDate: TcxGridDBColumn;
    qryBreakdown: TFDQuery;
    dsBreakdown: TDataSource;
    tvBreakdownJobNum: TcxGridDBColumn;
    tvBreakdownPart: TcxGridDBColumn;
    tvBreakdownProductLine: TcxGridDBColumn;
    tvBreakdownProductStage: TcxGridDBColumn;
    tvBreakdownScheduleDeliveryDate: TcxGridDBColumn;
    tvBreakdownScheduleInstallCompleteDate: TcxGridDBColumn;
    tvBreakdownDeliveryDate: TcxGridDBColumn;
    tvBreakdownFinalizedAmount: TcxGridDBColumn;
    tvBreakdownPaidAmount: TcxGridDBColumn;
    tvBreakdownBalanceDue: TcxGridDBColumn;
    procedure btnAddPaymentClick(Sender: TObject);
    procedure tvInfoEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvBreakdownProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvInfoCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvBreakdownCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvBreakdownEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvInfoDblClick(Sender: TObject);
  private
    FJobNum: integer;
    FUserID: String;
    procedure GetPayments;
    { Private declarations }
  public
    { Public declarations }
    property JobNum: integer read FJobNum write FJobNum;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCustomerPaymentSummary: TfrmCustomerPaymentSummary;

implementation

{$R *.dfm}

uses udmCustomerPayments, ufrmCustomerPaymentsDEF, ugasBinder;

procedure TfrmCustomerPaymentSummary.btnAddPaymentClick(Sender: TObject);
var
  frmCustomerPaymentsDEF : TfrmCustomerPaymentsDEF;
begin
  Screen.Cursor := crHourGlass;

  frmCustomerPaymentsDEF := TfrmCustomerPaymentsDEF.Create(self);
  try
    frmCustomerPaymentsDEF.PaymentID := 0;
    frmCustomerPaymentsDEF.JobNum := FJobNum;
    frmCustomerPaymentsDEF.UserID := FUserID;
    frmCustomerPaymentsDEF.ShowModal;
  finally
    frmCustomerPaymentsDEF.Release;
    GetPayments;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCustomerPaymentSummary.FormShow(Sender: TObject);
begin
  GetPayments;
end;

procedure TfrmCustomerPaymentSummary.GetPayments;
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobNum').AsInteger := FJobNum;
  qryJobInfo.Open();

  qryInfo.Close;
  qryInfo.ParamByName('JobNum').AsInteger := FJobNum;
  qryInfo.Open();

  qryBreakdown.Close;
  qryBreakdown.ParamByName('JobNum').AsInteger := FJobNum;
  qryBreakdown.Open();
end;

procedure TfrmCustomerPaymentSummary.tvBreakdownCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomerPaymentSummary.tvBreakdownEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmCustomerPaymentSummary.tvBreakdownProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'CounterTop')) then AStyle := gasBinder.styCounterTop;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
end;

procedure TfrmCustomerPaymentSummary.tvInfoCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomerPaymentSummary.tvInfoDblClick(Sender: TObject);
var
  frmCustomerPaymentsDEF : TfrmCustomerPaymentsDEF;
  iRecordID : integer;
  sPaymentID, sJobNum: String;
begin
  if tvInfo.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvInfo.Controller.SelectedRecords[0].RecordIndex;
  sPaymentID := VarToStr(tvInfo.DataController.GetValue(iRecordID, tvInfoID.Index));
  sJobNum := VarToStr(tvInfo.DataController.GetValue(iRecordID, tvInfoJobNum.Index));

  frmCustomerPaymentsDEF := TfrmCustomerPaymentsDEF.Create(self);
  try
    frmCustomerPaymentsDEF.PaymentID := StrToIntDef(sPaymentID,0);
    frmCustomerPaymentsDEF.JobNum := StrToIntDef(sJobNum,0);
    frmCustomerPaymentsDEF.UserID := FUserID;
    frmCustomerPaymentsDEF.ShowModal;
  finally
    frmCustomerPaymentsDEF.Release;
    GetPayments;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmCustomerPaymentSummary.tvInfoEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow:= False;
  if AItem = tvInfoSupportDocument then AAllow := True;
end;

end.
