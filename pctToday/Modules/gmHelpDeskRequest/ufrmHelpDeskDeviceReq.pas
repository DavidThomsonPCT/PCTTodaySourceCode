unit ufrmHelpDeskDeviceReq;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSCore, dxPSContainerLnk, cxCurrencyEdit, cxDBEdit, ExtCtrls, cxMemo,
  cxCheckBox, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, PCTPrintPreview, PCTPrint, ComCtrls, ToolWin, Menus,
  JvMenus, JvComponentBase, JvSystemPopup, JvExControls, JvGradient,
  cxGraphics, uGASBinder, cxLookAndFeels, cxLookAndFeelPainters,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, cxClasses, dxPSLbxLnk,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, Data.DB, Data.Win.ADODB, dxPSPrVwAdv,
  dxPSPrVwRibbon, Vcl.AppEvnts, System.UITypes, System.Actions, Vcl.ActnList,
  System.StrUtils, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  dxUIAClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmHelpDeskDeviceReq = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    ToolButton2: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    lblReqDate: TLabel;
    lblUserName: TLabel;
    lblDepartment: TLabel;
    lblPhoneNum: TLabel;
    lblIMEI: TLabel;
    lblCheck2: TLabel;
    lblServices: TLabel;
    Label1: TLabel;
    edRequestDT: TcxDBDateEdit;
    edDepartment: TcxDBTextEdit;
    edPhoneNum: TcxDBTextEdit;
    edIMEINum: TcxDBTextEdit;
    memAddDevice: TcxDBMemo;
    cbEmail: TcxDBCheckBox;
    cbDropBox: TcxDBCheckBox;
    cbCometTracker: TcxDBCheckBox;
    JvCaptionPanel2: TJvCaptionPanel;
    sbUserSig: TShape;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    lblUserSig: TLabel;
    lblUserSigDT: TLabel;
    lblMgrSig: TLabel;
    lblMgrSigDT: TLabel;
    JvCaptionPanel3: TJvCaptionPanel;
    sbApprovalSig: TShape;
    lblPlan: TLabel;
    lblEmpPay: TLabel;
    lblPhoneModel: TLabel;
    lblPhoneCost: TLabel;
    lblCostPerMonth: TLabel;
    lblActivationTech: TLabel;
    lblActivationDT: TLabel;
    lblEmailTech: TLabel;
    lblEmailDT: TLabel;
    lblDropBoxTech: TLabel;
    lblDropBoxDT: TLabel;
    lblCometTech: TLabel;
    lblCometDT: TLabel;
    lblConApprovalSig: TLabel;
    lblConSigDT: TLabel;
    edMobilePlan: TcxDBTextEdit;
    cbEmpPayDeduct: TcxDBCurrencyEdit;
    edPhoneModelNum: TcxDBTextEdit;
    cbCostPerMonth: TcxDBCurrencyEdit;
    cbPhoneCost: TcxDBCurrencyEdit;
    edActivationTech: TcxDBTextEdit;
    edActivationDT: TcxDBDateEdit;
    edEmailTech: TcxDBTextEdit;
    edEmailDT: TcxDBDateEdit;
    edDropBoxTech: TcxDBTextEdit;
    edDropBoxDT: TcxDBDateEdit;
    edCometTech: TcxDBTextEdit;
    edCometDT: TcxDBDateEdit;
    cbRequest: TcxDBComboBox;
    Label21: TLabel;
    lblNote: TLabel;
    cbClosedDate: TcxDBDateEdit;
    Label22: TLabel;
    dsDevice: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    dsRequestedBy: TDataSource;
    cbRequestedBy: TcxDBLookupComboBox;
    datDevice: TFDQuery;
    qryRequestedBy: TFDQuery;
    spSendSQLEmail: TFDStoredProc;
    qryRecipients: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure SendEmail;
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datDeviceBeforePost(DataSet: TDataSet);
    procedure datDeviceAfterPost(DataSet: TDataSet);
  private
    FDeviceRequestID: integer;
    FCaller: String;
    { Private declarations }
  public
    { Public declarations }
    property DeviceRequestID: integer read FDeviceRequestID write FDeviceRequestID;
    property Caller: String read FCaller write FCaller;
  end;

var
  frmHelpDeskDeviceReq: TfrmHelpDeskDeviceReq;

implementation

uses udmHelpDeskRequest, udmGasBinder;

{$R *.dfm}

procedure TfrmHelpDeskDeviceReq.acCancelExecute(Sender: TObject);
begin
  datDevice.Cancel;
end;

procedure TfrmHelpDeskDeviceReq.acSaveExecute(Sender: TObject);
begin
  if datDevice.State in [dsEdit, dsinsert] then datDevice.Post;
  if FCaller = 'Device Request' then SendEmail;
end;

procedure TfrmHelpDeskDeviceReq.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datDevice.Active and (datDevice.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmHelpDeskDeviceReq.datDeviceAfterPost(DataSet: TDataSet);
begin
  FDeviceRequestID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmHelpDeskDeviceReq.datDeviceBeforePost(DataSet: TDataSet);
begin
  if (DataSet.FieldByName('Request').IsNull) or
      (Length(DataSet.FieldByName('RequestedBy').AsString) = 0) or
        (Length(DataSet.FieldByName('Dept').AsString) = 0) or
          (Length(DataSet.FieldByName('Request').AsString) = 0) then
  begin
    MessageDlg('Please fill out all ''User/Device Information'' fields.', mtError, [mbOK],0);
    Abort
  end;
end;

procedure TfrmHelpDeskDeviceReq.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datDevice.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datDevice.Post;
    end;
  end;
end;

procedure TfrmHelpDeskDeviceReq.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  qryRequestedBy.Close;
  qryRequestedBy.Open;

  if FCaller = 'Device Request' then
  begin
     JvCaptionPanel2.Visible  := False;
     JvCaptionPanel3.Visible  := False;
     PCTPrint1.Visible        := False;
     PCTPrintPreview1.Visible := False;
     ToolButton2.Visible      := False;
     Self.Height := Self.Height -697;
  end
  else
  begin
    if FCaller = 'Help Desk Mobile' then
    begin
       JvCaptionPanel2.Visible  := True;
       JvCaptionPanel3.Visible  := True;
       PCTPrint1.Visible        := True;
       PCTPrintPreview1.Visible := True;
       ToolButton2.Visible      := True;
//     frmHelpDeskDeviceReq.Height := frmHelpDeskDeviceReq.Height -0;
     end;
  end;

  datDevice.Close;
  datDevice.ParamByName('DeviceRequestID').Asinteger := FDeviceRequestID;
  datDevice.Open;
end;

procedure TfrmHelpDeskDeviceReq.SendEmail;
var
  slBody, slAttachments: TStringList;
  sRecipients, sSubject: String;
begin
  sRecipients   := '';
  slBody        := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject      := 'New Mobile Device Request from:' + Copy(cbRequestedBy.Text, 1, 30);

  // send to Help Desk email directly

  qryRecipients.Close;
  qryRecipients.ParamByName('FullName').AsString := 'Help Desk';
  qryRecipients.Open();
  if qryRecipients.RecordCount > 0 then
    sRecipients := sRecipients+dmgasBinder.qrySearch1.FieldByName('email').AsString+';'
  else
  begin
    FreeAndNil(slBody);
    FreeAndNil(slAttachments);
    exit;  // no email address for recepient
  end;

  // body
  with slBody do
  begin
    Add('<br>');
    Add('A New Help Desk Ticket has been submitted for: ' + cbRequestedBy.Text+'<br>');
    Add('<br>');
    Add('Ticket Information:'+'<br>');
    Add('    Ticket # ' + IntToStr(FDeviceRequestID)+'<br>');
    Add('    Service Requested: ' + cbRequest.Text+'<br>');
    Add('    Target Date: ' + edRequestDT.Text+'<br>');
    Add('<br>');
    Add('====================================================================<br>');
  end;  // with Body

  // attachments  NONE

  SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);  // send email

  FreeAndNil(slBody);
  FreeAndNil(slAttachments);
end;


procedure TfrmHelpDeskDeviceReq.SendSQLEmail(lstRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
begin
  if ContainsText(dmGasBinder.sServer,'SQLPROD') then
  begin
    spSendSQLEmail.ParamByName('@USER').Value := gasBinder.UserID;
    spSendSQLEmail.ParamByName('@SUBJECT').Value := sSubject;
    spSendSQLEmail.ParamByName('@RECIPIENTS').Value := lstRecipients;
    spSendSQLEmail.ParamByName('@HTMLBODY').Value := slBody.Text;
    spSendSQLEmail.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
    spSendSQLEmail.ExecProc;
  end;
end;

end.
