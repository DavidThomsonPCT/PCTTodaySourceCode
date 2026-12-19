unit ufrmAccountManagerDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxTextEdit, cxDBLookupComboBox, cxCheckBox,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, dxUIAClasses, System.UITypes;

type
  TfrmAccountManagerDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tbSeparator1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    ActionList1: TActionList;
    dsAccountManager: TDataSource;
    dsUsers: TDataSource;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    ToolButton2: TToolButton;
    tvManagers: TcxGridDBTableView;
    lvManagers: TcxGridLevel;
    grd: TcxGrid;
    tvManagersID: TcxGridDBColumn;
    tvManagersUserID: TcxGridDBColumn;
    tvManagersActive: TcxGridDBColumn;
    tvManagersAssignPermits: TcxGridDBColumn;
    datAccountManager: TFDQuery;
    qryUsers: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAccountManagerDEF: TfrmAccountManagerDEF;

implementation

{$R *.dfm}

uses udmAccountManager;

procedure TfrmAccountManagerDEF.acCancelExecute(Sender: TObject);
begin
  datAccountManager.Cancel;
end;

procedure TfrmAccountManagerDEF.acNewExecute(Sender: TObject);
begin
  if datAccountManager.State in [dsEdit, dsInsert] then datAccountManager.Post;
  datAccountManager.Insert;
end;

procedure TfrmAccountManagerDEF.acSaveExecute(Sender: TObject);
begin
  if datAccountManager.State in [dsEdit, dsInsert] then datAccountManager.Post;
end;

procedure TfrmAccountManagerDEF.ActionList1Update(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datAccountManager.Active and (datAccountManager.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmAccountManagerDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datAccountManager.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datAccountManager.Post
    else
      datAccountManager.Cancel;
  end;
end;

procedure TfrmAccountManagerDEF.FormShow(Sender: TObject);
begin
  qryUsers.Close;
  qryUsers.Open;

  datAccountManager.Close;
  datAccountManager.Open;
end;

end.
