unit ufrmSubscriptionsDEF;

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
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxCalc, cxCurrencyEdit, cxSpinEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxHyperLinkEdit;

type
  TfrmSubscriptionsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsSubscription: TDataSource;
    ToolButton1: TToolButton;
    datSubscription: TFDQuery;
    qryPeriods: TFDQuery;
    qryPayments: TFDQuery;
    qryUsersActive: TFDQuery;
    dsPeriods: TDataSource;
    dsPayments: TDataSource;
    dsUsers: TDataSource;
    qryUsersAll: TFDQuery;
    pnlSubscriptions: TJvCaptionPanel;
    Label1: TLabel;
    edtCompany: TcxDBTextEdit;
    Label2: TLabel;
    edtProduct: TcxDBTextEdit;
    Label3: TLabel;
    mNotes: TcxDBMemo;
    Label4: TLabel;
    edtPurchasedDate: TcxDBDateEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    edtAmount: TcxDBCurrencyEdit;
    Label8: TLabel;
    Label9: TLabel;
    cbRenewalPeriodID: TcxDBLookupComboBox;
    cbPaymentID: TcxDBLookupComboBox;
    cbAdminUser: TcxDBLookupComboBox;
    edtSeatCount: TcxDBCurrencyEdit;
    Label10: TLabel;
    btnLoginInfo: TButton;
    btnClose: TButton;
    datSubscriptionUsers: TFDQuery;
    dsSubscriptionUsers: TDataSource;
    acClose: TAction;
    acLogin: TAction;
    Label11: TLabel;
    Label12: TLabel;
    cxDBHyperLinkEdit1: TcxDBHyperLinkEdit;
    GroupBox1: TGroupBox;
    grdUsers: TcxGrid;
    tvUsers: TcxGridDBTableView;
    tvUsersID: TcxGridDBColumn;
    tvUsersSubscriptionID: TcxGridDBColumn;
    tvUsersUserID: TcxGridDBColumn;
    tvUsersLoginDate: TcxGridDBColumn;
    tvUsersLoginBy: TcxGridDBColumn;
    lvUsers: TcxGridLevel;
    edtYearlyCost: TcxCurrencyEdit;
    Label13: TLabel;
    edtStatementDescription: TcxDBTextEdit;
    Label14: TLabel;
    edtLastRenewedDate: TcxDBDateEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure cbAdminUserPropertiesInitPopup(Sender: TObject);
    procedure cbAdminUserPropertiesCloseUp(Sender: TObject);
    procedure datSubscriptionUsersNewRecord(DataSet: TDataSet);
    procedure tvUsersCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvUsersEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datSubscriptionAfterPost(DataSet: TDataSet);
    procedure acCloseExecute(Sender: TObject);
    procedure acLoginExecute(Sender: TObject);
    procedure Label11DblClick(Sender: TObject);
    procedure cbRenewalPeriodIDPropertiesChange(Sender: TObject);
    procedure edtAmountPropertiesChange(Sender: TObject);
  private
    FID: integer;
    FUserID: String;
    FMultipler: real;
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmSubscriptionsDEF: TfrmSubscriptionsDEF;

implementation

uses udmSubscriptions, ufrmCloseSubscription, ufrmLoginInfo;

{$R *.dfm}

procedure TfrmSubscriptionsDEF.acCancelExecute(Sender: TObject);
begin
  datSubscription.Cancel;
  datSubscriptionUsers.Cancel;
end;

procedure TfrmSubscriptionsDEF.acCloseExecute(Sender: TObject);
var
  frmCloseSubscription: TfrmCloseSubscription;
begin
  Screen.Cursor := crSQLWait;
  if datSubscription.State in [dsEdit, dsInsert] then datSubscription.Post;
  if datSubscriptionUsers.State in [dsEdit, dsInsert] then datSubscriptionUsers.Post;

  frmCloseSubscription := TfrmCloseSubscription.Create(Self);
  try
    frmCloseSubscription.ID := FID;
    frmCloseSubscription.UserID := FUserID;
    frmCloseSubscription.ShowModal;
  finally
    frmCloseSubscription.Release;
    datSubscription.Close;
    datSubscription.ParamByName('ID').Value := FID;
    datSubscription.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSubscriptionsDEF.acLoginExecute(Sender: TObject);
var
  frmLoginInfo: TfrmLoginInfo;
begin
  Screen.Cursor := crSQLWait;
  if datSubscription.State in [dsEdit, dsInsert] then datSubscription.Post;
  if datSubscriptionUsers.State in [dsEdit, dsInsert] then datSubscriptionUsers.Post;

  frmLoginInfo := TfrmLoginInfo.Create(Self);
  try
    frmLoginInfo.ID := FID;
    frmLoginInfo.UserID := FUserID;
    frmLoginInfo.ShowModal;
  finally
    frmLoginInfo.Release;
    datSubscription.Close;
    datSubscription.ParamByName('ID').Value := FID;
    datSubscription.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmSubscriptionsDEF.acSaveExecute(Sender: TObject);
begin
  if datSubscription.State in [dsEdit, dsInsert] then datSubscription.Post;
  if datSubscriptionUsers.State in [dsEdit, dsInsert] then datSubscriptionUsers.Post;
end;

procedure TfrmSubscriptionsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datSubscription.Active and (datSubscription.State in [dsEdit, dsInsert])) or
    (datSubscriptionUsers.Active and (datSubscriptionUsers.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
  acClose.Enabled := not(acSave.Enabled) and (datSubscription.RecordCount > 0);
  acLogin.Enabled := not(acSave.Enabled) and (datSubscription.RecordCount > 0);
end;

procedure TfrmSubscriptionsDEF.cbAdminUserPropertiesCloseUp(Sender: TObject);
begin
//  dsUsers.DataSet := qryUsersAll;
end;

procedure TfrmSubscriptionsDEF.cbAdminUserPropertiesInitPopup(Sender: TObject);
begin
//  dsUsers.DataSet := qryUsersActive;
end;

procedure TfrmSubscriptionsDEF.cbRenewalPeriodIDPropertiesChange(
  Sender: TObject);
var
  iRecord: integer;
  sMultipler: String;
begin
  iRecord := TcxDBLookupComboBox(Sender).Properties.Grid.DataController.FocusedDataRowIndex;
  sMultipler := VarToStr(TcxDBLookupComboBox(Sender).Properties.Grid.DataController.GetValue(iRecord,1));
  FMultipler := StrToFloatDef(sMultipler,0);

  edtYearlyCost.Value :=  datSubscription.FieldByName('Amount').AsCurrency * FMultipler;
end;

procedure TfrmSubscriptionsDEF.datSubscriptionAfterPost(DataSet: TDataSet);
begin
  FID := DataSet.FieldByName('ID').AsInteger;

  datSubscriptionUsers.Close;
  datSubscriptionUsers.ParamByName('SubscriptionID').Value := FID;
  datSubscriptionUsers.Open;
end;

procedure TfrmSubscriptionsDEF.datSubscriptionUsersNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('SubscriptionID').AsInteger := FID;
  DataSet.FieldByName('LoginDate').AsDateTime := Now;
  DataSet.FieldByName('LoginBy').AsString := FUserID;
end;

procedure TfrmSubscriptionsDEF.edtAmountPropertiesChange(Sender: TObject);
begin
  edtYearlyCost.Value :=  TcxCurrencyEdit(Sender).Value * FMultipler;
end;

procedure TfrmSubscriptionsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datSubscription.State in [dsEdit, dsinsert]) or
      (datSubscriptionUsers.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datSubscription.State in [dsEdit, dsInsert] then datSubscription.Post;
      if datSubscriptionUsers.State in [dsEdit, dsInsert] then datSubscriptionUsers.Post;
    end
    else
    begin
      datSubscription.Cancel;
      datSubscriptionUsers.Cancel;
    end;
  end;
end;

procedure TfrmSubscriptionsDEF.FormShow(Sender: TObject);
begin
  qryPeriods.Close;
  qryPeriods.Open();

  qryPayments.Close;
  qryPayments.Open();

  qryUsersActive.Close;
  qryUsersActive.Open();

  qryUsersAll.Close;
  qryUsersAll.Open();

  datSubscription.Close;
  datSubscription.ParamByName('ID').Value := FID;
  datSubscription.Open;

  if FID <> 0 then
  begin
    datSubscriptionUsers.Close;
    datSubscriptionUsers.ParamByName('SubscriptionID').Value := FID;
    datSubscriptionUsers.Open;
  end;

//  if FID = 0 then datSubscription.Insert;

  btnLoginInfo.Enabled :=
    (datSubscription.FieldByName('AdminUser').AsString = FUserID) or
     (Length(datSubscription.FieldByName('AdminUser').AsString) = 0);

  cbAdminUser.Enabled := btnLoginInfo.Enabled;
end;

procedure TfrmSubscriptionsDEF.Label11DblClick(Sender: TObject);
begin
  ShowMessage('Ask Jake');
end;

procedure TfrmSubscriptionsDEF.tvUsersCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmSubscriptionsDEF.tvUsersEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvUsersUserID then AAllow := True;
end;

end.


