unit ufrmErrorsSubDeptUsers;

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
  System.Types, dxUIAClasses, cxDBLookupComboBox, cxCheckBox, System.Actions,
  Vcl.ActnList;

type
  TfrmErrorsSubDeptUsers = class(TPCTSecureForm)
    tvErrorsSubDeptUsers: TcxGridDBTableView;
    lvErrorsSubDeptUsers: TcxGridLevel;
    grdErrorsSubDeptUsers: TcxGrid;
    dsAllow: TDataSource;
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
    SaveDialog1: TSaveDialog;
    datAllow: TFDQuery;
    qrySubDepts: TFDQuery;
    qryUsers: TFDQuery;
    dsSubDepts: TDataSource;
    dsUsers: TDataSource;
    tvErrorsSubDeptUsersSubDepartmentID: TcxGridDBColumn;
    tvErrorsSubDeptUsersUserID: TcxGridDBColumn;
    tvErrorsSubDeptUsersAllow: TcxGridDBColumn;
    ActionList1: TActionList;
    ToolButton4: TToolButton;
    ToolButton5: TToolButton;
    acSave: TAction;
    acCancel: TAction;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvErrorsSubDeptUsersCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmErrorsSubDeptUsers: TfrmErrorsSubDeptUsers;

implementation

uses uGasBinder, uGridOperations, udmErrorsSubDeptUsers;

{$R *.dfm}

procedure TfrmErrorsSubDeptUsers.acCancelExecute(Sender: TObject);
begin
  inherited;
  datAllow.Cancel;
end;

procedure TfrmErrorsSubDeptUsers.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datAllow.State in [dsInsert,dsEdit] then datAllow.Post;
end;

procedure TfrmErrorsSubDeptUsers.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datAllow.Active and (datAllow.State in [dsInsert,dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmErrorsSubDeptUsers.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  if datAllow.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datAllow.Post
    else
      datAllow.Cancel;
  end;
end;

procedure TfrmErrorsSubDeptUsers.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmErrorsSubDeptUsers.FormShow(Sender: TObject);
begin
  inherited;
  SaveGridToRegistry(tvErrorsSubDeptUsers);
  GetData;
end;

procedure TfrmErrorsSubDeptUsers.GetData;
begin
  qryUsers.Close;
  qryUsers.Open();

  qrySubDepts.Close;
  qrySubDepts.Open();

  datAllow.Close;
  datAllow.Open();
end;

procedure TfrmErrorsSubDeptUsers.tvErrorsSubDeptUsersCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.


