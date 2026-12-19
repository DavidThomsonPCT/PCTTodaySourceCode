unit ufrmProjectFolderLinkDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxTextEdit, cxDBEdit, Data.DB, Data.Win.ADODB, Vcl.StdCtrls,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, System.UITypes, dxUIAClasses;

type
  TfrmProjectFolderLinkDEF = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlMain: TPanel;
    Label1: TLabel;
    datProductProjects: TADODataSet;
    dsProductProjects: TDataSource;
    edtProjectFolderLink: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datProductProjectsBeforePost(DataSet: TDataSet);
  private
    FProjectID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
  end;

var
  frmProjectFolderLinkDEF: TfrmProjectFolderLinkDEF;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmProjectFolderLinkDEF.acCancelExecute(Sender: TObject);
begin
  datProductProjects.Cancel;
end;

procedure TfrmProjectFolderLinkDEF.acSaveExecute(Sender: TObject);
begin
  if datProductProjects.State in [dsInsert,dsEdit] then datProductProjects.Post;
end;

procedure TfrmProjectFolderLinkDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datProductProjects.Active and (datProductProjects.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProjectFolderLinkDEF.datProductProjectsBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('ProjectFolderLink').AsString) = 0 then
  begin
    MessageDlg('Job Folder Link cannot be empty.', mtError, [mbOK], 0);
    Abort;
  end;

  DataSet.FieldByName('ProjectFolderLink').AsString :=
    StringReplace(DataSet.FieldByName('ProjectFolderLink').AsString,
      'J:\',
      '\\PCT-FS1\Job Folders\',[]);
end;

procedure TfrmProjectFolderLinkDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datProductProjects.State in [dsInsert,dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datProductProjects.Post
    else
      datProductProjects.Cancel;
  end;
end;

procedure TfrmProjectFolderLinkDEF.FormShow(Sender: TObject);
begin
  datProductProjects.Close;
  datProductProjects.Parameters.ParamByName('ProjectID').Value := FProjectID;
  datProductProjects.Open;
end;

end.
