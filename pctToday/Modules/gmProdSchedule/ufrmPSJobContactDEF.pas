unit ufrmPSJobContactDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxGraphics,
  cxLookAndFeelPainters, cxMemo, cxDBEdit, cxGroupBox, cxRadioGroup,
  cxDropDownEdit, cxCalendar, cxHyperLinkEdit, cxCheckBox, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxMaskEdit, cxControls, cxContainer,
  cxEdit, cxTextEdit, StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  PCTPageSetup, PCTPrintPreview, PCTPrint, ToolWin, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPSContainerLnk, DB, ADODB, cxLookAndFeels,
  Vcl.AppEvnts, System.UITypes, System.Actions, Vcl.ActnList;

type
  TfrmPSJobContactDEF = class(TForm)
    ToolBar1: TToolBar;
    tbSeparator1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlContactData: TJvCaptionPanel;
    gbCompanyData: TGroupBox;
    gbContactMailingAddress: TGroupBox;
    lblContactStreetNum: TLabel;
    lblContactStreetName: TLabel;
    lblSuitePOBox: TLabel;
    lblContactCity: TLabel;
    lblContactState: TLabel;
    lblContactZip: TLabel;
    edContactStreet_Number: TcxDBTextEdit;
    edContactStreet_Name: TcxDBTextEdit;
    edContactAddress2: TcxDBTextEdit;
    cbContactState: TcxDBComboBox;
    edContactZip: TcxDBTextEdit;
    cbContactCity: TcxDBLookupComboBox;
    cbContactPrimary: TcxDBCheckBox;
    GroupBox3: TGroupBox;
    lblEmail: TLabel;
    lblEmail2: TLabel;
    lblLinkedIn: TLabel;
    lblUnsubscribePrimaryEmail: TLabel;
    lblUnsubscribeAlternateEmail: TLabel;
    edEmail: TcxDBHyperLinkEdit;
    edEmail2: TcxDBHyperLinkEdit;
    edLinkedIn: TcxDBHyperLinkEdit;
    cbUnsubscribePrimaryEmail: TcxDBDateEdit;
    cbUnsubscribeAlternateEmail: TcxDBDateEdit;
    gbPhoneInformation: TGroupBox;
    lblOfficePhoneExt: TLabel;
    lblType: TLabel;
    Label1: TLabel;
    rgPrimaryContact: TcxDBRadioGroup;
    edFaxPhone: TcxDBMaskEdit;
    edOfficePhone: TcxDBMaskEdit;
    edCellPhone: TcxDBMaskEdit;
    edPhoneExt: TcxDBMaskEdit;
    edHomePhone: TcxDBMaskEdit;
    edOtherPhone: TcxDBMaskEdit;
    cbBestContactTime: TcxDBComboBox;
    cbOtherType: TcxDBComboBox;
    gbContactInformation: TGroupBox;
    lblContactSalutation: TLabel;
    lblContactFirstName: TLabel;
    lblContactLastName: TLabel;
    lblContactTitle: TLabel;
    lblGeneralComments: TLabel;
    edContactFirstName: TcxDBTextEdit;
    edContactLastName: TcxDBTextEdit;
    memoComments: TcxDBMemo;
    cbSalutation: TcxDBComboBox;
    cbContactTitle: TcxDBComboBox;
    dsContact: TDataSource;
    dsCities: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datContact: TADODataSet;
    qryCities: TADODataSet;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datContactNewRecord(DataSet: TDataSet);
    procedure datContactBeforePost(DataSet: TDataSet);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    FJobID: integer;
    FContactID: integer;
    FUserID: String;
    FContactType: String;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ContactID: integer read FContactID write FContactID;
    property UserID: String read FUserID write FUserID;
    property ContactType: String read FContactType write FContactType;
  end;

var
  frmPSJobContactDEF: TfrmPSJobContactDEF;

implementation

uses udmProdSchedule;

{$R *.dfm}

procedure TfrmPSJobContactDEF.acCancelExecute(Sender: TObject);
begin
  datContact.Cancel;
end;

procedure TfrmPSJobContactDEF.acSaveExecute(Sender: TObject);
begin
  if datContact.State in [dsEdit, dsInsert] then datContact.Post;
end;

procedure TfrmPSJobContactDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datContact.Active and (datContact.State in [dsinsert,dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmPSJobContactDEF.datContactBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('Last_Update_On').AsDateTime := Now;
  DataSet.FieldByName('Last_Update_By').AsString := FUserID;
end;

procedure TfrmPSJobContactDEF.datContactNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Job_Number').AsInteger := FJobID;
  DataSet.FieldByName('Contact_Type').AsString := 'Job';
  DataSet.FieldByName('LogIn_Date').AsDateTime := Now;
  DataSet.FieldByName('LogIn_By').AsString := FUserID;
end;

procedure TfrmPSJobContactDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datContact.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datContact.Post
    else
      datContact.Cancel;
  end;
end;

procedure TfrmPSJobContactDEF.FormShow(Sender: TObject);
begin
  qryCities.Close;
  qryCities.Open;

  datContact.Close;
  datContact.Parameters.ParamByName('ID').Value := FContactID;
  datContact.Open;

  //LOCK DOWN IF CONTRACTOR
  if FContactType = 'Contractor' then pnlContactData.Enabled := False;
end;

end.
