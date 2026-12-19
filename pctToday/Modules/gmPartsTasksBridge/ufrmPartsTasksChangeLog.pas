unit ufrmPartsTasksChangeLog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, cxStyles,
  dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, ADODB, cxBlobEdit, cxMemo,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog;

type
  TfrmPartsTasksChangeLog = class(TPCTSecureForm)
    qryPartsChangeLog: TADODataSet;
    dsPartsChangeLog: TDataSource;
    pnlMain: TPanel;
    grd: TcxGrid;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    tvID: TcxGridDBColumn;
    tvPartsTasksID: TcxGridDBColumn;
    tvPartID: TcxGridDBColumn;
    tvLaborID: TcxGridDBColumn;
    tvMultiplier: TcxGridDBColumn;
    tvActive: TcxGridDBColumn;
    tvChangeType: TcxGridDBColumn;
    tvChangeDate: TcxGridDBColumn;
    tvUserID: TcxGridDBColumn;
    tvPart: TcxGridDBColumn;
    tvPartType: TcxGridDBColumn;
    tvConstructionType: TcxGridDBColumn;
    tvSort_Dept: TcxGridDBColumn;
    tvTask_Type: TcxGridDBColumn;
    tvComments: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);

  private
    FPartID: integer;
    procedure SetPartID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property PartID: integer read FPartID write SetPartID;
  end;

var
  frmPartsTasksChangeLog: TfrmPartsTasksChangeLog;

implementation
uses uGasBinder, udmPartsTasksBridge;

{$R *.dfm}

procedure TfrmPartsTasksChangeLog.FormCreate(Sender: TObject);
begin
  FormRev := '0.1b';
  inherited;
end;

procedure TfrmPartsTasksChangeLog.FormShow(Sender: TObject);
var
  sPartID: String;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  sPartID := IntToStr(FPartID);

  qryPartsChangeLog.DisableControls;
  try
    qryPartsChangeLog.Close;
    qryPartsChangeLog.Open;

    if FPartID <> 0 then
    begin
      tv.DataController.Filter.BeginUpdate;
      try
        tv.DataController.Filter.Root.Clear;
        tv.DataController.Filter.Root.AddItem
            (tvPartID, foEqual, sPartID, sPartID);
      finally
        tv.DataController.Filter.Active := True;
        tv.DataController.Filter.EndUpdate;
      end;
    end;


  finally
    qryPartsChangeLog.EnableControls;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPartsTasksChangeLog.SetPartID(const Value: integer);
begin
  FPartID := Value;
end;

end.
