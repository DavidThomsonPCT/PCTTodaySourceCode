unit ufrmAppliancesDEF;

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
  TfrmAppliancesDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlAppliances: TJvCaptionPanel;
    datAppliances: TADODataSet;
    dsAppliances: TDataSource;
    dspAppliances: TDataSetProvider;
    cdsAppliances: TClientDataSet;
    tvAppliances: TcxGridDBTableView;
    lvAppliances: TcxGridLevel;
    grdAppliances: TcxGrid;
    tvAppliancesID: TcxGridDBColumn;
    tvAppliancesAppliances: TcxGridDBColumn;
    tvAppliancesSortSequence: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure tvAppliancesCustomDrawColumnHeader(Sender: TcxGridTableView;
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
  frmAppliancesDEF: TfrmAppliancesDEF;

implementation

{$R *.dfm}

uses udmApplianceBrands;

{ TfrmNoBidReasonsDEF }

procedure TfrmAppliancesDEF.acCancelExecute(Sender: TObject);
begin
  if cdsAppliances.ChangeCount > 0 then cdsAppliances.CancelUpdates;
end;

procedure TfrmAppliancesDEF.acSaveExecute(Sender: TObject);
begin
  if cdsAppliances.State in [dsEdit, dsInsert] then cdsAppliances.Post;
  if cdsAppliances.ChangeCount > 0 then cdsAppliances.ApplyUpdates(0);
end;

procedure TfrmAppliancesDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
      ((cdsAppliances.Active) and (cdsAppliances.State in [dsEdit, dsInsert]) or (cdsAppliances.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmAppliancesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if cdsAppliances.State in [dsEdit, dsInsert] then cdsAppliances.Post;
  if cdsAppliances.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      cdsAppliances.ApplyUpdates(0)
    else
      cdsAppliances.CancelUpdates;
  end;
end;

procedure TfrmAppliancesDEF.FormShow(Sender: TObject);
begin
  cdsAppliances.Close;
  cdsAppliances.Open;
end;

procedure TfrmAppliancesDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmAppliancesDEF.tvAppliancesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
