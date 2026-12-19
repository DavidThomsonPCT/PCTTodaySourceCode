unit ufrmApplianceMarginComments;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Data.DB, Data.Win.ADODB,
  cxTextEdit, cxMemo, cxDBEdit, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, System.UITypes;

type
  TfrmApplianceMarginComments = class(TForm)
    pnlComments: TJvCaptionPanel;
    pnlToolBar: TPanel;
    edtComments: TcxDBMemo;
    datComments: TADODataSet;
    dsComments: TDataSource;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datCommentsNewRecord(DataSet: TDataSet);
  private
    FApplianceID: integer;
    procedure SetApplianceID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property ApplianceID: integer read FApplianceID write SetApplianceID;
  end;

var
  frmApplianceMarginComments: TfrmApplianceMarginComments;

implementation

{$R *.dfm}

uses udmApplianceMarginReport;

{ TfrmApplianceMarginComments }

procedure TfrmApplianceMarginComments.acCancelExecute(Sender: TObject);
begin
  if datComments.State in [dsEdit, dsInsert] then datComments.Cancel;
end;

procedure TfrmApplianceMarginComments.acSaveExecute(Sender: TObject);
begin
  if datComments.State in [dsEdit, dsInsert] then datComments.Post;
end;

procedure TfrmApplianceMarginComments.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  if (datComments.Active)  then
  begin
    acCancel.Enabled :=
      ((datComments.State in [dsEdit, dsInsert]));

    acSave.Enabled :=
      ((datComments.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmApplianceMarginComments.datCommentsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('App_Job_ID').AsInteger := FApplianceID;
end;

procedure TfrmApplianceMarginComments.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datComments.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datComments.Post
    else
      datComments.Cancel;
  end;
end;

procedure TfrmApplianceMarginComments.FormShow(Sender: TObject);
begin
  datComments.Close;
  datComments.Parameters.ParamByName('ApplianceID').Value := FApplianceID;
  datComments.Open;
end;

procedure TfrmApplianceMarginComments.SetApplianceID(const Value: integer);
begin
  FApplianceID := Value;
end;

end.
