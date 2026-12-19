unit ufrmKPI;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.ComCtrls, dxCore, cxDateUtils,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  Data.DB, cxDBData, cxTextEdit, cxRichEdit, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.Menus, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Vcl.ExtCtrls, cxMaskEdit, cxDropDownEdit, cxCalendar, Vcl.StdCtrls,
  Vcl.ToolWin, cxGridExportLink, dxScrollbarAnnotations, System.UITypes;

type
  TfrmKPI = class(TForm)
    Panel1: TPanel;
    Label3: TLabel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    deFrom: TcxDateEdit;
    deTo: TcxDateEdit;
    pnlMain: TPanel;
    Splitter2: TSplitter;
    pnlAppDetail: TJvCaptionPanel;
    grdTaskDetail: TcxGrid;
    tvTaskDetail: TcxGridDBTableView;
    lvTaskDetail: TcxGridLevel;
    pnlSummary: TPanel;
    Splitter1: TSplitter;
    pnlAppSummary: TJvCaptionPanel;
    grdAppSummary: TcxGrid;
    tvAppSummary: TcxGridDBTableView;
    lvAppSummary: TcxGridLevel;
    pnlHelpdesk: TJvCaptionPanel;
    grdTasks: TcxGrid;
    tvTasks: TcxGridDBTableView;
    lvTasks: TcxGridLevel;
    SaveDialog1: TSaveDialog;
    pmExportAppDetail: TPopupMenu;
    ExporttoExcel1: TMenuItem;
    pmExportAppSummary: TPopupMenu;
    ExporttoExcel2: TMenuItem;
    pmExportHelpdeskSummary: TPopupMenu;
    ExporttoExcel3: TMenuItem;
    qryHelpdesk: TFDQuery;
    dsHelpDesk: TDataSource;
    tvTasksKPIType: TcxGridDBColumn;
    tvTasksRequests: TcxGridDBColumn;
    tvTasksCompleted: TcxGridDBColumn;
    tvTasksInProcess: TcxGridDBColumn;
    tvTasksOnHold: TcxGridDBColumn;
    tvTasksNotStarted: TcxGridDBColumn;
    tvTasksCancelled: TcxGridDBColumn;
    qryAppSummary: TFDQuery;
    dsAppSummary: TDataSource;
    tvAppSummaryAppName: TcxGridDBColumn;
    tvAppSummaryTotalReleases: TcxGridDBColumn;
    tvAppSummaryexeName: TcxGridDBColumn;
    qryAppDetail: TFDQuery;
    dsAppDetail: TDataSource;
    tvTaskDetailDescription: TcxGridDBColumn;
    tvTaskDetailexeName: TcxGridDBColumn;
    tvTaskDetailAppName: TcxGridDBColumn;
    tvTaskDetailReleases: TcxGridDBColumn;
    tvTaskDetailReleaseDate: TcxGridDBColumn;
    tvTaskDetailStatus: TcxGridDBColumn;
    tvTaskDetailProject: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure ExporttoExcel3Click(Sender: TObject);
    procedure ExporttoExcel2Click(Sender: TObject);
    procedure ExporttoExcel1Click(Sender: TObject);
    procedure deFromPropertiesChange(Sender: TObject);
    procedure deToPropertiesChange(Sender: TObject);
    procedure tvTasksCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
  private
    { Private declarations }
    procedure GetKPIData;
  public
    { Public declarations }
  end;

var
  frmKPI: TfrmKPI;

implementation

{$R *.dfm}

uses udmProgrammingTasks;

procedure TfrmKPI.deFromPropertiesChange(Sender: TObject);
begin
  if deFrom.Date <= deTo.Date then
    GetKPIData
  else
    MessageDlg('"From" date cannot be greater than "To" date.', mtError, [mbOK], 0);
end;

procedure TfrmKPI.deToPropertiesChange(Sender: TObject);
begin
  if deFrom.Date <= deTo.Date then
    GetKPIData
  else
    MessageDlg('"From" date cannot be greater than "To" date.', mtError, [mbOK], 0);
end;

procedure TfrmKPI.ExporttoExcel1Click(Sender: TObject);
begin
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdTaskDetail, False, True, False, 'xls');
  end;
end;

procedure TfrmKPI.ExporttoExcel2Click(Sender: TObject);
begin
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdAppSummary, False, True, False, 'xls');
  end;
end;

procedure TfrmKPI.ExporttoExcel3Click(Sender: TObject);
begin
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
      ExportGridToExcel(SaveDialog1.FileName, grdTasks, False, True, False, 'xls');
  end;
end;

procedure TfrmKPI.FormShow(Sender: TObject);
begin
  deFrom.Date := Date - 30;
  deTo.Date := Date;

  GetKPIData;
end;

procedure TfrmKPI.GetKPIData;
begin
  qryHelpdesk.Close;
  qryHelpdesk.ParamByName('StartDate').AsDateTime := deFrom.Date;
  qryHelpdesk.ParamByName('EndDate').AsDateTime   := deTo.Date;
  qryHelpdesk.Open;

  qryAppSummary.Close;
  qryAppSummary.ParamByName('StartDate').AsDateTime := deFrom.Date;
  qryAppSummary.ParamByName('EndDate').AsDateTime   := deTo.Date;
  qryAppSummary.Open;

  qryAppDetail.Close;
  qryAppDetail.ParamByName('StartDate').AsDateTime := deFrom.Date;
  qryAppDetail.ParamByName('EndDate').AsDateTime   := deTo.Date;
  qryAppDetail.Open;

  tvTaskDetail.Controller.FocusedRowIndex := 0;

end;

procedure TfrmKPI.tvTasksCellDblClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
var
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  DetailsFilter: TcxFilterCriteriaItemList;
begin
  if tvTasks.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  try

    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
      if AColumn.DataBinding.FieldName = 'Completed' then
      begin
        with tvTaskDetail.DataController.Filter do
        begin
          Clear;
          Root.BoolOperatorKind := fboAND;
          DetailsFilter := Root.AddItemList(fboOR);
          DetailsFilter.AddItem(tvTaskDetailStatus, foEqual, 'Complete','Complete');
          Active := True;
        end;
      end;
      if AColumn.DataBinding.FieldName = 'InProcess' then
      begin
        with tvTaskDetail.DataController.Filter do
        begin
          Clear;
          Root.BoolOperatorKind := fboAND;
          DetailsFilter := Root.AddItemList(fboOR);
          DetailsFilter.AddItem(tvTaskDetailStatus, foEqual, 'In Process','In Process');
          Active := True;
        end;
      end;
      if AColumn.DataBinding.FieldName = 'OnHold' then
      begin
        with tvTaskDetail.DataController.Filter do
        begin
          Clear;
          Root.BoolOperatorKind := fboAND;
          DetailsFilter := Root.AddItemList(fboOR);
          DetailsFilter.AddItem(tvTaskDetailStatus, foEqual, 'On Hold','On Hold');
          Active := True;
        end;
      end;
      if AColumn.DataBinding.FieldName = 'NotStarted' then
      begin
        with tvTaskDetail.DataController.Filter do
        begin
          Clear;
          Root.BoolOperatorKind := fboAND;
          DetailsFilter := Root.AddItemList(fboOR);
          DetailsFilter.AddItem(tvTaskDetailStatus, foEqual, 'Not Started','Not Started');
          Active := True;
        end;
      end;
      if AColumn.DataBinding.FieldName = 'Cancelled' then
      begin
        with tvTaskDetail.DataController.Filter do
        begin
          Clear;
          Root.BoolOperatorKind := fboAND;
          DetailsFilter := Root.AddItemList(fboOR);
          DetailsFilter.AddItem(tvTaskDetailStatus, foEqual, 'Cancelled','Cancelled');
          Active := True;
        end;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

end.
