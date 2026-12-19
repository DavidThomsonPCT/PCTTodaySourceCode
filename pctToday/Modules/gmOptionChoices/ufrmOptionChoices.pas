unit ufrmOptionChoices;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, dxUIAClasses, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxDBLookupComboBox, System.Actions, Vcl.ActnList, cxContainer, cxDBEdit,
  System.UITypes;

type
  TfrmOptionChoices = class(TPCTSecureForm)
    dsOptionsChoices: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    datOptionsChoices: TFDQuery;
    cxGridPopupMenu1: TcxGridPopupMenu;
    pnlOption: TJvCaptionPanel;
    pnlChoices: TJvCaptionPanel;
    grdOptionsChoices: TcxGrid;
    tvOptionsChoices: TcxGridDBTableView;
    lvOptionsChoices: TcxGridLevel;
    qryWoodTypes: TFDQuery;
    dsWoodTypes: TDataSource;
    qryFinishes: TFDQuery;
    dsFinishes: TDataSource;
    qryDoorStyles: TFDQuery;
    dsDoorStyles: TDataSource;
    tvOptionsChoicesOptionsID: TcxGridDBColumn;
    tvOptionsChoicesChoiceWoodTypeID: TcxGridDBColumn;
    tvOptionsChoicesChoiceFinishID: TcxGridDBColumn;
    tvOptionsChoicesChoiceDoorStyleID: TcxGridDBColumn;
    btnWoodTypes: TButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acWoodTypes: TAction;
    qryOption: TFDQuery;
    dsOption: TDataSource;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    qryOptionID: TFDAutoIncField;
    qryOptionProjectID: TIntegerField;
    qryOptionOptionsCategoryID: TIntegerField;
    qryOptionOptionCode: TStringField;
    qryOptionDescription: TStringField;
    qryOptionOptionCategory: TStringField;
    Label1: TLabel;
    edtOptionCode: TcxDBTextEdit;
    Label2: TLabel;
    edtDescription: TcxDBTextEdit;
    Label3: TLabel;
    edtOptionCategory: TcxDBTextEdit;
    btnFinishes: TButton;
    acFinishes: TAction;
    acDoorStyles: TAction;
    btnDoorStyles: TButton;
    Button1: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvOptionsChoicesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure acWoodTypesExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acFinishesExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acDoorStylesExecute(Sender: TObject);
    procedure datOptionsChoicesNewRecord(DataSet: TDataSet);
  private
    FOptionID: integer;
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
    property OptionID: integer read FOptionID write FOptionID;
  end;

var
  frmOptionChoices: TfrmOptionChoices;

implementation

uses uGasBinder, uGridOperations, udmOptionChoices, ufrmWoodTypes,
  ufrmFinishes, ufrmDoorStyles, ufrmWoodFinishes;

{$R *.dfm}

procedure TfrmOptionChoices.acCancelExecute(Sender: TObject);
begin
  inherited;
  datOptionsChoices.Cancel;
end;

procedure TfrmOptionChoices.acDoorStylesExecute(Sender: TObject);
var
  frmWoodFinishes: TfrmWoodFinishes;
begin
  inherited;
  frmWoodFinishes := TfrmWoodFinishes.Create(self);
  try
    frmWoodFinishes.ShowModal;
  finally
    frmWoodFinishes.Release;
    qryDoorStyles.Close;
    qryDoorStyles.Open();
    GetData;
  end;
end;

procedure TfrmOptionChoices.acFinishesExecute(Sender: TObject);
var
  frmFinishes: TfrmFinishes;
begin
  inherited;
  frmFinishes := TfrmFinishes.Create(self);
  try
    frmFinishes.ShowModal;
  finally
    frmFinishes.Release;
    qryFinishes.Close;
    qryFinishes.Open();
    GetData;
  end;
end;

procedure TfrmOptionChoices.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datOptionsChoices.State in [dsEdit, dsinsert] then datOptionsChoices.Post;
end;

procedure TfrmOptionChoices.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datOptionsChoices.Active and (datOptionsChoices.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
  acWoodTypes.Enabled := not(acSave.Enabled);
  acFinishes.Enabled := not(acSave.Enabled);
  acDoorStyles.Enabled := not(acSave.Enabled);
end;

procedure TfrmOptionChoices.acWoodTypesExecute(Sender: TObject);
var
  frmWoodTypes: TfrmWoodTypes;
begin
  inherited;
  frmWoodTypes := TfrmWoodTypes.Create(self);
  try
    frmWoodTypes.ShowModal;
  finally
    frmWoodTypes.Release;
    GetData;
    qryWoodTypes.Close;
    qryWoodTypes.Open();
  end;
end;

procedure TfrmOptionChoices.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdOptionsChoices, False, True, True, 'xls');
  end;
end;

procedure TfrmOptionChoices.datOptionsChoicesNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('OptionID').AsInteger := FOptionID;
end;

procedure TfrmOptionChoices.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if datOptionsChoices.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datOptionsChoices.Post
    else
      datOptionsChoices.Cancel;
  end;
end;

procedure TfrmOptionChoices.FormCreate(Sender: TObject);
begin
  FormRev := '0.0d';
//  inherited;
end;

procedure TfrmOptionChoices.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvOptionsChoices);

  qryWoodTypes.Close;
  qryWoodTypes.Open();

  qryFinishes.CLose;
  qryFinishes.Open();

  qryDoorStyles.Close;
  qryDoorStyles.Open();

  qryOption.Close;
  qryOption.ParamByName('OptionID').AsInteger := FOptionID;
  qryOption.Open;

  GetData;
end;

procedure TfrmOptionChoices.GetData;
begin
  datOptionsChoices.Close;
  datOptionsChoices.ParamByName('OptionID').AsInteger := FOptionID;
  datOptionsChoices.Open;
end;

procedure TfrmOptionChoices.tvOptionsChoicesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.


