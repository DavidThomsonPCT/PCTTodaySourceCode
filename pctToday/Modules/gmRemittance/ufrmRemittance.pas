unit ufrmRemittance;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, System.Actions, Vcl.ActnList, cxContainer, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxLabel,
  cxButtons, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxDBEdit;

type
  TfrmRemittance = class(TPCTSecureForm)
    dsPayment: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    SaveDialog1: TSaveDialog;
    datPayment: TFDQuery;
    cxGridPopupMenu1: TcxGridPopupMenu;
    ActionList1: TActionList;
    acSavePayment: TAction;
    acCancelPayment: TAction;
    JvCaptionPanel1: TJvCaptionPanel;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    btnFindRemittance: TcxButton;
    btnNewRemittance: TcxButton;
    cxLabel1: TcxLabel;
    cbBuilderID: TcxDBLookupComboBox;
    qryBuilders: TFDQuery;
    dsBuilders: TDataSource;
    acNewRemittance: TAction;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    edtAmount: TcxDBCurrencyEdit;
    cxLabel4: TcxLabel;
    cbMethodID: TcxDBLookupComboBox;
    qryMethods: TFDQuery;
    dsMehtods: TDataSource;
    qryApplications: TFDQuery;
    dsAppliacations: TDataSource;
    cxLabel5: TcxLabel;
    edtReference: TcxDBTextEdit;
    cxLabel6: TcxLabel;
    edtLoggedBy: TcxDBTextEdit;
    cxLabel7: TcxLabel;
    edtLoggedDate: TcxDBDateEdit;
    JvCaptionPanel2: TJvCaptionPanel;
    grdLots: TcxGrid;
    tvLots: TcxGridDBTableView;
    lvLots: TcxGridLevel;
    datLotPayments: TFDQuery;
    dsLotPayments: TDataSource;
    tvLotsJobID: TcxGridDBColumn;
    tvLotsContractor: TcxGridDBColumn;
    tvLotsProjectName: TcxGridDBColumn;
    tvLotsOwner: TcxGridDBColumn;
    tvLotsJobNum: TcxGridDBColumn;
    tvLotsPart: TcxGridDBColumn;
    tvLotsLotNumber: TcxGridDBColumn;
    tvLotsPlan: TcxGridDBColumn;
    tvLotsBuildingNumber: TcxGridDBColumn;
    tvLotsReleaseNumber: TcxGridDBColumn;
    tvLotsStreetNumber: TcxGridDBColumn;
    tvLotsStreetName: TcxGridDBColumn;
    tvLotsCity: TcxGridDBColumn;
    tvLotsGrossFinalizedAmount: TcxGridDBColumn;
    tvLotsAmount: TcxGridDBColumn;
    tvLotsApplicationID: TcxGridDBColumn;
    Panel1: TPanel;
    cxLabel8: TcxLabel;
    edtReceivedDate: TcxDBDateEdit;
    GroupBox1: TGroupBox;
    cxLabel9: TcxLabel;
    qryOwners: TFDQuery;
    qryCities: TFDQuery;
    qryProjects: TFDQuery;
    dsOwners: TDataSource;
    dsCities: TDataSource;
    dsProjects: TDataSource;
    cbOwners: TcxLookupComboBox;
    cxLabel10: TcxLabel;
    cbCities: TcxLookupComboBox;
    cxLabel11: TcxLabel;
    cbProjects: TcxLookupComboBox;
    ToolBar2: TToolBar;
    ToolButton1: TToolButton;
    ToolButton4: TToolButton;
    ActionList2: TActionList;
    acSavePayments: TAction;
    acCancelPayments: TAction;
    qryGetPaymentID: TFDQuery;
    dsGetPaymentID: TDataSource;
    edtPaymentID: TcxTextEdit;
    updPayments: TFDCommand;
    tvLotsPaymentID: TcxGridDBColumn;
    tvLotsID: TcxGridDBColumn;
    tvLotsLocked: TcxGridDBColumn;
    tvLotsBalance: TcxGridDBColumn;
    cxLabel12: TcxLabel;
    cbBuilderProjectID: TcxLookupComboBox;
    qryBuilderProjectIDs: TFDQuery;
    dsBuilderProjectIDs: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvLotsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvLotsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datPaymentNewRecord(DataSet: TDataSet);
    procedure ActionList2Update(Action: TBasicAction; var Handled: Boolean);
    procedure cbOwnersPropertiesChange(Sender: TObject);
    procedure cbBuilderIDPropertiesChange(Sender: TObject);
    procedure btnFindRemittanceClick(Sender: TObject);
    procedure acNewRemittanceExecute(Sender: TObject);
    procedure acSavePaymentExecute(Sender: TObject);
    procedure acCancelPaymentExecute(Sender: TObject);
    procedure datPaymentAfterOpen(DataSet: TDataSet);
    procedure datPaymentAfterClose(DataSet: TDataSet);
    procedure btnNewRemittanceClick(Sender: TObject);
    procedure qryGetPaymentIDAfterPost(DataSet: TDataSet);
    procedure dsPaymentStateChange(Sender: TObject);
    procedure acSavePaymentsExecute(Sender: TObject);
    procedure acCancelPaymentsExecute(Sender: TObject);
    procedure datPaymentBeforePost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FContractorID, FPaymentID: Integer;
    procedure GetPayment(const aID: integer);
    procedure GetContractorLookups(const aContractorID: integer);
    procedure GetLots;
    procedure SaveLotPayments;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRemittance: TfrmRemittance;

implementation

uses uGasBinder, uGridOperations, udmRemittance, ufrmFindPayment;

{$R *.dfm}

procedure TfrmRemittance.acCancelPaymentExecute(Sender: TObject);
begin
  inherited;
  datPayment.Cancel;
  datPayment.Close;
end;

procedure TfrmRemittance.acCancelPaymentsExecute(Sender: TObject);
begin
  inherited;
  datLotPayments.Cancel;
end;

procedure TfrmRemittance.acNewRemittanceExecute(Sender: TObject);
begin
  inherited;
  GetPayment(-1);
end;

procedure TfrmRemittance.acSavePaymentExecute(Sender: TObject);
begin
  inherited;
  if datPayment.State in dsEditModes then datPayment.Post;
  GetLots;
end;

procedure TfrmRemittance.acSavePaymentsExecute(Sender: TObject);
begin
  inherited;
  SaveLotPayments;
end;

procedure TfrmRemittance.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSavePayment.Enabled := datPayment.Active and (datPayment.State in dsEditModes);
  acCancelPayment.Enabled := acSavePayment.Enabled;
  acNewRemittance.Enabled := not(acSavePayment.Enabled);
end;

procedure TfrmRemittance.ActionList2Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSavePayments.Enabled :=
    datLotPayments.Active and ((datLotPayments.State in dsEditModes) or (datLotPayments.ChangeCount > 0));
  acCancelPayments.Enabled := acSavePayments.Enabled;
end;

procedure TfrmRemittance.btnFindRemittanceClick(Sender: TObject);
begin
  inherited;
  FPaymentID := 0;
  if frmFindPayment.ShowModal = mrOK then FPaymentID := frmFindPayment.PaymentID;
  GetPayment(FPaymentID);
end;

procedure TfrmRemittance.btnNewRemittanceClick(Sender: TObject);
begin
  inherited;
  if datPayment.Active and (datPayment.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datPayment.Post
    else
      exit;
  end;

  qryGetPaymentID.Close;
  qryGetPaymentID.Open();
  FPaymentID := qryGetPaymentID.FieldByName('PaymentID').AsInteger;
  qryGetPaymentID.Close;

  GetPayment(FPaymentID);
end;

procedure TfrmRemittance.cbBuilderIDPropertiesChange(Sender: TObject);
begin
  inherited;
  FContractorID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
end;

procedure TfrmRemittance.cbOwnersPropertiesChange(Sender: TObject);
begin
  inherited;
  GetLots;
end;

procedure TfrmRemittance.datPaymentAfterClose(DataSet: TDataSet);
begin
  inherited;
  cbBuilderID.Enabled := False;
  edtAmount.Enabled := False;
  edtReceivedDate.Enabled := False;
  cbMethodID.Enabled := False;
  edtReference.Enabled := False;
end;

procedure TfrmRemittance.datPaymentAfterOpen(DataSet: TDataSet);
begin
  inherited;
  cbBuilderID.Enabled := True;
  edtAmount.Enabled := True;
  edtReceivedDate.Enabled := True;
  cbMethodID.Enabled := True;
  edtReference.Enabled := True;
  GetLots;
end;

procedure TfrmRemittance.datPaymentBeforePost(DataSet: TDataSet);
begin
  inherited;
  FContractorID := DataSet.FieldByName('BuilderID').AsInteger;
end;

procedure TfrmRemittance.datPaymentNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('LoggedBy').AsString := gasBinder.UserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmRemittance.dsPaymentStateChange(Sender: TObject);
begin
  inherited;
//  if datPayment.State = dsBrowse then
//  begin
    cbOwners.Enabled := datPayment.State = dsBrowse;
    cbCities.Enabled := datPayment.State = dsBrowse;
    cbProjects.Enabled := datPayment.State = dsBrowse;
//  end;

end;

procedure TfrmRemittance.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if (datPayment.State in dsEditModes) or (datLotPayments.State in dsEditModes) or (datLotPayments.ChangeCount > 0) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datPayment.State in dsEditModes then datPayment.Post;
      if (datLotPayments.State in dsEditModes) or (datLotPayments.ChangeCount > 0) then
      begin
        SaveLotPayments;
      end;
    end

    else
      datPayment.Cancel;
  end;
end;

procedure TfrmRemittance.FormCreate(Sender: TObject);
begin
  FormRev := '0.0h';
  inherited;
end;

procedure TfrmRemittance.FormShow(Sender: TObject);
begin
  inherited;

  qryBuilders.Close;
  qryBuilders.Open();

  qryApplications.Close;
  qryApplications.Open();

  qryMethods.Close;
  qryMethods.Open();

  qryBuilderProjectIDs.Close;
  qryBuilderProjectIDs.Open();
end;

procedure TfrmRemittance.GetContractorLookups(const aContractorID: integer);
begin
  qryOwners.Close;
  qryOwners.ParamByName('ContractorID').AsInteger := aContractorID;
  qryOwners.Open();

  qryCities.Close;
  qryCities.ParamByName('ContractorID').AsInteger := aContractorID;
  qryCities.Open();

  qryProjects.Close;
  qryProjects.ParamByName('ContractorID').AsInteger := aContractorID;
  qryProjects.Open();
end;

procedure TfrmRemittance.GetLots;
begin
  GetContractorLookups(FContractorID);

  datLotPayments.Close;
  datLotPayments.ParamByName('PaymentID').AsInteger := FPaymentID;
  datLotPayments.ParamByName('Contractor').AsString := cbBuilderID.Text;
  datLotPayments.ParamByName('Owner').AsString := cbOwners.Text;
  datLotPayments.ParamByName('City').AsString := cbCities.Text;
  datLotPayments.ParamByName('ProjectName').AsString := cbProjects.Text;
  datLotPayments.ParamByName('BuilderProjectID').AsString := cbBuilderProjectID.Text;
  datLotPayments.Open();
end;

procedure TfrmRemittance.GetPayment(const aID: integer);
begin
  datPayment.Close;
  datPayment.ParamByName('PaymentID').AsInteger := aID;
  datPayment.Open();
  if datPayment.RecordCount = 0 then
  begin
    datPayment.Insert;
    cbBuilderID.Enabled := True;
    cbBuilderID.SetFocus;
  end
  else
  begin
    cbBuilderID.Enabled := False;
    if datPayment.RecordCount = 1 then ToolBar1.SetFocus;
  end;
  edtPaymentID.Text := IntToStr(FPaymentID);
end;

procedure TfrmRemittance.qryGetPaymentIDAfterPost(DataSet: TDataSet);
begin
  inherited;
  FPaymentID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmRemittance.SaveLotPayments;
begin
  if datLotPayments.State in dsEditModes then datLotPayments.Post;
  datLotPayments.DisableControls;

  datLotPayments.First;
  while not datLotPayments.eof do
  begin
    if not(datLotPayments.FieldByName('Amount').IsNull) then
    begin
      updPayments.ParamByName('PaymentsID').AsInteger := datLotPayments.FieldByName('ID').AsInteger;
      updPayments.ParamByName('PaymentID').AsInteger := FPaymentID;
      updPayments.ParamByName('JobID').AsInteger := datLotPayments.FieldByName('JobID').AsInteger;
      updPayments.ParamByName('ApplicationID').AsInteger := datLotPayments.FieldByName('ApplicationID').AsInteger;
      updPayments.ParamByName('Amount').AsCurrency := datLotPayments.FieldByName('Amount').AsCurrency;
      updPayments.ParamByName('UserID').AsString := gasBinder.UserID;
      updPayments.Execute();
    end;

    datLotPayments.Next;
  end;
  GetLots;
  datLotPayments.First;
  datLotPayments.EnableControls;
end;

procedure TfrmRemittance.tvLotsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmRemittance.tvLotsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
var
  View: TcxGridTableView;
  RowIndex: Integer;
  vLockedValue: Variant;
begin
  inherited;
  AAllow := False;

  View := Sender as TcxGridTableView;
  RowIndex := View.Controller.FocusedRecord.RecordIndex;

  vLockedValue :=
    View.DataController.Values[RowIndex, tvLotsLocked.Index];

  if ((AItem = tvLotsAmount) or (AItem = tvLotsApplicationID)) and not(vLockedValue = 'Locked') then
    AAllow := True;
end;

end.


