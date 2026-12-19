unit ufrmPCOStatus;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxUIAClasses, System.Actions,
  Vcl.ActnList, System.UITypes, dxColorEdit, cxColorComboBox, cxButtons,
  cxButtonEdit;

type
  TfrmPCOStatus = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    tvStatus: TcxGridDBTableView;
    lvStatus: TcxGridLevel;
    grdStatus: TcxGrid;
    dsStatus: TDataSource;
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
    datStatus: TFDQuery;
    tvStatusID: TcxGridDBColumn;
    tvStatusDescription: TcxGridDBColumn;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    ToolButton6: TToolButton;
    tvStatusLoggedDate: TcxGridDBColumn;
    tvStatusLoggedBy: TcxGridDBColumn;
    tvStatusDetailedDescription: TcxGridDBColumn;
    tvStatusColumn1: TcxGridDBColumn;
    ColorDialog1: TColorDialog;
    tvStatusColumn2: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvStatusCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure datStatusBeforePost(DataSet: TDataSet);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datStatusNewRecord(DataSet: TDataSet);
    procedure tvStatusColumn2PropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);

  private
    { Private declarations }
    procedure GetApplicationData;
  public
    { Public declarations }
  end;

var
  frmPCOStatus: TfrmPCOStatus;

implementation

uses uGasBinder, udmPCOStatus, uGridOperations;

{$R *.dfm}

procedure TfrmPCOStatus.acCancelExecute(Sender: TObject);
begin
  inherited;
  datStatus.Cancel;
end;

procedure TfrmPCOStatus.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datStatus.State in [dsEdit, dsInsert] then datStatus.Post;
end;

procedure TfrmPCOStatus.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datStatus.Active and (datStatus.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmPCOStatus.datStatusBeforePost(DataSet: TDataSet);
begin
  inherited;
  if Length(DataSet.FieldByName('Description').AsString) = 0 then
  begin
    MessageDlg('Please enter a Status Description.', mtError, [mbYes], 0);
    Abort;
  end;
end;

procedure TfrmPCOStatus.datStatusNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := gasBinder.UserID;
end;

procedure TfrmPCOStatus.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datStatus.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datStatus.Post
    else
      datStatus.Cancel;
  end;
end;

procedure TfrmPCOStatus.FormCreate(Sender: TObject);
begin
  FormRev := '1.0h';
  inherited;
end;

procedure TfrmPCOStatus.FormShow(Sender: TObject);
begin
  inherited;

  SaveGridToRegistry(tvStatus);
  GetApplicationData;
end;

procedure TfrmPCOStatus.GetApplicationData;
begin
  datStatus.Close;
  datStatus.Open();
end;

procedure TfrmPCOStatus.tvStatusColumn2PropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  inherited;
  if ColorDialog1.Execute then
  begin
    if not(datStatus.State = dsEdit) then datStatus.Edit;
    datStatus.FieldByName('HexColor').AsString := IntToStr(Integer(ColorDialog1.Color));
  end;
end;

procedure TfrmPCOStatus.tvStatusCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.


