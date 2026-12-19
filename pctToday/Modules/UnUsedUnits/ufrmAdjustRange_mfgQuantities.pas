unit ufrmAdjustRange;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue, cxGraphics,
  cxMemo, cxDBEdit, cxDropDownEdit, cxLabel, cxControls, cxContainer, cxEdit,
  cxTextEdit, cxMaskEdit, cxCalendar, StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, DB, cxDBData, cxCheckBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  cxDBLookupComboBox, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPSContainerLnk, PCTPrint, uHandleQuotes;

type
  TfrmAdjustRange = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    pnlCS: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    cxLabel38: TcxLabel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    cxAdjust: TcxTextEdit;
    cxAdjustBy: TcxTextEdit;
    cxAdjustDate: TcxDateEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure edClosedByCSPropertiesEditValueChanged(Sender: TObject);
    procedure gvPartsMfgNeededPropertiesEditValueChanged(Sender: TObject);
    procedure gvPartsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure gvPartsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvPartsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvPartsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    function VarNullToString(varValue: Variant):String ;
    procedure edClosedByMfg1PropertiesEditValueChanged(Sender: TObject);
    procedure cxTextEdit1PropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sWoNum, sType, sJobNum, sPart, sMfgTime, sFinishTime, sFormName, sAccess, sAllowSF, sGridKey : String;
    bAdmin : Boolean;
  end;

var
  frmAdjustRange: TfrmAdjustRange;

implementation
uses udmMfgQuantities, uGasBinder, ufrmMfgQuantities, ufrmWorkorderScorecardForm;

{$R *.dfm}

procedure TfrmAdjustRange.btnCancelClick(Sender: TObject);
begin
  inherited;
  cxAdjust.Clear;
end;

procedure TfrmAdjustRange.btnPostClick(Sender: TObject);
var sComplete, sSql1, sQty, sParts, sParts2, sPartsList, sMfgMissing, sMDate : string;
    lstParts : TStringList;
    I, sRecID : Integer;
begin
  inherited;
  Toolbar1.SetFocus;


  with dmMfgQuantities.ADOCommand1 do begin
    CommandText := 'UPDATE Calendar SET AdjRange = '''+cxAdjust.Text+''', Adj_By = '''+gasBinder.UserID+''', Adj_Date = '''+DateToStr(Now)+'''' +
                    'WHERE (CalendarDays  >= GETDATE() - 1) ';
    Execute;
  end;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmAdjustRange.cxTextEdit1PropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  if cxAdjustDate.Text = '' then begin
    cxAdjustDate.Text := DateTimeToStr(Now);
    cxAdjustBy.Text   := gasBinder.UserID;
  end;
  Toolbar1.SetFocus;
end;

procedure TfrmAdjustRange.edClosedByCSPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;


  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmAdjustRange.edClosedByMfg1PropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmAdjustRange.FormCreate(Sender: TObject);
begin
  FormRev := '1.5a';
  inherited;

end;

procedure TfrmAdjustRange.FormShow(Sender: TObject);
var bAllow : Boolean;
begin
  inherited;
  Toolbar1.SetFocus;


end;

procedure TfrmAdjustRange.gvPartsCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmAdjustRange.gvPartsColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmAdjustRange.gvPartsEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then
    Abort;
end;

procedure TfrmAdjustRange.gvPartsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
    if (key = VK_DOWN) or (key = VK_UP)  then
      Abort;
end;

procedure TfrmAdjustRange.gvPartsMfgNeededPropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
end;

function TfrmAdjustRange.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.
