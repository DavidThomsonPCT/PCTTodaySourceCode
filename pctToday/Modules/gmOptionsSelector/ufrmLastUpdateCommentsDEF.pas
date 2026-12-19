unit ufrmLastUpdateCommentsDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxMemo, cxDBEdit, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  System.Actions, Vcl.ActnList, System.UITypes;

type
  TfrmLastUpdateCommentsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnNewVersion: TToolButton;
    ToolButton1: TToolButton;
    btnAdmin: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datComments: TFDQuery;
    dsComments: TDataSource;
    mComments: TcxDBMemo;
    procedure dsCommentsUpdateData(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datCommentsBeforePost(DataSet: TDataSet);
  private
    FJobID: integer;
    FUserID: String;
    FSaved: boolean;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
    property Saved: boolean read FSaved write FSaved;
  end;

var
  frmLastUpdateCommentsDEF: TfrmLastUpdateCommentsDEF;

implementation

{$R *.dfm}

uses udmOptionsSelector;

procedure TfrmLastUpdateCommentsDEF.acCancelExecute(Sender: TObject);
begin
  datComments.Cancel;
  Close;
end;

procedure TfrmLastUpdateCommentsDEF.acSaveExecute(Sender: TObject);
begin
  if datComments.State in [dsInsert,dsEdit] then datComments.Post;
  if FSaved then Close;
end;

procedure TfrmLastUpdateCommentsDEF.datCommentsBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('LastUpdatedDate').AsDateTime := Now;
  DataSet.FieldByName('LastUpdateBy').AsString := FUserID;
  FSaved := True;
  if Length(DataSet.FieldByName('LastUpdateComments').AsString) = 0 then
  begin
    MessageDlg('Please enter some Comments.', mtWarning, [mbOK], 0);
    FSaved := False;
    Abort;
  end;
end;

procedure TfrmLastUpdateCommentsDEF.dsCommentsUpdateData(Sender: TObject);
begin
  acSave.Enabled := datComments.Active and (datComments.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmLastUpdateCommentsDEF.FormShow(Sender: TObject);
begin
  FSaved := False;
  datComments.Close;
  datComments.ParamByName('JobID').AsInteger := FJobID;
  datComments.Open();
end;

end.
