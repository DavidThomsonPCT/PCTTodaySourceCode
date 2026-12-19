unit ufrmSupportDocAudit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridBandedTableView,
  cxGridDBBandedTableView, Data.Win.ADODB, cxClasses, cxGridLevel, cxGrid,
  cxCurrencyEdit, cxTextEdit, cxCalendar, cxMemo;

type
  TfrmSupportDocAudit = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    lvJobs: TcxGridLevel;
    grdJobs: TcxGrid;
    qryJobs: TADODataSet;
    dsjobs: TDataSource;
    btvJobs: TcxGridDBBandedTableView;
    btvJobsJobID: TcxGridDBBandedColumn;
    btvJobsHasProductLines: TcxGridDBBandedColumn;
    btvJobsJobNum: TcxGridDBBandedColumn;
    btvJobsPart: TcxGridDBBandedColumn;
    btvJobsJob_Name: TcxGridDBBandedColumn;
    btvJobsJob_Location: TcxGridDBBandedColumn;
    btvJobsJobFolderLink: TcxGridDBBandedColumn;
    btvJobsAppID: TcxGridDBBandedColumn;
    btvJobsAppDescription: TcxGridDBBandedColumn;
    btvJobsAppBidSent: TcxGridDBBandedColumn;
    btvJobsAppSold: TcxGridDBBandedColumn;
    btvJobsAppFinal: TcxGridDBBandedColumn;
    btvJobsSSID: TcxGridDBBandedColumn;
    btvJobsSSDescription: TcxGridDBBandedColumn;
    btvJobsSSBidSent: TcxGridDBBandedColumn;
    btvJobsSSSold: TcxGridDBBandedColumn;
    btvJobsSSFinal: TcxGridDBBandedColumn;
    btvJobsFLID: TcxGridDBBandedColumn;
    btvJobsFLDescription: TcxGridDBBandedColumn;
    btvJobsFLBidSent: TcxGridDBBandedColumn;
    btvJobsFLSold: TcxGridDBBandedColumn;
    btvJobsFLFinal: TcxGridDBBandedColumn;
    btvJobsDSID: TcxGridDBBandedColumn;
    btvJobsDSDescription: TcxGridDBBandedColumn;
    btvJobsDSBidSent: TcxGridDBBandedColumn;
    btvJobsDSSold: TcxGridDBBandedColumn;
    btvJobsDSFinal: TcxGridDBBandedColumn;
    btvJobsWCID: TcxGridDBBandedColumn;
    btvJobsWCDescription: TcxGridDBBandedColumn;
    btvJobsWCBidSent: TcxGridDBBandedColumn;
    btvJobsWCSold: TcxGridDBBandedColumn;
    btvJobsWCFinal: TcxGridDBBandedColumn;
    pmJob: TPopupMenu;
    pmAppliance: TPopupMenu;
    pmSolidSurface: TPopupMenu;
    Cabinets1: TMenuItem;
    Appliance1: TMenuItem;
    SolidSurface1: TMenuItem;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btvJobsCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure btvJobsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btvJobsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSupportDocAudit: TfrmSupportDocAudit;

implementation

uses uGasBinder, udmSupportDocAudit;

{$R *.dfm}

procedure TfrmSupportDocAudit.btvJobsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmSupportDocAudit.btvJobsMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  APoint: TPoint;
  Site: TcxGridSite;
  HitTest: TcxCustomGridHitTest;
  AColumn: TcxGridDBBandedColumn;
begin
  inherited;
  if (Button = mbRight)  then
  begin
    Site := Sender as TcxGridSite;
    HitTest := Site.GridView.ViewInfo.GetHitTest(X, Y);
    if (HitTest is  TcxGridRecordCellHitTest) then
    begin
      AColumn := TcxGridRecordCellHitTest(HitTest).Item as TcxGridDBBandedColumn;
      begin
        APoint := Point(X, Y);
        APoint := Site.ClientToScreen(APoint);
//        ShowMessage(AColumn.DataBinding.FieldName);
        ShowMessage(IntToStr(AColumn.Position.BandIndex));
        if AColumn.Position.BandIndex = 0 then
          pmJob.Popup(APoint.X,Apoint.Y)
        else
        if AColumn.Position.BandIndex = 1 then
          pmAppliance.Popup(APoint.X,Apoint.Y)
        else
        if AColumn.Position.BandIndex = 2 then
          pmSolidSurface.Popup(APoint.X,Apoint.Y);
      end;
    end
  end;
end;

procedure TfrmSupportDocAudit.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmSupportDocAudit.FormShow(Sender: TObject);
begin
  inherited;
  qryJobs.Close;
  qryJobs.Open;
end;

procedure TfrmSupportDocAudit.btvJobsCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AColumn: TcxGridDBBandedColumn;
  AHitTest: TcxCustomGridHitTest;
  iRecIdx: Integer;
  sJobID : String;
  sPLID : String;
begin
  inherited;
  APoint := GetMouseCursorPos;
  APoint := Sender.Site.ScreenToClient((APoint));
  AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

  iRecIdx := btvJobs.Controller.SelectedRecords[0].RecordIndex;
  sJobID := VarToStr(btvJobs.DataController.GetValue(iRecIdx, btvJobsJobID.Index));


  if AHitTest is TcxGridRecordHitTest then
  begin
    AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBBandedColumn;
    if AColumn.Position.BandIndex = 0 then
    begin

    end;

    if AColumn.Position.BandIndex = 1 then
    begin
      sPLID := VarToStr(btvJobs.DataController.GetValue(iRecIdx, btvJobsAppID.Index));
      ShowMessage('AppID:'+sPLID);
    end;

    if AColumn.Position.BandIndex = 2 then
    begin
      sPLID := VarToStr(btvJobs.DataController.GetValue(iRecIdx, btvJobsSSID.Index));
      ShowMessage('SSID:'+sPLID);
    end;

    if AColumn.Position.BandIndex = 3 then
    begin
      sPLID := VarToStr(btvJobs.DataController.GetValue(iRecIdx, btvJobsFLID.Index));
      ShowMessage('FLID:'+sPLID);
    end;

    if AColumn.Position.BandIndex = 4 then
    begin
      sPLID := VarToStr(btvJobs.DataController.GetValue(iRecIdx, btvJobsDSID.Index));
      ShowMessage('DSID:'+sPLID);
    end;

    if AColumn.Position.BandIndex = 5 then
    begin
      sPLID := VarToStr(btvJobs.DataController.GetValue(iRecIdx, btvJobsWCID.Index));
      ShowMessage('WCID:'+sPLID);
    end;
//    if AColumn.DataBinding.FieldName = 'DOC_REF' then
//    begin
//    end;
  end;
end;

end.

