unit ufrmApplications;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uPCTSecureForm, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxTextEdit, cxDBEdit, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, System.Actions, Vcl.ActnList, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.Menus, JvMenus, JvComponentBase, JvSystemPopup,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ActnCtrls;

type
  TfrmApplications = class(TForm)
    dsApplication: TDataSource;
    datApplication: TFDQuery;
    pnlMain: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    edtApplicationName: TcxDBTextEdit;
    edtApplication: TcxDBTextEdit;
    ActionManager1: TActionManager;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
  private
    FApplicationName: String;
    procedure SetFApplicationName(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property ApplicationName: String read FApplicationName write SetFApplicationName;
  end;

var
  frmApplications: TfrmApplications;

implementation

{$R *.dfm}

uses udmProgrammingTasks;

procedure TfrmApplications.acCancelExecute(Sender: TObject);
begin
  if datApplication.State in [dsEdit, dsInsert] then datApplication.Post;
  if datApplication.UpdatesPending then datApplication.CancelUpdates;
end;

procedure TfrmApplications.acNewExecute(Sender: TObject);
begin
  if datApplication.State in [dsEdit, dsInsert] then datApplication.Post;
  datApplication.Insert;
end;

procedure TfrmApplications.acSaveExecute(Sender: TObject);
var
  iErrors : integer;
begin
  if datApplication.State in [dsEdit, dsInsert] then datApplication.Post;
  if datApplication.UpdatesPending then
  begin
    dmProgrammingTasks.conITAssests.StartTransaction;
    iErrors := datApplication.ApplyUpdates;
    if iErrors = 0 then
    begin
      datApplication.CommitUpdates;
      dmProgrammingTasks.conITAssests.Commit;
    end
    else
    dmProgrammingTasks.conITAssests.Rollback;
  end;
end;

procedure TfrmApplications.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  if datApplication.Active then
  begin
    acSave.Enabled := ((datApplication.UpdatesPending) or (datApplication.State in [dsEdit, dsInsert]));
    acCancel.Enabled := acSave.Enabled;
  end;
end;

procedure TfrmApplications.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datApplication.State in [dsEdit, dsInsert] then datApplication.Post;
  if datApplication.UpdatesPending then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datApplication.ApplyUpdates(0)
    else
      datApplication.CancelUpdates;
  end;
  FApplicationName := datApplication.FieldByName('Application_Name').AsString;
  datApplication.Close;
end;

procedure TfrmApplications.FormShow(Sender: TObject);
begin
  datApplication.Close;
  datApplication.Open();
  datApplication.Insert;
  datApplication.FieldByName('Application_Name').AsString := FApplicationName;
end;

procedure TfrmApplications.SetFApplicationName(const Value: String);
begin
  FApplicationName := Value;
end;

end.
