unit ufrmApplianceBrands;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxTextEdit, cxCurrencyEdit,
  cxImageComboBox, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTResetGrid, PCTRefreshButton, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, uGridOperations, cxHyperLinkEdit, Vcl.StdCtrls,
  Vcl.Grids, Vcl.DBGrids, cxDBLookupComboBox, dxmdaset, cxCheckBox,
  System.Actions, Vcl.ActnList, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmApplianceBrands = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    dxComponentPrinter1: TdxComponentPrinter;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1Link1: TdxGridReportLink;
    datApplianceBrands: TADODataSet;
    dsApplianceBrands: TDataSource;
    qryAppliances: TADODataSet;
    dsAppliances: TDataSource;
    qryBrands: TADODataSet;
    dsBrands: TDataSource;
    btnAppliances: TButton;
    btnBrands: TButton;
    mBrands: TdxMemData;
    mBrandsYes: TBooleanField;
    mBrandsBrandID: TIntegerField;
    dsmBrands: TDataSource;
    mBrandsBrandName: TStringField;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    JvCaptionPanel1: TJvCaptionPanel;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    grdAppliances: TcxGrid;
    tvAppliances: TcxGridDBTableView;
    tvAppliancesID: TcxGridDBColumn;
    tvAppliancesAppliances: TcxGridDBColumn;
    tvAppliancesSortSequence: TcxGridDBColumn;
    lvAppliances: TcxGridLevel;
    grdBrands: TcxGrid;
    tvBrands: TcxGridDBTableView;
    tvBrandsRecId: TcxGridDBColumn;
    tvBrandsYes: TcxGridDBColumn;
    tvBrandsBrandID: TcxGridDBColumn;
    tvBrandsBrandName: TcxGridDBColumn;
    lvBrands: TcxGridLevel;
    procedure FormCreate(Sender: TObject);
    procedure btnAppliancesClick(Sender: TObject);
    procedure btnBrandsClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure qryAppliancesAfterScroll(DataSet: TDataSet);
    procedure tvAppliancesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvAppliancesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
  private
    { Private declarations }
    FApplianceID: integer;
    procedure LoadBrands;
    procedure UpdateBrands;
  public
    { Public declarations }
  end;

var
  frmApplianceBrands: TfrmApplianceBrands;

implementation

uses uGasBinder, udmApplianceBrands, ufrmAppliancesDEF, ufrmBrandsDEF;

{$R *.dfm}

procedure TfrmApplianceBrands.acCancelExecute(Sender: TObject);
begin
  inherited;
  LoadBrands;
end;

procedure TfrmApplianceBrands.acSaveExecute(Sender: TObject);
begin
  inherited;
  UpdateBrands;
  LoadBrands;
end;

procedure TfrmApplianceBrands.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := mBrands.Active and (mBrands.State in [dsInsert,dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmApplianceBrands.btnAppliancesClick(Sender: TObject);
var
  frmAppliancesDEF: TfrmAppliancesDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmAppliancesDEF := TfrmAppliancesDEF.Create(Self);
  try
    frmAppliancesDEF.ShowModal;
  finally
    frmAppliancesDEF.Release;
  end;
  qryAppliances.Close;
  qryAppliances.Open;

  qryBrands.Close;
  qryBrands.Open;

  datApplianceBrands.Close;
  datApplianceBrands.Open;
  LoadBrands;
  Screen.Cursor := crDefault;
end;

procedure TfrmApplianceBrands.btnBrandsClick(Sender: TObject);
var
  frmBrandsDEF: TfrmBrandsDEF;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  frmBrandsDEF := TfrmBrandsDEF.Create(Self);
  try
    frmBrandsDEF.ShowModal;
  finally
    frmBrandsDEF.Release;
  end;
  qryAppliances.Close;
  qryAppliances.Open;

  qryBrands.Close;
  qryBrands.Open;

  datApplianceBrands.Close;
  datApplianceBrands.Open;
  LoadBrands;
  Screen.Cursor := crDefault;
end;

procedure TfrmApplianceBrands.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;
end;

procedure TfrmApplianceBrands.FormShow(Sender: TObject);
begin
  inherited;
  qryAppliances.Close;
  qryAppliances.Open;

  qryBrands.Close;
  qryBrands.Open;

  datApplianceBrands.Close;
  datApplianceBrands.Open;
end;

procedure TfrmApplianceBrands.LoadBrands;
begin
  Screen.Cursor := crSQLWait;
  mBrands.DisableControls;
  datApplianceBrands.DisableControls;
  try
    if not(qryBrands.Active) then qryBrands.Open;
    mBrands.Close;
    mBrands.Open;

    qryBrands.First;
    while not qryBrands.eof do
    begin
      mBrands.Insert;
      mBrands.FieldByName('BrandID').AsInteger := qryBrands.FieldByName('ID').AsInteger;
      mBrands.FieldByName('BrandName').AsString := qryBrands.FieldByName('BrandName').AsString;
      mBrands.FieldByName('Yes').AsBoolean := False;
      mBrands.Post;
      qryBrands.Next;
    end;

    if not(datApplianceBrands.Active) then datApplianceBrands.Open;
    datApplianceBrands.First;
    while not datApplianceBrands.eof do
    begin
      if mBrands.Locate('BrandID',datApplianceBrands.FieldByName('BrandID').AsInteger,[]) then
      begin
        mBrands.Edit;
        mBrands.FieldByName('Yes').AsBoolean := True;
        mBrands.Post;
      end;
      datApplianceBrands.Next;
    end;
  finally
    datApplianceBrands.EnableControls;
    mBrands.EnableControls;
    tvBrands.Controller.GoToFirst();
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmApplianceBrands.qryAppliancesAfterScroll(DataSet: TDataSet);
begin
  inherited;
  if mBrands.State in [dsInsert, dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      mBrands.Post;
      UpdateBrands;
    end;
  end;


  datApplianceBrands.Close;
  datApplianceBrands.Parameters.ParamByName('ApplianceID').Value := DataSet.FieldByName('ID').AsInteger;
  datApplianceBrands.Open;
  FApplianceID := DataSet.FieldByName('ID').AsInteger;
  LoadBrands;
end;

procedure TfrmApplianceBrands.tvAppliancesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmApplianceBrands.tvAppliancesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmApplianceBrands.UpdateBrands;
begin
  mBrands.First;
  while not mBrands.eof do
  begin
    if mBrands.FieldByName('Yes').AsBoolean then
    begin
      if not(datApplianceBrands.Locate('BrandID', mBrands.FieldByName('BrandID').AsInteger,[])) then
      begin
        datApplianceBrands.Insert;
        datApplianceBrands.FieldByName('ApplianceID').AsInteger := FApplianceID;
        datApplianceBrands.FieldByName('BrandID').AsInteger := mBrands.FieldByName('BrandID').AsInteger;
        datApplianceBrands.Post;
      end;
    end
    else
    begin
      if (datApplianceBrands.Locate('BrandID', mBrands.FieldByName('BrandID').AsInteger,[])) then
      begin
        datApplianceBrands.Delete;
      end;
    end;
    mBrands.Next;
  end;
end;

end.

