unit ufrmConstructionDocsLinkDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxTextEdit, cxDBEdit, Data.DB, Data.Win.ADODB, Vcl.StdCtrls,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, dxUIAClasses, AdvEdit, AdvEdBtn,
  AdvDirectoryEdit, JvBaseDlg, JvSelectDirectory, System.ImageList, Vcl.ImgList,
  cxImageList, FolderDialog, System.UITypes, cxHyperLinkEdit;

type
  TfrmConstructionDocsLinkDEF = class(TForm)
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
    datPCProjectData: TADODataSet;
    dsPCProjectData: TDataSource;
    edtConstructionDocs: TcxDBHyperLinkEdit;
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datPCProjectDataNewRecord(DataSet: TDataSet);
  private
    FJobID: integer;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
  end;

var
  frmConstructionDocsLinkDEF: TfrmConstructionDocsLinkDEF;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmConstructionDocsLinkDEF.acCancelExecute(Sender: TObject);
begin
  datPCProjectData.Cancel;
end;

procedure TfrmConstructionDocsLinkDEF.acSaveExecute(Sender: TObject);
begin
  if datPCProjectData.State in [dsInsert,dsEdit] then datPCProjectData.Post;
end;

procedure TfrmConstructionDocsLinkDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datPCProjectData.Active and (datPCProjectData.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmConstructionDocsLinkDEF.datPCProjectDataNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
end;

procedure TfrmConstructionDocsLinkDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datPCProjectData.State in [dsInsert,dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datPCProjectData.Post
    else
      datPCProjectData.Cancel;
  end;
end;

procedure TfrmConstructionDocsLinkDEF.FormShow(Sender: TObject);
begin
  datPCProjectData.Close;
  datPCProjectData.Parameters.ParamByName('JobID').Value := FJobID;
  datPCProjectData.Open;
end;

end.
