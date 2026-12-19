unit ufrmInstallCrewsDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.PlatformDefaultStyleActnCtrls,
  System.Actions, Vcl.ActnList, Vcl.ActnMan, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit,
  cxTextEdit, cxImageComboBox, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Vcl.ToolWin, Vcl.ActnCtrls;

type
  TfrmInstallCrewsDEF = class(TForm)
    ActionManager1: TActionManager;
    ActionToolBar1: TActionToolBar;
    acSave: TAction;
    acCancel: TAction;
    JvCaptionPanel1: TJvCaptionPanel;
    datInstallCrews: TFDQuery;
    dsInstallCrews: TDataSource;
    tvCrews: TcxGridDBTableView;
    lvCrews: TcxGridLevel;
    grdCrews: TcxGrid;
    tvCrewsID: TcxGridDBColumn;
    tvCrewsDescription: TcxGridDBColumn;
    tvCrewsLeadBadgeNumber: TcxGridDBColumn;
    tvCrewsActive: TcxGridDBColumn;
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmInstallCrewsDEF: TfrmInstallCrewsDEF;

implementation

{$R *.dfm}

uses udmInstallersSchedule;

procedure TfrmInstallCrewsDEF.acCancelExecute(Sender: TObject);
begin
  datInstallCrews.Cancel;
end;

procedure TfrmInstallCrewsDEF.acSaveExecute(Sender: TObject);
begin
  if datInstallCrews.State in dsEditModes then datinstallCrews.Post;
end;

procedure TfrmInstallCrewsDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datInstallCrews.State in dsEditModes;
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmInstallCrewsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datInstallCrews.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datInstallCrews.Post
    else
      datInstallCrews.Cancel;
  end;
end;

procedure TfrmInstallCrewsDEF.FormShow(Sender: TObject);
begin
  datInstallCrews.Close;
  datInstallCrews.Open();
end;

end.
