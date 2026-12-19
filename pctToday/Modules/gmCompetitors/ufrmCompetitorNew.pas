unit ufrmCompetitorNew;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Vcl.StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxDropDownEdit, cxCalendar, cxCurrencyEdit, cxHyperLinkEdit, cxMaskEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, System.UITypes, dxUIAClasses;

type
  TfrmCompetitorNew = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    datCompetitor: TADODataSet;
    dsCompetitor: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlCompetitorInfo: TJvCaptionPanel;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    edtCompanyName: TcxDBTextEdit;
    edtStreetNumber: TcxDBTextEdit;
    edtAddress: TcxDBTextEdit;
    cbCity: TcxDBLookupComboBox;
    edtState: TcxDBTextEdit;
    cxDBHyperLinkEdit1: TcxDBHyperLinkEdit;
    edOfficePhone: TcxDBMaskEdit;
    edtOwnerName: TcxDBTextEdit;
    edtLoggedBy: TcxDBTextEdit;
    edtLoggedDate: TcxDBDateEdit;
    cbProductLine: TcxDBComboBox;
    qryCities: TADODataSet;
    dsCities: TDataSource;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datCompetitorNewRecord(DataSet: TDataSet);
    procedure datCompetitorAfterPost(DataSet: TDataSet);
  private
    FUserID: String;
    FCompetitorID: integer;
    procedure SetUserID(const Value: String);
    procedure SetCompetitorID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write SetUserID;
    property CompetitorID: integer read FCompetitorID write SetCompetitorID;
  end;

var
  frmCompetitorNew: TfrmCompetitorNew;

implementation

{$R *.dfm}

{ TfrmNewCompetitor }

procedure TfrmCompetitorNew.acCancelExecute(Sender: TObject);
begin
  datCompetitor.Cancel;
end;

procedure TfrmCompetitorNew.acNewExecute(Sender: TObject);
begin
  if datCompetitor.State in [dsEdit, dsInsert] then datCompetitor.Post;
  datCompetitor.Insert;
end;

procedure TfrmCompetitorNew.acSaveExecute(Sender: TObject);
begin
  if datCompetitor.State in [dsEdit, dsInsert] then datCompetitor.Post;
end;

procedure TfrmCompetitorNew.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datCompetitor.Active and (datCompetitor.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmCompetitorNew.datCompetitorAfterPost(DataSet: TDataSet);
begin
  FCompetitorID  := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmCompetitorNew.datCompetitorNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmCompetitorNew.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCompetitor.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datCompetitor.Post;
    end;
  end;
end;

procedure TfrmCompetitorNew.FormShow(Sender: TObject);
begin
  qryCities.Close;
  qryCities.Open;

  datCompetitor.Close;
  datCompetitor.Parameters.ParamByName('CompetitorID').Value := FCompetitorID;
  datCompetitor.Open;
//  if datCompetitor.RecordCount = 0 then datCompetitor.Insert;
end;

procedure TfrmCompetitorNew.SetCompetitorID(const Value: integer);
begin
  FCompetitorID := Value;
end;

procedure TfrmCompetitorNew.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
