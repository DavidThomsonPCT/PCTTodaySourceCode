unit ufrmLostBidSaleReasons;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxDropDownEdit,
  cxTextEdit, cxContainer, Vcl.StdCtrls, cxMaskEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.Grids, Vcl.DBGrids, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, System.ImageList, Vcl.ImgList, dxmdaset, System.Actions,
  Vcl.ActnList, dxPSCore, dxPScxCommon, cxClasses, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxDBEdit,
  PCTCollapseAll, PCTExpandAll, cxMemo, System.UITypes, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmLostBidSaleReasons = class(TPCTSecureForm)
    datLostBidSaleReasons: TFDQuery;
    dxComponentPrinter1: TdxComponentPrinter;
    dsLostBidSaleReasons: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
    mTest: TdxMemData;
    mTestProductLine: TStringField;
    mTestLostBid_Reason: TStringField;
    mTestLostBid_Detail: TStringField;
    mTestAwardedTo: TStringField;
    dsTest: TDataSource;
    qryContractor: TFDQuery;
    dsContractor: TDataSource;
    dsDetail: TDataSource;
    qryDetail: TFDQuery;
    dsReason: TDataSource;
    qryReason: TFDQuery;
    dsProductLine: TDataSource;
    qryProductLine: TFDQuery;
    imgList: TImageList;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    btnAdmin: TToolButton;
    ToolButton3: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPrintPageSetup: TPCTPageSetup;
    pnlTestSelection: TJvCaptionPanel;
    Label1: TLabel;
    edtProductLine: TcxDBLookupComboBox;
    Label2: TLabel;
    edtReason: TcxDBLookupComboBox;
    Label3: TLabel;
    edtDetail: TcxDBLookupComboBox;
    Label4: TLabel;
    edtContractors: TcxDBLookupComboBox;
    pnlGrid: TJvCaptionPanel;
    grdLost: TcxGrid;
    tvLost: TcxGridDBTableView;
    tvLostID: TcxGridDBColumn;
    tvLostProductLine: TcxGridDBColumn;
    tvLostReason: TcxGridDBColumn;
    tvLostDetail: TcxGridDBColumn;
    lvLost: TcxGridLevel;
    cxLookAndFeelController1: TcxLookAndFeelController;
    ToolButton5: TToolButton;
    PCTExpandAll1: TPCTExpandAll;
    PCTCollapseAll1: TPCTCollapseAll;
    dxComponentPrinter1Link1: TdxGridReportLink;
    Label5: TLabel;
    mTestComments: TStringField;
    edtComments: TcxDBMemo;
    edtCompetitors: TcxDBLookupComboBox;
    qryCompetitors: TFDQuery;
    dsCompetitors: TDataSource;
    edtSalesReps: TcxDBLookupComboBox;
    qrySalesRep: TFDQuery;
    dsSalesRep: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtDetailPropertiesChange(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure edtReasonPropertiesChange(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmLostBidSaleReasons: TfrmLostBidSaleReasons;

implementation

uses uGasBinder, udmLostBidSaleReasons;

{$R *.dfm}

procedure TfrmLostBidSaleReasons.acCancelExecute(Sender: TObject);
begin
  inherited;
  if datLostBidSaleReasons.State in [dsEdit, dsInsert] then datLostBidSaleReasons.Post;
  if datLostBidSaleReasons.ChangeCount > 0 then datLostBidSaleReasons.CancelUpdates;
end;

procedure TfrmLostBidSaleReasons.acNewExecute(Sender: TObject);
begin
  inherited;
  if datLostBidSaleReasons.State in [dsEdit, dsInsert] then datLostBidSaleReasons.Post;
  datLostBidSaleReasons.Insert;
end;

procedure TfrmLostBidSaleReasons.acSaveExecute(Sender: TObject);
var
  iErrors: integer;
begin
  inherited;
  if datLostBidSaleReasons.State in [dsEdit, dsInsert] then datLostBidSaleReasons.Post;
  if datLostBidSaleReasons.ChangeCount > 0 then
  begin
    dmLostBidSaleReasons.conMPCS.StartTransaction;
    iErrors := datLostBidSaleReasons.ApplyUpdates;
    if iErrors = 0 then
    begin
      datLostBidSaleReasons.CommitUpdates;
      dmLostBidSaleReasons.conMPCS.Commit;
    end
    else
    dmLostBidSaleReasons.conMPCS.Rollback;
  end;
end;

procedure TfrmLostBidSaleReasons.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled :=
    datLostBidSaleReasons.Active and
      ((datLostBidSaleReasons.State in [dsEdit, dsInsert]) or (datLostBidSaleReasons.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmLostBidSaleReasons.edtDetailPropertiesChange(Sender: TObject);
begin
  inherited;

  edtContractors.ItemIndex := 0;
  edtContractors.Enabled := False;
  edtContractors.Visible := False;

  edtSalesReps.ItemIndex := 0;
  edtSalesReps.Enabled := False;
  edtSalesReps.Visible := False;

  edtCompetitors.ItemIndex := 0;
  edtCompetitors.Enabled := False;
  edtCompetitors.Visible := False;

  if ContainsText(edtDetail.Text,'Lost to another contractor') then
  begin
    edtContractors.ItemIndex := 1;
    edtContractors.Enabled := True;
    edtContractors.Visible := True;
  end
  else
  if ContainsText(edtDetail.Text,'Transferred') then
  begin
    edtSalesReps.ItemIndex := 1;
    edtSalesReps.Enabled := True;
    edtSalesReps.Visible := True;
  end
  else
  if ContainsText(edtReason.Text,'Lost') then
  begin
    edtCompetitors.ItemIndex := 1;
    edtCompetitors.Enabled := True;
    edtCompetitors.Visible := True;
  end;

  if (ContainsText(edtDetail.Text,'Other')) or
      (ContainsText(edtDetail.Text,'Unknown')) then
  begin
    edtComments.Enabled := True;
  end
  else
  begin
    edtComments.Enabled := False;
  end;
end;

procedure TfrmLostBidSaleReasons.edtReasonPropertiesChange(Sender: TObject);
begin
  inherited;
  if ContainsText(edtReason.Text,'Transferred') then
    edtDetail.ItemIndex := 0
  else
    edtDetail.ItemIndex := -1;

  edtDetailPropertiesChange(Sender);
end;

procedure TfrmLostBidSaleReasons.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if datLostBidSaleReasons.State in [dsEdit, dsInsert] then datLostBidSaleReasons.Post;
  if (datLostBidSaleReasons.ChangeCount > 0) then
  begin
    if (MessageDlg('Save Changes?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
    begin
      acSaveExecute(self);
    end
    else
    begin
      acCancelExecute(self);
    end;
  end;
end;

procedure TfrmLostBidSaleReasons.FormCreate(Sender: TObject);
begin
  FormRev := '1.0f';
  inherited;
end;

procedure TfrmLostBidSaleReasons.FormShow(Sender: TObject);
begin
  inherited;

  edtCompetitors.Left := edtContractors.Left;
  edtCompetitors.Height := edtContractors.Height;
  edtCompetitors.Width := edtContractors.Width;
  edtCompetitors.Top := edtContractors.Top;

  edtSalesReps.Left := edtContractors.Left;
  edtSalesReps.Height := edtContractors.Height;
  edtSalesReps.Width := edtContractors.Width;
  edtSalesReps.Top := edtContractors.Top;

  datLostBidSaleReasons.Close;
  datLostBidSaleReasons.Open();

  mTest.Close;
  mTest.Open;

  qryProductLine.Close;
  qryProductLine.Open();

  qryReason.Close;
  qryReason.Open();

  qryDetail.Close;
  qryDetail.Open();

  qryContractor.Close;
  qryContractor.Open();

  qryCompetitors.Close;
  qryCompetitors.Open();

  qrySalesRep.Close;
  qrySalesRep.Open();

  edtContractors.Enabled := False;
  edtContractors.ItemIndex := 0;

  edtCompetitors.Enabled := False;
  edtCompetitors.ItemIndex := 0;

  edtSalesReps.Enabled := False;
  edtSalesReps.ItemIndex := 0;

  edtComments.Enabled := False;
end;

end.

