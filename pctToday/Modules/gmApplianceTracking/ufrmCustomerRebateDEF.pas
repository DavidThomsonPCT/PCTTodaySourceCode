unit ufrmCustomerRebateDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB,
  cxTextEdit, cxDBEdit, Vcl.StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, System.Actions, Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, cxMemo, cxCurrencyEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmCustomerRebateDEF = class(TForm)
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlJobInfo: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    edtJobNum: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtJobLocation: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    edtSalesInitials: TcxDBTextEdit;
    Label6: TLabel;
    edtPart: TcxDBTextEdit;
    Label7: TLabel;
    edtBuyer: TcxDBTextEdit;
    Label8: TLabel;
    edtOwner: TcxDBTextEdit;
    dsJobInfo: TDataSource;
    dsApplianceJobs: TDataSource;
    pnlApplianceInfo: TJvCaptionPanel;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    edtFinalizedDate: TcxDBDateEdit;
    Label9: TLabel;
    edtFinalizedAmount: TcxDBCurrencyEdit;
    Label10: TLabel;
    Label11: TLabel;
    edtDeliveryInstallScheduled: TcxDBDateEdit;
    Label12: TLabel;
    edtDeliveryInstallComplete: TcxDBDateEdit;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    edtRebateSent: TcxDBDateEdit;
    edtSpiffSent: TcxDBDateEdit;
    edtSpiffReceived: TcxDBDateEdit;
    edtSpiffAmount: TcxDBCurrencyEdit;
    mRebateComment: TcxDBMemo;
    mSpiffComment: TcxDBMemo;
    Label19: TLabel;
    edtClosedByRebate: TcxDBDateEdit;
    qryJobInfo: TFDQuery;
    datApplianceJobs: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FJobID: integer;
    FApplianceID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ApplianceID: integer read FApplianceID write FApplianceID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmCustomerRebateDEF: TfrmCustomerRebateDEF;

implementation

{$R *.dfm}

uses udmApplianceTracking;

procedure TfrmCustomerRebateDEF.acCancelExecute(Sender: TObject);
begin
  datApplianceJobs.Cancel;
end;

procedure TfrmCustomerRebateDEF.acSaveExecute(Sender: TObject);
begin
  datApplianceJobs.Post;
end;

procedure TfrmCustomerRebateDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datApplianceJobs.Active and (datApplianceJobs.State in [dsEdit, dsInsert]);
  acCancel.Enabled := datApplianceJobs.Active and (datApplianceJobs.State in [dsEdit, dsInsert]);
end;

procedure TfrmCustomerRebateDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datApplianceJobs.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datApplianceJobs.Post;
    end
    else
    begin
      datApplianceJobs.Cancel;
    end;
  end;
end;

procedure TfrmCustomerRebateDEF.FormShow(Sender: TObject);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open;

  datApplianceJobs.Close;
  datApplianceJobs.ParamByName('ApplianceID').AsInteger := FApplianceID;
  datApplianceJobs.Open;
end;

end.
