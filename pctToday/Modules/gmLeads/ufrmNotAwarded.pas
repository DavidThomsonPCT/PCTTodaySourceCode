unit ufrmNotAwarded;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Data.DB, Data.Win.ADODB, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMemo, cxDBEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxTextEdit, Vcl.StdCtrls, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox;

type
  TfrmNotAwarded = class(TForm)
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlReview: TJvCaptionPanel;
    datReviewed: TADODataSet;
    dsReviewed: TDataSource;
    Label1: TLabel;
    edtNotAwardedReviewBy: TcxDBTextEdit;
    Label2: TLabel;
    edtNotAwardedReviewDate: TcxDBDateEdit;
    Label3: TLabel;
    mNotAwardedReviewComments: TcxDBMemo;
    qryReviewReason: TADODataSet;
    dsReviewReason: TDataSource;
    cbNotAwardedReviewReasonID: TcxDBLookupComboBox;
    Label4: TLabel;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datReviewedNewRecord(DataSet: TDataSet);
    procedure datReviewedAfterEdit(DataSet: TDataSet);
    procedure datReviewedBeforePost(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: string;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmNotAwarded: TfrmNotAwarded;

implementation

{$R *.dfm}

uses udmLeads;

procedure TfrmNotAwarded.acCancelExecute(Sender: TObject);
begin
  datReviewed.Cancel;
end;

procedure TfrmNotAwarded.acSaveExecute(Sender: TObject);
begin
  if datReviewed.State in [dsEdit,dsInsert] then datReviewed.Post;
end;

procedure TfrmNotAwarded.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datReviewed.Active and (datReviewed.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmNotAwarded.datReviewedAfterEdit(DataSet: TDataSet);
begin
  if DataSet.FieldByName('NotAwardedReviewDate').IsNull then
  begin
    DataSet.FieldByName('NotAwardedReviewBy').AsString := FUserID;
    DataSet.FieldByName('NotAwardedReviewDate').AsDateTime := Now;
  end;
end;

procedure TfrmNotAwarded.datReviewedBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('NotAwardedReviewReasonID').IsNull then
  begin
    MessageDlg('Please select a Review Reason.', mtError, [mbOK], 0);
    cbNotAwardedReviewReasonID.SetFocus;
  end;

  if Length(DataSet.FieldByName('NotAwardedReviewComments').AsString) = 0 then
  begin
    MessageDlg('Please enter a Review Comment.', mtError, [mbOK], 0);
    mNotAwardedReviewComments.SetFocus;
  end;
end;

procedure TfrmNotAwarded.datReviewedNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Jobnum').AsInteger := FJobID;
  DataSet.FieldByName('NotAwardedReviewBy').AsString := FUserID;
  DataSet.FieldByName('NotAwardedReviewDate').AsDateTime := Now;
end;

procedure TfrmNotAwarded.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datReviewed.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datReviewed.Post;
    end;
  end;
end;

procedure TfrmNotAwarded.FormShow(Sender: TObject);
begin
  qryReviewReason.Close;
  qryReviewReason.Open;

  datReviewed.Close;
  datReviewed.Parameters.ParamByName('JobID').Value := FJobID;
  datReviewed.Open;
end;

end.
