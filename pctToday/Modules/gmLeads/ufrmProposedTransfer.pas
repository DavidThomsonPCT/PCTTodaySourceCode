unit ufrmProposedTransfer;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB, Data.Win.ADODB,
  cxTextEdit, cxMemo, cxDBEdit, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, System.UITypes, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxCalendar, Vcl.StdCtrls;

type
  TfrmProposedTransfer = class(TForm)
    pnlComments: TJvCaptionPanel;
    pnlToolBar: TPanel;
    edtComments: TcxDBMemo;
    datProposed: TADODataSet;
    dsProposed: TDataSource;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    edtProposedSalesRep: TcxDBLookupComboBox;
    qrySalesRep: TADODataSet;
    dsSalesRep: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    edtLoggedBy: TcxDBTextEdit;
    edtLoggedDate: TcxDBDateEdit;
    pnlContractorInfo: TJvCaptionPanel;
    qryContractorInfo: TADODataSet;
    dsContractorInfo: TDataSource;
    Label5: TLabel;
    Label6: TLabel;
    edtName: TcxDBTextEdit;
    edtSalesPerson: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datProposedNewRecord(DataSet: TDataSet);
  private
    FContractorID: integer;
    FUserID: String;
    procedure SetContractorID(const Value: integer);
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write SetContractorID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmProposedTransfer: TfrmProposedTransfer;

implementation

{$R *.dfm}

uses udmLeads;

{ TfrmProposedTransfer }

procedure TfrmProposedTransfer.acCancelExecute(Sender: TObject);
begin
  if datProposed.State in [dsEdit, dsInsert] then datProposed.Cancel;
end;

procedure TfrmProposedTransfer.acSaveExecute(Sender: TObject);
begin
  if datProposed.State in [dsEdit, dsInsert] then datProposed.Post;
end;

procedure TfrmProposedTransfer.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  if (datProposed.Active)  then
  begin
    acCancel.Enabled :=
      ((datProposed.State in [dsEdit, dsInsert]));

    acSave.Enabled :=
      ((datProposed.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmProposedTransfer.datProposedNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ContractorID').AsInteger := FContractorID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmProposedTransfer.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datProposed.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datProposed.Post
    else
      datProposed.Cancel;
  end;
end;

procedure TfrmProposedTransfer.FormShow(Sender: TObject);
begin
  qrySalesRep.Close;
  qrySalesRep.Open;

  qryContractorInfo.Close;
  qryContractorInfo.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryContractorInfo.Open;

  datProposed.Close;
  datProposed.Parameters.ParamByName('ContractorID').Value := FContractorID;
  datProposed.Open;
end;

procedure TfrmProposedTransfer.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmProposedTransfer.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
