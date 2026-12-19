unit ufrmCustomerPaymentsDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxSpinEdit, cxCurrencyEdit,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxHyperLinkEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, ShellAPI, System.Math,
  System.IOUtils, dxUIAClasses;

type
  TfrmCustomerPaymentsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsPayment: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    pnlCustomerPayment: TJvCaptionPanel;
    datPayment: TFDQuery;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    pnlJobInfo: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    edtJobName: TcxDBTextEdit;
    Label3: TLabel;
    edtContractor: TcxDBTextEdit;
    Label4: TLabel;
    edtBuyer: TcxDBTextEdit;
    edtJobNum: TcxDBTextEdit;
    Label10: TLabel;
    Label11: TLabel;
    edtAmount: TcxDBCurrencyEdit;
    Label12: TLabel;
    edtReceived: TcxDBDateEdit;
    Label13: TLabel;
    Label14: TLabel;
    edtReference: TcxDBTextEdit;
    Label15: TLabel;
    mNotes: TcxDBMemo;
    Label16: TLabel;
    edtLoggedBy: TcxDBTextEdit;
    Label17: TLabel;
    edtLoggedDate: TcxDBDateEdit;
    qryMethod: TFDQuery;
    dsMethod: TDataSource;
    edtID: TcxDBTextEdit;
    Label18: TLabel;
    cbMethodID: TcxDBLookupComboBox;
    edtSupportDocument: TcxDBHyperLinkEdit;
    pnlPayments: TJvCaptionPanel;
    tvPayments: TcxGridDBTableView;
    lvPayments: TcxGridLevel;
    grdPayments: TcxGrid;
    datPayments: TFDQuery;
    dsPayments: TDataSource;
    tvPaymentsJobNum: TcxGridDBColumn;
    tvPaymentsPart: TcxGridDBColumn;
    tvPaymentsProductID: TcxGridDBColumn;
    tvPaymentsProductLineID: TcxGridDBColumn;
    tvPaymentsAmount: TcxGridDBColumn;
    tvPaymentsComments: TcxGridDBColumn;
    tvPaymentsLoggedBy: TcxGridDBColumn;
    tvPaymentsLoggedDate: TcxGridDBColumn;
    tvPaymentsProductLine: TcxGridDBColumn;
    updPayments: TFDCommand;
    tvPaymentsPaymentID: TcxGridDBColumn;
    tvPaymentsApplicationID: TcxGridDBColumn;
    qryApplication: TFDQuery;
    dsApplication: TDataSource;
    updDeposit: TFDCommand;
    btnClear: TButton;
    Label5: TLabel;
    edtStreetNum: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    Label6: TLabel;
    edtSuitePOBox: TcxDBTextEdit;
    Label7: TLabel;
    edtJobLocation: TcxDBTextEdit;
    Label8: TLabel;
    edtState: TcxDBTextEdit;
    Label9: TLabel;
    edtZip: TcxDBTextEdit;
    updTotalDeposit: TFDCommand;
    tvPaymentsStageDate: TcxGridDBColumn;
    tvPaymentsStage: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure tvPaymentsProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvPaymentsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datPaymentAfterOpen(DataSet: TDataSet);
    procedure datPaymentNewRecord(DataSet: TDataSet);
    procedure datPaymentAfterPost(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure datPaymentBeforePost(DataSet: TDataSet);
    procedure btnClearClick(Sender: TObject);
  private
    FUserID, FPaymentDocsPath: String;
    FJobNum: integer;
    FPaymentID: integer;
    procedure GetPayment;
    procedure GetPayments;
    procedure SavePayments;
    procedure UpdateTotalDepositAmounts;
    function AmountsMatch: boolean;
    { Private declarations }
  protected
    procedure WMDropFiles(var Msg: TMessage); message WM_DROPFILES;
  public
    { Public declarations }
    property PaymentID: integer read FPaymentID write FPaymentID;
    property JobNum: integer read FJobNum write FJobNum;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCustomerPaymentsDEF: TfrmCustomerPaymentsDEF;

implementation

uses udmCustomerPayments, ugasBinder;

{$R *.dfm}

procedure TfrmCustomerPaymentsDEF.acCancelExecute(Sender: TObject);
begin
  datPayment.Cancel;
  if datPayments.State in [dsEdit, dsInsert] then datPayments.Post;
  datPayments.CancelUpdates;
  GetPayment;
end;

procedure TfrmCustomerPaymentsDEF.acNewExecute(Sender: TObject);
begin
  if datPayment.State in [dsEdit, dsInsert] then datPayment.Post;
end;

procedure TfrmCustomerPaymentsDEF.acSaveExecute(Sender: TObject);
begin
  if datPayment.State in [dsEdit, dsInsert] then datPayment.Post;

  if datPayments.State in [dsEdit, dsInsert] then datPayments.Post;
  if (datPayments.ChangeCount > 0) then
  begin
    if AmountsMatch then
    begin
      SavePayments;
    end
    else
      MessageDlg('Received Amount does not match Allocation Amount.', mtError, [mbYes], 0);
  end;
  GetPayment;
  UpdateTotalDepositAmounts;
end;

procedure TfrmCustomerPaymentsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datPayment.Active and (datPayment.State in [dsEdit, dsInsert])) or
      ((datPayments.Active) and
      ((datPayments.State in [dsEdit, dsInsert]) or (datPayments.ChangeCount > 0)));

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

function TfrmCustomerPaymentsDEF.AmountsMatch: boolean;
var
  FTotal: currency;
begin
  Result := False;
  FTotal := 0;
  if datPayments.State in [dsEdit, dsInsert] then datPayments.Post;
  datPayments.DisableControls;
  datPayments.First;
  while not datPayments.eof do
  begin
    FTotal := FTotal + datPayments.FieldByName('Amount').AsCurrency;
    datPayments.Next;
  end;
  datPayments.First;
  datPayments.EnableControls;
  Result := RoundTo(datPayment.FieldByName('Amount').AsCurrency,-2) = RoundTo(FTotal,-2);
end;

procedure TfrmCustomerPaymentsDEF.btnClearClick(Sender: TObject);
begin
  if not(datPayment.State in [dsEdit, dsinsert]) then datPayment.Edit;
  datPayment.FieldByName('SupportDocument').Clear;
end;

procedure TfrmCustomerPaymentsDEF.datPaymentAfterOpen(DataSet: TDataSet);
begin
  if DataSet.RecordCount = 1 then
  begin
    GetPayments;
  end;
end;

procedure TfrmCustomerPaymentsDEF.datPaymentAfterPost(DataSet: TDataSet);
begin
  FPaymentID := DataSet.FieldByName('ID').AsInteger;
  FPaymentDocsPath := gasBinder.PaymentDocs+IntToStr(FPaymentID);
end;

procedure TfrmCustomerPaymentsDEF.datPaymentBeforePost(DataSet: TDataSet);
begin
  if (datPayments.Active) and not(AmountsMatch) then
  begin
    MessageDlg('Received Amount does not match Allocation Amount.', mtError, [mbYes], 0);
    Abort;
  end;

  if DataSet.FieldByName('Received').IsNull then
  begin
    MessageDlg('Please enter a Received Date.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmCustomerPaymentsDEF.datPaymentNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobNum').AsInteger := FJobNum;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmCustomerPaymentsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datPayments.State in [dsEdit, dsinsert] then datPayment.Post;
  if (datPayment.State in [dsEdit, dsinsert]) or (datPayments.ChangeCount > 0) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      datPayment.Post;
      SavePayments;
      UpdateTotalDepositAmounts;
    end
    else
    begin
      datPayment.Cancel;
      datPayments.CancelUpdates;
    end;
  end;
end;

procedure TfrmCustomerPaymentsDEF.FormCreate(Sender: TObject);
begin
  DragAcceptFiles(Handle, True);
end;

procedure TfrmCustomerPaymentsDEF.FormDestroy(Sender: TObject);
begin
  DragAcceptFiles(Handle, False);
end;

procedure TfrmCustomerPaymentsDEF.FormShow(Sender: TObject);
begin
  qryMethod.Close;
  qryMethod.Open();

  qryApplication.Close;
  qryApplication.Open();

  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobNum').AsInteger := FJobNum;
  qryJobInfo.Open();

  GetPayment;

  ToolBar1.SetFocus;
end;

procedure TfrmCustomerPaymentsDEF.GetPayment;
begin
  datPayment.Close;
  datPayment.ParamByName('PaymentID').Value := FPaymentID;
  datPayment.Open;
  FPaymentDocsPath := gasBinder.PaymentDocs+IntToStr(FPaymentID);
end;

procedure TfrmCustomerPaymentsDEF.GetPayments;
begin
  datPayments.Close;
  datPayments.ParamByName('PaymentID').Value := FPaymentID;
  datPayments.ParamByName('JobNum').Value := FJobNum;
  datPayments.Open;
end;

procedure TfrmCustomerPaymentsDEF.SavePayments;
begin
  datPayments.DisableControls;
  datPayments.First;
  while not datPayments.eof do
  begin
    updPayments.ParamByName('PaymentID').AsInteger := FPaymentID;
    updPayments.ParamByName('ProductID').AsInteger := datPayments.FieldByName('ProductID').AsInteger;
    updPayments.ParamByName('ProductLineID').AsInteger := datPayments.FieldByName('ProductLineID').AsInteger;
    updPayments.ParamByName('ApplicationID').AsInteger := datPayments.FieldByName('ApplicationID').AsInteger;
    updPayments.ParamByName('Amount').AsCurrency := datPayments.FieldByName('Amount').AsCurrency;
    updPayments.ParamByName('Comments').AsString := datPayments.FieldByName('Comments').AsString;
    updPayments.ParamByName('LoggedBy').AsString := FUserID;
    updPayments.ParamByName('LoggedDate').AsDateTime := Now;
    updPayments.Execute();

    if ((datPayments.FieldByName('ApplicationID').AsInteger = 1) or
        (datPayments.FieldByName('ApplicationID').AsInteger = 2)) then
    begin
      updDeposit.ParamByName('ProductID').AsInteger := datPayments.FieldByName('ProductID').AsInteger;
      updDeposit.ParamByName('ApplicationID').AsInteger := datPayments.FieldByName('ApplicationID').AsInteger;
      updDeposit.ParamByName('Amount').AsCurrency := datPayments.FieldByName('Amount').AsCurrency;
      updDeposit.ParamByName('ReceivedDate').AsDateTime := datPayment.FieldByName('Received').AsDateTime;
      updDeposit.ParamByName('ProductLineID').AsInteger := datPayments.FieldByName('ProductLineID').AsInteger;
      updDeposit.Execute();
    end;
    datPayments.Next;
  end;
  datPayments.First;
  datPayments.EnableControls;
end;

procedure TfrmCustomerPaymentsDEF.tvPaymentsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvPaymentsAmount) or
      (AItem = tvPaymentsComments) or
       (AItem = tvPaymentsApplicationID) then AAllow:= True;
end;

procedure TfrmCustomerPaymentsDEF.tvPaymentsProductLineStylesGetContentStyle(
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

procedure TfrmCustomerPaymentsDEF.UpdateTotalDepositAmounts;
begin
  updTotalDeposit.ParamByName('JobNum').AsInteger := datPayment.FieldByName('JobNum').AsInteger;
  updTotalDeposit.ParamByName('ReceivedDate').AsDateTime := datPayment.FieldByName('Received').AsDateTime;
  updTotalDeposit.Execute();
end;

procedure TfrmCustomerPaymentsDEF.WMDropFiles(var Msg: TMessage);
var
  hDrop: THandle;
  I, FileCount, NameLen: Integer;
  S, FileName: string;
//  ctrl: TWinControl;
begin
  hDrop:= Msg.wParam;
  FileCount:= DragQueryFile (hDrop , $FFFFFFFF, nil, 0);

  for I:= 0 to FileCount - 1 do
  begin
    NameLen:= DragQueryFile(hDrop, I, nil, 0) + 1;
    SetLength(S, NameLen);
    DragQueryFile(hDrop, I, Pointer(S), NameLen);

//    ctrl := FindVCLWindow(Mouse.CursorPos);
    FileName := Trim(ExtractFileName(s));

    if datPayment.State in [dsEdit,dsinsert] then datPayment.Post;
    if not(datPayment.State in [dsEdit,dsinsert]) then datPayment.Edit;
    datPayment.FieldByName('SupportDocument').AsString := FPaymentDocsPath+'\'+FileName;
    if not(TDirectory.Exists(FPaymentDocsPath)) then TDirectory.CreateDirectory(FPaymentDocsPath);
    TFile.Copy(Trim(s),FPaymentDocsPath+'\'+FileName)
  end;

  DragFinish(hDrop);
end;

end.





