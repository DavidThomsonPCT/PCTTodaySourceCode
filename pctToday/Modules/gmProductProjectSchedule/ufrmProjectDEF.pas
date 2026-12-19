unit ufrmProjectDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit, cxDBEdit,
  Vcl.StdCtrls, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.ComCtrls, Vcl.ToolWin, System.UITypes;

type
  TfrmProjectDEF = class(TForm)
    pnlProject: TJvCaptionPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    datProductProjects: TFDQuery;
    dsProductProjects: TDataSource;
    qryBuilders: TFDQuery;
    dsBuilders: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    edtProjectName: TcxDBTextEdit;
    cbBuilderID: TcxDBLookupComboBox;
    qryProjectNameExists: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datProductProjectsBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    FProjectID: integer;
    function NameExists(const aProjectName: string): boolean;
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
  end;

var
  frmProjectDEF: TfrmProjectDEF;

implementation

{$R *.dfm}

uses udmProductProjectSchedule;

procedure TfrmProjectDEF.acCancelExecute(Sender: TObject);
begin
  datProductProjects.Cancel;
end;

procedure TfrmProjectDEF.acNewExecute(Sender: TObject);
begin
  if datProductProjects.State in [dsEdit, dsInsert] then datProductProjects.Post;
  datProductProjects.Insert;
  cbBuilderID.SetFocus;
end;

procedure TfrmProjectDEF.acSaveExecute(Sender: TObject);
begin
  if datProductProjects.State in [dsEdit, dsInsert] then datProductProjects.Post;
end;

procedure TfrmProjectDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    datProductProjects.Active and (datProductProjects.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProjectDEF.datProductProjectsBeforePost(DataSet: TDataSet);
begin
  if NameExists(DataSet.FieldByName('ProjectName').AsString) then
  begin
    MessageDlg('Project Name already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmProjectDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datProductProjects.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datProductProjects.Post;
    end;
  end;
end;

procedure TfrmProjectDEF.FormShow(Sender: TObject);
begin
  qryBuilders.Close;
  qryBuilders.Open();

  datProductProjects.Close;
  datProductProjects.ParamByName('ProjectID').AsInteger := FProjectID;
  datProductProjects.Open();
  cbBuilderID.Enabled := datProductProjects.RecordCount = 0;
end;

function TfrmProjectDEF.NameExists(const aProjectName: string): boolean;
begin
  qryProjectNameExists.Close;
  qryProjectNameExists.ParamByName('ProjectName').AsString := aProjectName;
  qryProjectNameExists.Open();
  Result :=
    (qryProjectNameExists.RecordCount  = 1) and (qryProjectNameExists.FieldByName('Count').AsInteger <> 0);
  qryProjectNameExists.Close;
end;

end.
