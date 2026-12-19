unit ufrmAssignEmployeeToCrew;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxDBLookupComboBox,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, cxCurrencyEdit;

type
  TfrmAssignEmployeeToCrew = class(TForm)
    ActionManager1: TActionManager;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    datCrews: TFDQuery;
    dsCrews: TDataSource;
    qryCrewLeads: TFDQuery;
    dsCrewLeads: TDataSource;
    qryMembers: TFDQuery;
    dsMembers: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    tvCrews: TcxGridDBTableView;
    lvCrews: TcxGridLevel;
    grdCrews: TcxGrid;
    tvCrewsCrewID: TcxGridDBColumn;
    tvCrewsInstallerBadgeNumber: TcxGridDBColumn;
    datCrewsCrewID: TIntegerField;
    datCrewsInstallerBadgeNumber: TIntegerField;
    datCrewsEmployeeID: TIntegerField;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAssignEmployeeToCrew: TfrmAssignEmployeeToCrew;

implementation

{$R *.dfm}

uses udmInstallersSchedule;

procedure TfrmAssignEmployeeToCrew.acCancelExecute(Sender: TObject);
begin
  datCrews.Cancel;
end;

procedure TfrmAssignEmployeeToCrew.acSaveExecute(Sender: TObject);
begin
  if datCrews.State in dsEditModes then datCrews.Post;
end;

procedure TfrmAssignEmployeeToCrew.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datCrews.State in dsEditModes;
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmAssignEmployeeToCrew.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCrews.State in dsEditModes then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datCrews.Post
    else
      datCrews.Cancel;
  end;
end;

procedure TfrmAssignEmployeeToCrew.FormShow(Sender: TObject);
begin
  qryCrewLeads.Close;
  qryCrewLeads.Open();

  qryMembers.Close;
  qryMembers.Open();

  datCrews.Close;
  datCrews.Open();
end;

end.
