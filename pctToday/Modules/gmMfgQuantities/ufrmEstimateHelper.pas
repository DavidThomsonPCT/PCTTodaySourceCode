unit ufrmEstimateHelper;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ToolWin, Vcl.ActnMan, Vcl.ActnCtrls, Vcl.PlatformDefaultStyleActnCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit,
  cxDropDownEdit, cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, cxGridCustomView, cxClasses, cxGridLevel, cxGrid,
  Data.Win.ADODB;

type
  TfrmEstimateHelper = class(TForm)
    ActionManager1: TActionManager;
    ActionToolBar1: TActionToolBar;
    acSave: TAction;
    acCancel: TAction;
    datHelper: TADODataSet;
    dsHelper: TDataSource;
    lvHelper: TcxGridLevel;
    grdHelper: TcxGrid;
    btvHelper: TcxGridDBBandedTableView;
    btvHelperYear: TcxGridDBBandedColumn;
    btvHelperJobType: TcxGridDBBandedColumn;
    btvHelperRLFIntercept: TcxGridDBBandedColumn;
    btvHelperRLFLFCoefficient: TcxGridDBBandedColumn;
    btvHelperRLFRevenueCoefficient: TcxGridDBBandedColumn;
    btvHelperIntercept: TcxGridDBBandedColumn;
    btvHelperRevenueCoefficient: TcxGridDBBandedColumn;
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmEstimateHelper: TfrmEstimateHelper;

implementation

{$R *.dfm}

uses udmMfgQuantities;

procedure TfrmEstimateHelper.acCancelExecute(Sender: TObject);
begin
  datHelper.Cancel;
end;

procedure TfrmEstimateHelper.acSaveExecute(Sender: TObject);
begin
  if datHelper.State in dsEditModes then datHelper.Post;
end;

procedure TfrmEstimateHelper.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datHelper.Active and (datHelper.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmEstimateHelper.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datHelper.State in dsEditModes then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datHelper.Post
    else
      datHelper.Cancel;
  end;
end;

procedure TfrmEstimateHelper.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmEstimateHelper.FormShow(Sender: TObject);
begin
  datHelper.Close;
  datHelper.Open;
end;

end.
