unit ufrmOptionsChoices;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes, dxUIAClasses,
  Data.Win.ADODB;

type
  TfrmOptionsChoices = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    dsChoices: TDataSource;
    pnlCategories: TJvCaptionPanel;
    tvChoices: TcxGridDBTableView;
    lvChoices: TcxGridLevel;
    grdChoices: TcxGrid;
    tvChoicesID: TcxGridDBColumn;
    tvChoicesDescription: TcxGridDBColumn;
    datChoices: TADODataSet;
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmOptionsChoices: TfrmOptionsChoices;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmOptionsChoices.acCancelExecute(Sender: TObject);
begin
  datChoices.Cancel;
end;

procedure TfrmOptionsChoices.acNewExecute(Sender: TObject);
begin
  if datChoices.State in [dsEdit, dsInsert] then datChoices.Post;
  datChoices.Insert;
end;

procedure TfrmOptionsChoices.acSaveExecute(Sender: TObject);
begin
  if datChoices.State in [dsEdit, dsInsert] then datChoices.Post;
end;

procedure TfrmOptionsChoices.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datChoices.Active and (datChoices.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled :=not(acSave.Enabled);
end;

procedure TfrmOptionsChoices.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datChoices.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datChoices.Post
    else
      datChoices.Cancel;
  end;
end;

procedure TfrmOptionsChoices.FormShow(Sender: TObject);
begin
  datChoices.Close;
  datChoices.Open();
end;

end.
