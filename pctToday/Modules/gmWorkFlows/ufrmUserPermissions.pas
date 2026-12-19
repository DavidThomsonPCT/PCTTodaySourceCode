unit ufrmUserPermissions;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxDBLookupComboBox, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxImageComboBox,
  System.UITypes;

type
  TfrmUserPermissions = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acAdd: TAction;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    tvPermissions: TcxGridDBTableView;
    lvPermissions: TcxGridLevel;
    grdPermissions: TcxGrid;
    datUsers: TFDQuery;
    dsUsers: TDataSource;
    qryEmployees: TFDQuery;
    dsEmployees: TDataSource;
    tvPermissionsUserID: TcxGridDBColumn;
    tvPermissionsSecurityLevel: TcxGridDBColumn;
    ToolButton2: TToolButton;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acAddExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmUserPermissions: TfrmUserPermissions;

implementation

{$R *.dfm}

uses udmWorkFlows;

procedure TfrmUserPermissions.acAddExecute(Sender: TObject);
begin
  if datUsers.State in [dsinsert, dsEdit] then datUsers.Post;
  datUsers.Insert;
end;

procedure TfrmUserPermissions.acCancelExecute(Sender: TObject);
begin
  datUsers.Cancel;
end;

procedure TfrmUserPermissions.acSaveExecute(Sender: TObject);
begin
  if datUsers.State in [dsinsert, dsEdit] then datUsers.Post;
end;

procedure TfrmUserPermissions.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datUsers.Active and (datUsers.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
  acAdd.Enabled := not(acSave.Enabled);
end;

procedure TfrmUserPermissions.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datUsers.State in [dsinsert, dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datUsers.Post
    else
      datUsers.Cancel;
  end;
end;

procedure TfrmUserPermissions.FormShow(Sender: TObject);
begin
  qryEmployees.Close;
  qryEmployees.Open();

  datUsers.Close;
  datUsers.Open();
end;

end.
