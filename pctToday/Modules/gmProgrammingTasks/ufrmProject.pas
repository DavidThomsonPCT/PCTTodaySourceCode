unit ufrmProject;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, uPCTSecureForm, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  cxMaskEdit, cxCalendar, cxDBEdit, cxTextEdit, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.ExtCtrls, System.Actions, Vcl.ActnList, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.Menus, JvMenus,
  JvComponentBase, JvSystemPopup, cxMemo, Vcl.PlatformDefaultStyleActnCtrls,
  Vcl.ActnMan, Vcl.ActnCtrls;

type
  TfrmProject = class(TForm)
    datProject: TFDQuery;
    dsProject: TDataSource;
    qryUser: TFDQuery;
    dsUser: TDataSource;
    pnlMain: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    edtDescription: TcxDBTextEdit;
    edtRequestDate: TcxDBDateEdit;
    cbRequestBy: TcxDBLookupComboBox;
    mComments: TcxDBMemo;
    Label1: TLabel;
    ActionManager1: TActionManager;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    qryBusinessArea: TFDQuery;
    dsBusinessArea: TDataSource;
    cbBusinessAreaID: TcxDBLookupComboBox;
    Label12: TLabel;
    cmdAddBusinessArea: TFDCommand;
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure cbBusinessAreaIDPropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
  private
    FProjectID: Integer;
    procedure SetProjectID(const Value: Integer);
    procedure AddToBusinessArea(const aDescription: String);
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: Integer read FProjectID write SetProjectID;
  end;

var
  frmProject: TfrmProject;

implementation

{$R *.dfm}

uses ufrmProgrammingTasks, udmProgrammingTasks;

procedure TfrmProject.acCancelExecute(Sender: TObject);
begin
  if datProject.State in [dsEdit, dsInsert] then datProject.Post;
  if datProject.UpdatesPending then datProject.CancelUpdates;
end;

procedure TfrmProject.acNewExecute(Sender: TObject);
begin
  if datProject.State in [dsEdit, dsInsert] then datProject.Post;
  datProject.Insert;
end;

procedure TfrmProject.acSaveExecute(Sender: TObject);
var
  iErrors : integer;
begin
  if datProject.State in [dsEdit, dsInsert] then datProject.Post;
  if datProject.UpdatesPending then
  begin
    dmProgrammingTasks.conITAssests.StartTransaction;
    iErrors := datProject.ApplyUpdates;
    if iErrors = 0 then
    begin
      datProject.CommitUpdates;
      dmProgrammingTasks.conITAssests.Commit;
    end
    else
    dmProgrammingTasks.conITAssests.Rollback;
  end;
end;

procedure TfrmProject.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  if datProject.Active then
  begin
    acCancel.Enabled := ((datProject.UpdatesPending) or (datProject.State in [dsEdit, dsInsert]));
    acSave.Enabled := ((datProject.UpdatesPending) or (datProject.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmProject.AddToBusinessArea(const aDescription: String);
begin
  cmdAddBusinessArea.ParamByName('Description').AsString := aDescription;
  cmdAddBusinessArea.Execute();
end;

procedure TfrmProject.cbBusinessAreaIDPropertiesNewLookupDisplayText(
  Sender: TObject; const AText: TCaption);
begin
  AddToBusinessArea(AText);
  qryBusinessArea.Close;
  qryBusinessArea.Open();
end;

procedure TfrmProject.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datProject.State in [dsEdit, dsInsert] then datProject.Post;
  if datProject.UpdatesPending then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datProject.ApplyUpdates(0)
    else
      datProject.CancelUpdates;
  end;
  datProject.Close;
end;

procedure TfrmProject.FormShow(Sender: TObject);
begin
  datProject.Close;
  datProject.ParamByName('ProjectID').AsInteger := FProjectID;
  datProject.Open();

  qryUser.Close;
  qryUser.Open();
  qryBusinessArea.Close;
  qryBusinessArea.Open();
end;

procedure TfrmProject.SetProjectID(const Value: Integer);
begin
  FProjectID := Value;
end;

end.
