unit ufrmBrandsDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, System.StrUtils, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMaskEdit, cxDropDownEdit, cxImageComboBox, cxDBEdit, cxTextEdit, Vcl.Grids,
  Vcl.DBGrids, cxHyperLinkEdit, Midaslib, Datasnap.DBClient, Datasnap.Provider,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxCurrencyEdit;

type
  TfrmBrandsDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlBrands: TJvCaptionPanel;
    datBrands: TADODataSet;
    dsBrands: TDataSource;
    dspBrands: TDataSetProvider;
    cdsBrands: TClientDataSet;
    tvBrands: TcxGridDBTableView;
    lvBrands: TcxGridLevel;
    grdBrands: TcxGrid;
    tvBrandsID: TcxGridDBColumn;
    tvBrandsAppliances: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure tvBrandsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    FID: integer;
    procedure SetID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write SetID;
  end;

var
  frmBrandsDEF: TfrmBrandsDEF;

implementation

{$R *.dfm}

uses udmApplianceBrands;

{ TfrmNoBidReasonsDEF }

procedure TfrmBrandsDEF.acCancelExecute(Sender: TObject);
begin
  if cdsBrands.ChangeCount > 0 then cdsBrands.CancelUpdates;
end;

procedure TfrmBrandsDEF.acSaveExecute(Sender: TObject);
begin
  if cdsBrands.State in [dsEdit, dsInsert] then cdsBrands.Post;
  if cdsBrands.ChangeCount > 0 then cdsBrands.ApplyUpdates(0);
end;

procedure TfrmBrandsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
      ((cdsBrands.Active) and (cdsBrands.State in [dsEdit, dsInsert]) or (cdsBrands.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmBrandsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if cdsBrands.State in [dsEdit, dsInsert] then cdsBrands.Post;
  if cdsBrands.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsBrands.ApplyUpdates(0)
    else
      cdsBrands.CancelUpdates;
  end;
end;

procedure TfrmBrandsDEF.FormShow(Sender: TObject);
begin
  cdsBrands.Close;
  cdsBrands.Open;
end;

procedure TfrmBrandsDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmBrandsDEF.tvBrandsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
