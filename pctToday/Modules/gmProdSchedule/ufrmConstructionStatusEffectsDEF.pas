unit ufrmConstructionStatusEffectsDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxDBLookupComboBox, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, System.UITypes;

type
  TfrmConstructionStatusEffectsDEF = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datEffects: TADODataSet;
    dsEffects: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    tvEffects: TcxGridDBTableView;
    lvEffects: TcxGridLevel;
    grdEffects: TcxGrid;
    tvEffectsID: TcxGridDBColumn;
    tvEffectsDescription: TcxGridDBColumn;
    tvEffectsFieldName: TcxGridDBColumn;
    tvEffectsDays: TcxGridDBColumn;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmConstructionStatusEffectsDEF: TfrmConstructionStatusEffectsDEF;

implementation

{$R *.dfm}

uses udmProdSchedule;

procedure TfrmConstructionStatusEffectsDEF.acCancelExecute(Sender: TObject);
begin
  datEffects.Cancel;
end;

procedure TfrmConstructionStatusEffectsDEF.acSaveExecute(Sender: TObject);
begin
  if datEffects.State in [dsEdit, dsinsert] then datEffects.Post;
end;

procedure TfrmConstructionStatusEffectsDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datEffects.Active and (datEffects.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmConstructionStatusEffectsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datEffects.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then datEffects.Post;
  end;
end;

procedure TfrmConstructionStatusEffectsDEF.FormShow(Sender: TObject);
begin
  datEffects.Close;
  datEffects.Open;
end;

end.
