unit ufrmOptionsSelections;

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
  TfrmOptionsSelections = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    dsSelections: TDataSource;
    pnlSelections: TJvCaptionPanel;
    tvSelections: TcxGridDBTableView;
    lvSelections: TcxGridLevel;
    grdSelections: TcxGrid;
    tvSelectionsID: TcxGridDBColumn;
    tvSelectionsDescription: TcxGridDBColumn;
    datSelections: TADODataSet;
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
  frmOptionsSelections: TfrmOptionsSelections;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmOptionsSelections.acCancelExecute(Sender: TObject);
begin
  datSelections.Cancel;
end;

procedure TfrmOptionsSelections.acNewExecute(Sender: TObject);
begin
  if datSelections.State in [dsEdit, dsInsert] then datSelections.Post;
  datSelections.Insert;
end;

procedure TfrmOptionsSelections.acSaveExecute(Sender: TObject);
begin
  if datSelections.State in [dsEdit, dsInsert] then datSelections.Post;
end;

procedure TfrmOptionsSelections.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datSelections.Active and (datSelections.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled :=not(acSave.Enabled);
end;

procedure TfrmOptionsSelections.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datSelections.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datSelections.Post
    else
      datSelections.Cancel;
  end;
end;

procedure TfrmOptionsSelections.FormShow(Sender: TObject);
begin
  datSelections.Close;
  datSelections.Open();
end;

end.
