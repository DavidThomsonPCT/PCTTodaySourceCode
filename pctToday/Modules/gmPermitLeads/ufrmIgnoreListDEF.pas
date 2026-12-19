unit ufrmIgnoreListDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes;

type
  TfrmIgnoreListDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datIgnoreList: TADODataSet;
    dsIgnoreList: TDataSource;
    ToolButton1: TToolButton;
    pnlReason: TJvCaptionPanel;
    edtReason: TcxDBMemo;
    Label1: TLabel;
    Requirement: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edtLoggedBy: TcxDBTextEdit;
    edtLoggedDate: TcxDBDateEdit;
    qryPermitContractorList: TADODataSet;
    dsPermitContractorList: TDataSource;
    edtPermitContractorName: TcxDBTextEdit;
    btnRemovefromList: TButton;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datIgnoreListBeforePost(DataSet: TDataSet);
    procedure datIgnoreListNewRecord(DataSet: TDataSet);
    procedure btnRemovefromListClick(Sender: TObject);
  private
    FPermitContractorName: string;
    FUserID: String;
    procedure SetPermitContractorName(const Value: String);
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property PermitContractorName: string read FPermitContractorName write SetPermitContractorName;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmIgnoreListDEF: TfrmIgnoreListDEF;

implementation

uses uGasBinder, udmJobLeads;

{$R *.dfm}

procedure TfrmIgnoreListDEF.acCancelExecute(Sender: TObject);
begin
  datIgnoreList.Cancel;
end;

procedure TfrmIgnoreListDEF.acSaveExecute(Sender: TObject);
begin
  if datIgnoreList.State in [dsEdit, dsInsert] then datIgnoreList.Post;
end;

procedure TfrmIgnoreListDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datIgnoreList.Active and (datIgnoreList.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmIgnoreListDEF.btnRemovefromListClick(Sender: TObject);
begin
  if (MessageDlg('You sure?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    datIgnoreList.Delete;
    Close;
  end;
end;

procedure TfrmIgnoreListDEF.datIgnoreListBeforePost(
  DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Reason').AsString) = 0 then
  begin
    MessageDlg('Please enter a Reason.', mtError, [mbOK], 0);
    edtReason.SetFocus;
    Abort;
  end;
end;

procedure TfrmIgnoreListDEF.datIgnoreListNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmIgnoreListDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datIgnoreList.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datIgnoreList.Post
    else
      datIgnoreList.Cancel;
  end;
end;

procedure TfrmIgnoreListDEF.FormShow(Sender: TObject);
begin
  datIgnoreList.Close;
  datIgnoreList.Parameters.ParamByName('PermitContractorName').Value := FPermitContractorName;
  datIgnoreList.Open;

  if FPermitContractorName = '' then datIgnoreList.Insert;
end;

procedure TfrmIgnoreListDEF.SetPermitContractorName(const Value: string);
begin
  FPermitContractorName := Value;
end;

procedure TfrmIgnoreListDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.



