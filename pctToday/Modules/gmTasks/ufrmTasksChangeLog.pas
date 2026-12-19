unit ufrmTasksChangeLog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, cxStyles,
  dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, ADODB, cxCalendar, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog;

type
  TfrmTasksChangeLog = class(TPCTSecureForm)
    qryTasksChangeLog: TADODataSet;
    dsTasksChangeLog: TDataSource;
    pnlMain: TPanel;
    grd: TcxGrid;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    tvID: TcxGridDBColumn;
    tvSort_Dept: TcxGridDBColumn;
    tvSort_Task: TcxGridDBColumn;
    tvDepartment: TcxGridDBColumn;
    tvWorkGroup: TcxGridDBColumn;
    tvWorkCell: TcxGridDBColumn;
    tvTask_Caption: TcxGridDBColumn;
    tvTask_Group: TcxGridDBColumn;
    tvTask_Code: TcxGridDBColumn;
    tvTask_Type: TcxGridDBColumn;
    tvTask_Split: TcxGridDBColumn;
    tvTask_Time_MinsPerUnit: TcxGridDBColumn;
    tvTask_Time_UnitsPerHour: TcxGridDBColumn;
    tvBaseline_MinsPerUnit: TcxGridDBColumn;
    tvBaseline_UnitsPerHour: TcxGridDBColumn;
    tvLaborRateDate: TcxGridDBColumn;
    tvConstruction_Type: TcxGridDBColumn;
    tvQuantity_Type: TcxGridDBColumn;
    tvJob_Quantity: TcxGridDBColumn;
    tvFinish_Quantity: TcxGridDBColumn;
    tvFinish_Complete: TcxGridDBColumn;
    tvStartRange: TcxGridDBColumn;
    tvEndRange: TcxGridDBColumn;
    tvLateRange: TcxGridDBColumn;
    tvUnitType: TcxGridDBColumn;
    tvCompletedType: TcxGridDBColumn;
    tvTask_Time_MinsPerUnit_NEW: TcxGridDBColumn;
    tvLast_Changed_By: TcxGridDBColumn;
    tvLast_Changed_Date: TcxGridDBColumn;
    tvLaborID: TcxGridDBColumn;
    tvMaster_Schedule_ID: TcxGridDBColumn;
    tvActive: TcxGridDBColumn;
    tvCritical: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);

  private
    FTaskID: integer;
    procedure SetTaskID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property TaskID: integer read FTaskID write SetTaskID;
  end;

var
  frmTasksChangeLog: TfrmTasksChangeLog;

implementation
uses uGasBinder, udmTasks;

{$R *.dfm}

procedure TfrmTasksChangeLog.FormCreate(Sender: TObject);
begin
  FormRev := '0.0a';
  inherited;
end;

procedure TfrmTasksChangeLog.FormShow(Sender: TObject);
var
  sLaborID: String;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  sLaborID := IntToStr(FTaskID);

  qryTasksChangeLog.DisableControls;
  try
    qryTasksChangeLog.Close;
    qryTasksChangeLog.Open;

    if FTaskID <> 0 then
    begin
      tv.DataController.Filter.BeginUpdate;
      try
        tv.DataController.Filter.Root.Clear;
        tv.DataController.Filter.Root.AddItem
            (tvLaborID, foEqual, sLaborID, sLaborID);
      finally
        tv.DataController.Filter.Active := True;
        tv.DataController.Filter.EndUpdate;
      end;
    end;


  finally
    qryTasksChangeLog.EnableControls;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmTasksChangeLog.SetTaskID(const Value: integer);
begin
  FTaskID := Value;
end;

end.
