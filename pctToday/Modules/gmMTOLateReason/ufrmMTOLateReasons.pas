unit ufrmMTOLateReasons;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.Actions, Vcl.ActnList,
  System.UITypes;

type
  TfrmMTOLateReasons = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvLateReasons: TcxGridDBTableView;
    lvLateReasons: TcxGridLevel;
    grdLateReasons: TcxGrid;
    dsLateReasons: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    ToolButton3: TToolButton;
    btnNew: TToolButton;
    ToolButton2: TToolButton;
    datLateReasons: TFDQuery;
    tvLateReasonsID: TcxGridDBColumn;
    tvLateReasonsDescription: TcxGridDBColumn;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    qryAlreadyExists: TFDQuery;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvLateReasonsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure datLateReasonsBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
    procedure GetLateReasonsData;
    function AlreadyExists(const aDescription: String): boolean;
  public
    { Public declarations }
  end;

var
  frmMTOLateReasons: TfrmMTOLateReasons;

implementation

uses uGasBinder, udmMTOLateReasons, uGridOperations;

{$R *.dfm}

procedure TfrmMTOLateReasons.acCancelExecute(Sender: TObject);
begin
  inherited;
  datLateReasons.Cancel;
end;

procedure TfrmMTOLateReasons.acNewExecute(Sender: TObject);
begin
  inherited;
  if datLateReasons.State in [dsEdit, dsInsert] then datLateReasons.Post;
  datLateReasons.Insert();
end;

procedure TfrmMTOLateReasons.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datLateReasons.State in [dsEdit, dsInsert] then datLateReasons.Post;
end;

procedure TfrmMTOLateReasons.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datLateReasons.Active  and (datLateReasons.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

function TfrmMTOLateReasons.AlreadyExists(const aDescription: String): boolean;
begin
  Result := False;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Description').AsString := aDescription;
  qryAlreadyExists.Open();
  if qryAlreadyExists.RecordCount > 0 then
  begin
    if qryAlreadyExists.FieldByName('Found').AsInteger > 0 then Result := True;
  end;
  qryAlreadyExists.Close;
end;

procedure TfrmMTOLateReasons.datLateReasonsBeforePost(DataSet: TDataSet);
begin
  inherited;
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Reason already exists.', mtError, [mbOK], 0);
    Abort;
  end;
  if Length(Trim(DataSet.FieldByName('Description').AsString)) = 0 then
  begin
    MessageDlg('Reason cannot be blank.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmMTOLateReasons.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datLateReasons.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
     datLateReasons.Post;
  end;
end;

procedure TfrmMTOLateReasons.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
end;

procedure TfrmMTOLateReasons.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvLateReasons);
  GetLateReasonsData;
end;

procedure TfrmMTOLateReasons.GetLateReasonsData;
begin
  datLateReasons.Close;
  datLateReasons.Open;
end;

procedure TfrmMTOLateReasons.tvLateReasonsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.


