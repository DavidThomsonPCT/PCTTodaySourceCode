unit ufrmPOSplits;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, PCTExpandAll, PCTCollapseAll,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxCurrencyEdit,
  cxCalendar, cxTextEdit, Vcl.StdCtrls, cxMemo, System.StrUtils, System.UITypes;

type
  TfrmPOSplits = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton1: TToolButton;
    pnlPO: TJvCaptionPanel;
    grdPO: TcxGrid;
    tvPO: TcxGridDBTableView;
    lvPO: TcxGridLevel;
    qryPOSplits: TFDQuery;
    dsPOSplits: TDataSource;
    tvPOPONumMain: TcxGridDBColumn;
    tvPOSplitNumber: TcxGridDBColumn;
    tvPODate_Issued: TcxGridDBColumn;
    tvPOIssued_By: TcxGridDBColumn;
    tvPOJobID: TcxGridDBColumn;
    tvPOVendorID: TcxGridDBColumn;
    tvPODescription: TcxGridDBColumn;
    tvPOAmount: TcxGridDBColumn;
    tvPOCostDate: TcxGridDBColumn;
    tvPOCostBy: TcxGridDBColumn;
    tvPOInstallPO: TcxGridDBColumn;
    tvPOStage: TcxGridDBColumn;
    tvPOStageDate: TcxGridDBColumn;
    tvPOProductLineID: TcxGridDBColumn;
    tvPOSentToVendorDate: TcxGridDBColumn;
    tvPOSentToVendorBy: TcxGridDBColumn;
    tvPOAckByVendorDate: TcxGridDBColumn;
    tvPOAckByVendorBy: TcxGridDBColumn;
    tvPOMaterialReceivedDate: TcxGridDBColumn;
    tvPOMaterialReceivedBy: TcxGridDBColumn;
    tvPOMaterialDeliveredDate: TcxGridDBColumn;
    tvPOMaterialDeliveredBy: TcxGridDBColumn;
    tvPOInstallStartDate: TcxGridDBColumn;
    tvPOInstallStartBy: TcxGridDBColumn;
    tvPOInstallCompleteDate: TcxGridDBColumn;
    tvPOInstallCompleteBy: TcxGridDBColumn;
    tvPOInvoiceReceivedDate: TcxGridDBColumn;
    tvPOInvoiceReceivedBy: TcxGridDBColumn;
    tvPOPaidDate: TcxGridDBColumn;
    tvPOPaidBy: TcxGridDBColumn;
    tvPOOriginalPOAmount: TcxGridDBColumn;
    tvPOSplitReasonID: TcxGridDBColumn;
    tvPOSplitBy: TcxGridDBColumn;
    tvPOSplitDate: TcxGridDBColumn;
    tvPOProductLine: TcxGridDBColumn;
    tvPOJobNum: TcxGridDBColumn;
    tvPOPart: TcxGridDBColumn;
    tvPOVendor: TcxGridDBColumn;
    tvPOSplitReason: TcxGridDBColumn;
    btnSplitPO: TButton;
    pnlProductLine: TPanel;
    tvPOPO_Num: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnSplitPOClick(Sender: TObject);
    procedure qryPOSplitsAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
    FPONum: integer;
    FJobID: integer;
    FUserID: string;
    FCabinets, FSolidSurface, FTile, FWood, FCarpet, FWindow, FAppliance, FDesign: boolean;
    FProductLineID: integer;
    procedure GetPOSplits(const aPONum: integer);
  public
    { Public declarations }
    property PONum: integer read FPONum write FPONum;
    property JobID: integer read FJobID write FJobID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmPOSplits: TfrmPOSplits;

implementation

{$R *.dfm}

uses udmOperations, ugasBinder, ufrmPOSplitDEF;

procedure TfrmPOSplits.btnSplitPOClick(Sender: TObject);
var
  frmPOSplitDEF: TfrmPOSplitDEF;
begin
  if qryPOSplits.FieldByName('CompleteDate').IsNull then
    MessageDlg('PO has not been Completed.', mtError, [mbOK], 0)
  else
  if ContainsText(qryPOSplits.FieldByName('POType').AsString,'Labor') then
    MessageDlg('Labor PO''s cannot be Split.', mtError, [mbOK], 0)
  else
//  if not(qryPOSplits.FieldByName('CostDate').IsNull) then
//    MessageDlg('Accrued PO''s cannot be Split.', mtError, [mbOK], 0)
//  else
  if not(qryPOSplits.FieldByName('CancelledDate').IsNull) then
    MessageDlg('Cancelled PO''s cannot be Split.', mtError, [mbOK], 0)
  else
  begin
    frmPOSplitDEF := TfrmPOSplitDEF.Create(self);
    try
      frmPOSplitDEF.PONum := FPONum;
      frmPOSplitDEF.JobID := FJobID;
      frmPOSplitDEF.ProductLineID := FProductLineID;
      frmPOSplitDEF.UserID := FUserID;
      frmPOSplitDEF.ShowModal;
    finally
      frmPOSplitDEF.Release;
      GetPOSplits(FPONum);
    end;
  end;
end;

procedure TfrmPOSplits.GetPOSplits(const aPONum: integer);
begin
  qryPOSplits.Close;
  qryPOSplits.ParamByName('PONum').AsInteger := FPONum;
  qryPOSplits.Open;
end;

procedure TfrmPOSplits.qryPOSplitsAfterOpen(DataSet: TDataSet);
begin
  btnSplitPO.Enabled := DataSet.RecordCount > 0;
end;

procedure TfrmPOSplits.FormShow(Sender: TObject);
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
  GetPOSplits(FPONum);
end;

end.
