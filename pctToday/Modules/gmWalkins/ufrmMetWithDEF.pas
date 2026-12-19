unit ufrmMetWithDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxCurrencyEdit, cxDBLookupComboBox;

type
  TfrmMetWithDEF = class(TForm)
    ActionManager1: TActionManager;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    ActionToolBar1: TActionToolBar;
    JvCaptionPanel1: TJvCaptionPanel;
    tvPeople: TcxGridDBTableView;
    lvPeople: TcxGridLevel;
    grdPeople: TcxGrid;
    datMetWith: TFDQuery;
    dsMetWith: TDataSource;
    qryEmployees: TFDQuery;
    dsEmployees: TDataSource;
    tvPeopleID: TcxGridDBColumn;
    tvPeopleBadgeNumber: TcxGridDBColumn;
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMetWithDEF: TfrmMetWithDEF;

implementation

{$R *.dfm}

uses udmWalkins;

procedure TfrmMetWithDEF.acCancelExecute(Sender: TObject);
begin
  datMetWith.Cancel;
end;

procedure TfrmMetWithDEF.acSaveExecute(Sender: TObject);
begin
  if datMetWith.State in [dsEdit, dsInsert] then datMetWith.Post;
end;

procedure TfrmMetWithDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datMetWith.Active and (datMetWith.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmMetWithDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datMetWith.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datMetWith.Post
    else
      datMetWith.Cancel;
  end;
end;

procedure TfrmMetWithDEF.FormShow(Sender: TObject);
begin
  qryEmployees.Close;
  qryEmployees.Open();

  datMetWith.Close;
  datMetWith.Open();
end;

end.
