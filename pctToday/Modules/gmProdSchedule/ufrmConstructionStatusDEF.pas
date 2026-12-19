unit ufrmConstructionStatusDEF;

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
  TfrmConstructionStatusDEF = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datStatus: TADODataSet;
    dsStatus: TDataSource;
    qryEffects: TADODataSet;
    dsEffects: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    Effects: TButton;
    tvStatus: TcxGridDBTableView;
    lvStatus: TcxGridLevel;
    grdStatus: TcxGrid;
    tvStatusID: TcxGridDBColumn;
    tvStatusDescription: TcxGridDBColumn;
    tvStatusEffectID: TcxGridDBColumn;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure EffectsClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmConstructionStatusDEF: TfrmConstructionStatusDEF;

implementation

{$R *.dfm}

uses udmProdSchedule, ufrmConstructionStatusEffectsDEF;

procedure TfrmConstructionStatusDEF.acCancelExecute(Sender: TObject);
begin
  datStatus.Cancel;
end;

procedure TfrmConstructionStatusDEF.acSaveExecute(Sender: TObject);
begin
  if datStatus.State in [dsEdit, dsinsert] then datStatus.Post;
end;

procedure TfrmConstructionStatusDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datStatus.Active and (datStatus.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmConstructionStatusDEF.EffectsClick(Sender: TObject);
var
  frmConstructionStatusEffectsDEF: TfrmConstructionStatusEffectsDEF;
begin
  if datStatus.State in [dsEdit, dsinsert] then datStatus.Post;
  frmConstructionStatusEffectsDEF := TfrmConstructionStatusEffectsDEF.Create(Self);
  try
    frmConstructionStatusEffectsDEF.ShowModal;
  finally
    frmConstructionStatusEffectsDEF.Release;
    qryEffects.Close;
    qryEffects.Open;
  end;
end;

procedure TfrmConstructionStatusDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datStatus.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then datStatus.Post;
  end;
end;

procedure TfrmConstructionStatusDEF.FormShow(Sender: TObject);
begin
  qryEffects.Close;
  qryEffects.Open;

  datStatus.Close;
  datStatus.Open;
end;

end.
