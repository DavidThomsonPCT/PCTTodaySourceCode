unit ufrmRFAEmailRecipientsDEF;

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
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxDBLookupComboBox, dxUIAClasses, cxImageComboBox;

type
  TfrmRFAEmailRecipientsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsRFAEmailRecipients: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    pnlRFAEmailRecipients: TJvCaptionPanel;
    datRFAEmailRecipients: TFDQuery;
    qrySalesReps: TFDQuery;
    qryUsers: TFDQuery;
    dsSalesReps: TDataSource;
    dsUsers: TDataSource;
    tvEmails: TcxGridDBTableView;
    lvEmails: TcxGridLevel;
    grdEmails: TcxGrid;
    tvEmailsID: TcxGridDBColumn;
    tvEmailsSalesRep: TcxGridDBColumn;
    tvEmailsUserID: TcxGridDBColumn;
    datRFAEmailRecipientsID: TFDAutoIncField;
    datRFAEmailRecipientsSalesRep: TStringField;
    datRFAEmailRecipientsUserID: TStringField;
    datRFAEmailRecipientsEmail: TStringField;
    tvEmailsEmail: TcxGridDBColumn;
    datRFAEmailRecipientsSalesRepName: TStringField;
    tvEmailsSalesRepName: TcxGridDBColumn;
    tvEmailsIsCustomerService: TcxGridDBColumn;
    datRFAEmailRecipientsIsCustomerService: TBooleanField;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure edtClosedDatePropertiesChange(Sender: TObject);
    procedure datBeforePost(DataSet: TDataSet);
    procedure tvEmailsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FSalesRep: String;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property SalesRep: String read FSalesRep write FSalesRep;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmRFAEmailRecipientsDEF: TfrmRFAEmailRecipientsDEF;

implementation

uses udmRFAEmailRecipients;

{$R *.dfm}

procedure TfrmRFAEmailRecipientsDEF.acCancelExecute(Sender: TObject);
begin
  datRFAEmailRecipients.Cancel;
end;

procedure TfrmRFAEmailRecipientsDEF.acNewExecute(Sender: TObject);
begin
  if datRFAEmailRecipients.State in [dsEdit, dsInsert] then datRFAEmailRecipients.Post;
  datRFAEmailRecipients.Insert;
//  edtDescription.SetFocus;
end;

procedure TfrmRFAEmailRecipientsDEF.acSaveExecute(Sender: TObject);
begin
  if datRFAEmailRecipients.State in [dsEdit, dsInsert] then datRFAEmailRecipients.Post;
end;

procedure TfrmRFAEmailRecipientsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datRFAEmailRecipients.Active and (datRFAEmailRecipients.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmRFAEmailRecipientsDEF.datBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('ClosedDate').IsNull then
    DataSet.FieldByName('ClosedBy').Clear;
end;

procedure TfrmRFAEmailRecipientsDEF.edtClosedDatePropertiesChange(
  Sender: TObject);
begin
//  if Length(edtDate.Text) = 0 then
//    edtClosedBy.Clear
//  else
//    edtClosedBy.Text := FUserID;
end;

procedure TfrmRFAEmailRecipientsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datRFAEmailRecipients.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datRFAEmailRecipients.Post
    else
      datRFAEmailRecipients.Cancel;
  end;
end;

procedure TfrmRFAEmailRecipientsDEF.FormShow(Sender: TObject);
begin
  datRFAEmailRecipients.Close;
  datRFAEmailRecipients.ParamByName('SalesRep').AsString := FSalesRep;
  datRFAEmailRecipients.Open;

  if FSalesRep = '' then datRFAEmailRecipients.Insert;
end;

procedure TfrmRFAEmailRecipientsDEF.tvEmailsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvEmailsSalesRep) or
      (AItem = tvEmailsUserID) or
       (AItem = tvEmailsIsCustomerService) then AAllow := True;
end;

end.



