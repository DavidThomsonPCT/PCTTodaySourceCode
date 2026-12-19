unit ufrmPricingUOMDEF;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.UITypes, dxUIAClasses;

type
  TfrmPricingUOMDEF = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    dsUOMs: TDataSource;
    pnlCategories: TJvCaptionPanel;
    tvLevels: TcxGridDBTableView;
    lvLevels: TcxGridLevel;
    grdlevels: TcxGrid;
    tvLevelsID: TcxGridDBColumn;
    tvLevelsDescription: TcxGridDBColumn;
    datUOMs: TFDQuery;
    qryAlreadyExists: TFDQuery;
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure datUOMsBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    function AlreadyExists(const aUOM: String): boolean;
  public
    { Public declarations }
  end;

var
  frmPricingUOMDEF: TfrmPricingUOMDEF;

implementation

{$R *.dfm}

uses udmBuilderProgram;

procedure TfrmPricingUOMDEF.acCancelExecute(Sender: TObject);
begin
  datUOMs.Cancel;
end;

procedure TfrmPricingUOMDEF.acNewExecute(Sender: TObject);
begin
  if datUOMs.State in [dsEdit, dsInsert] then datUOMs.Post;
  datUOMs.Insert;
end;

procedure TfrmPricingUOMDEF.acSaveExecute(Sender: TObject);
begin
  if datUOMs.State in [dsEdit, dsInsert] then datUOMs.Post;
end;

procedure TfrmPricingUOMDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datUOMs.Active and (datUOMs.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled :=not(acSave.Enabled);
end;

function TfrmPricingUOMDEF.AlreadyExists(const aUOM: String): boolean;
begin
  Result := True;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('UOM').AsString := aUOM;
  qryAlreadyExists.Open();
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmPricingUOMDEF.datUOMsBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('The UOM already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmPricingUOMDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datUOMs.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datUOMs.Post
    else
      datUOMs.Cancel;
  end;
end;

procedure TfrmPricingUOMDEF.FormShow(Sender: TObject);
begin
  datUOMs.Close;
  datUOMs.Open();
end;

end.

