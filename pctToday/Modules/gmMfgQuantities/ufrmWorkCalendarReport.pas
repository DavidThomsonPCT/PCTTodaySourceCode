unit ufrmWorkCalendarReport;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCalendar, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  ADODB, PCTResetGrid, PCTRefreshButton, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGrid, ToolWin, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog;

type
  TfrmWorkCalendarReport = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    gvWorkCalendarReport: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    dsReport: TDataSource;
    qryReport: TADOQuery;
    gvWorkCalendarReportID: TcxGridDBColumn;
    gvWorkCalendarReportLastUpdateDate: TcxGridDBColumn;
    gvWorkCalendarReportLastUpdateBy: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmWorkCalendarReport: TfrmWorkCalendarReport;

implementation
uses udmManufQuantities;

{$R *.dfm}

procedure TfrmWorkCalendarReport.FormCreate(Sender: TObject);
begin
  Formrev := '0.0a';
  inherited;

end;

procedure TfrmWorkCalendarReport.FormShow(Sender: TObject);
begin
  inherited;
  with qryReport do
  begin
    Close;
    Open;
    First;
  end;
end;

end.
