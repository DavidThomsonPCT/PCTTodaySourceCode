unit ufrmJobFolderLinkDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxTextEdit, cxDBEdit, Data.DB, Data.Win.ADODB, Vcl.StdCtrls,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, dxUIAClasses, AdvEdit, AdvEdBtn,
  AdvDirectoryEdit, JvBaseDlg, JvSelectDirectory, System.ImageList, Vcl.ImgList,
  cxImageList, FolderDialog, System.UITypes;

type
  TfrmJobFolderLinkDEF = class(TForm)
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
    datPCJobData: TADODataSet;
    dsPCJobData: TDataSource;
    cxDBTextEdit1: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datPCJobDataBeforePost(DataSet: TDataSet);
  private
    FJobID: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
  end;

var
  frmJobFolderLinkDEF: TfrmJobFolderLinkDEF;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmJobFolderLinkDEF.acCancelExecute(Sender: TObject);
begin
  datPCJobData.Cancel;
end;

procedure TfrmJobFolderLinkDEF.acSaveExecute(Sender: TObject);
begin
  if datPCJobData.State in [dsInsert,dsEdit] then datPCJobData.Post;
end;

procedure TfrmJobFolderLinkDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datPCJobData.Active and (datPCJobData.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmJobFolderLinkDEF.datPCJobDataBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('JobFolderLink').AsString) = 0 then
  begin
    MessageDlg('Job Folder Link cannot be empty.', mtError, [mbOK], 0);
    Abort;
  end;


  DataSet.FieldByName('JobFolderLink').AsString :=
    StringReplace(DataSet.FieldByName('JobFolderLink').AsString,
      'J:\',
      '\\PCT-FS1\Job Folders\',[]);

  DataSet.FieldByName('JobFolderLink').AsString :=
    StringReplace(DataSet.FieldByName('JobFolderLink').AsString,
      'Y:\',
      '\\PCT-FS1\FS01$\Departments\Sales\Production\',[]);

end;

procedure TfrmJobFolderLinkDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datPCJobData.State in [dsInsert,dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datPCJobData.Post
    else
      datPCJobData.Cancel;
  end;
end;

procedure TfrmJobFolderLinkDEF.FormShow(Sender: TObject);
begin
  datPCJobData.Close;
  datPCJobData.Parameters.ParamByName('JobID').Value := FJobID;
  datPCJobData.Open;
end;

end.
