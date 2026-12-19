unit ufrmMTOFind;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, Grids, ExtCtrls, Buttons,
  Provider, DBClient, cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridTableView,
  cxGridCustomTableView, cxGridDBTableView, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  cxCalendar, dxScrollbarAnnotations, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmMTOFind = class(TForm)
    pnlButton: TPanel;
    pnlBody: TPanel;
    dsMTO: TDataSource;
    btnOk: TButton;
    btnCancel: TButton;
    Label2: TLabel;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    tvMTO: TcxGridDBColumn;
    tvMTOOrder: TcxGridDBColumn;
    tvJobID: TcxGridDBColumn;
    tvJobNum: TcxGridDBColumn;
    tvPart: TcxGridDBColumn;
    tvJob_Name: TcxGridDBColumn;
    edtMTO: TEdit;
    tvwoNum: TcxGridDBColumn;
    tvPartDescription: TcxGridDBColumn;
    tvMTO_Notes: TcxGridDBColumn;
    tvPONum: TcxGridDBColumn;
    tvOrder_Date: TcxGridDBColumn;
    tvExpected_Date: TcxGridDBColumn;
    tvReceived_Date: TcxGridDBColumn;
    tvJobNumPart: TcxGridDBColumn;
    tvPartNum: TcxGridDBColumn;
    tvPartsCancelledDate: TcxGridDBColumn;
    tvAcctNotes: TcxGridDBColumn;
    qryMTO: TFDQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnOkClick(Sender: TObject);
    procedure tvDblClick(Sender: TObject);
    procedure edtMTOEnter(Sender: TObject);
    procedure edtMTOExit(Sender: TObject);
    procedure edtMTOKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure tvPartsCancelledDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    { Private declarations }
    MTOID: Integer;
    JOBID: Integer;
  public
    { Public declarations }
  end;

function FindMTO(AArgs: String;
  var AMTOID, AJOBID: integer): Boolean;

implementation

{$R *.dfm}

uses udmMTO;

function FindMTO(AArgs: String;
  var AMTOID, AJOBID: integer): Boolean;
var
  frmMTOFind: TfrmMTOFind;
begin
  Result := false;
  AMTOID := 0;
  AJOBID := 0;

  frmMTOFind := TfrmMTOFind.Create(Application);
  with frmMTOFind do
  begin
    edtMTO.Text := aArgs;
    try
      qryMTO.Close;
      qryMTO.ParamByName('SEARCH').AsString := edtMTO.Text;
      qryMTO.Open;
      if qryMTO.RecordCount = 1 then
      begin
        AMTOID := qryMTO.FieldByName('MTO').AsInteger;
        AJOBID := qryMTO.FieldByName('JobID').AsInteger;
        Result := true;
      end else
      begin
        if ShowModal = mrOk then
        begin
          AMTOID := MTOID;
          AJOBID := JOBID;
          Result := true;
        end;
      end;
    finally
      Free;
    end;
  end;
end;

procedure TfrmMTOFind.tvDblClick(Sender: TObject);
begin
  btnOkClick(Sender);
end;

procedure TfrmMTOFind.tvPartsCancelledDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  UhOhColumn: TcxCustomGridTableItem;
begin
  UhOhColumn := (Sender as TcxGridDBTableView).GetColumnByFieldName('Parts_CancelledDate');

  if (UhOhColumn <> nil) and
     (Length(VarToStr(ARecord.Values[UhOhColumn.Index])) > 0) then
    aStyle := dmMTO.styChanged;
end;

procedure TfrmMTOFind.edtMTOEnter(Sender: TObject);
begin
  btnOk.Default := false;
end;

procedure TfrmMTOFind.edtMTOExit(Sender: TObject);
begin
  btnOk.Default := true;
end;

procedure TfrmMTOFind.edtMTOKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    qryMTO.Close;
    qryMTO.ParamByName('SEARCH').AsString := edtMTO.Text;
    qryMTO.Open;
    if (qryMTO.RecordCount > 0) then grd.SetFocus;
  end;
end;

procedure TfrmMTOFind.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if qryMTO.Active then qryMTO.Close;
end;

procedure TfrmMTOFind.btnOkClick(Sender: TObject);
var
  iRecordID : integer;
  sMTOID, sJobID: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
begin
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tv.Controller.SelectedRecords[0].RecordIndex;
      sMTOID := VarToStr(tv.DataController.GetValue(iRecordID, tvMTO.Index));
      sJobID := VarToStr(tv.DataController.GetValue(iRecordID, tvJobID.Index));
    end;
  end;

  MTOID := StrToIntDef(sMTOID,0);
  JOBID := StrToIntDef(sJobID,0);
  ModalResult := mrOk;
end;

end.
