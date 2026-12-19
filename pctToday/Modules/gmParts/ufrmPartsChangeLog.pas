unit ufrmPartsChangeLog;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, cxStyles,
  dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, ADODB, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog;

type
  TfrmPartsChangeLog = class(TPCTSecureForm)
    qryPartsChangeLog: TADODataSet;
    dsPartsChangeLog: TDataSource;
    pnlMain: TPanel;
    grd: TcxGrid;
    tv: TcxGridDBTableView;
    tvPartID: TcxGridDBColumn;
    tvDescription: TcxGridDBColumn;
    tvConstructionTypeID: TcxGridDBColumn;
    tvConstructionType: TcxGridDBColumn;
    tvPartTypeID: TcxGridDBColumn;
    tvPartType: TcxGridDBColumn;
    tvDisplaySequence: TcxGridDBColumn;
    tvActive: TcxGridDBColumn;
    tvChangeType: TcxGridDBColumn;
    tvChangeDate: TcxGridDBColumn;
    tvUserID: TcxGridDBColumn;
    lv: TcxGridLevel;
    tvID: TcxGridDBColumn;
    tvFinishesID: TcxGridDBColumn;
    tvCalculated: TcxGridDBColumn;
    tvMaxValue: TcxGridDBColumn;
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
  frmPartsChangeLog: TfrmPartsChangeLog;

implementation
uses uGasBinder, udmParts;

{$R *.dfm}

procedure TfrmPartsChangeLog.FormCreate(Sender: TObject);
begin
  FormRev := '0.0c';
  inherited;
end;

procedure TfrmPartsChangeLog.FormShow(Sender: TObject);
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

procedure TfrmPartsChangeLog.SetPartID(const Value: integer);
begin
  FPartID := Value;
end;

end.
