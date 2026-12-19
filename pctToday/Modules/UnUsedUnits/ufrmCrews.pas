unit ufrmCrews;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid, ToolWin,
  cxTextEdit;

type
  TfrmCrews = class(TPCTSecureForm)
    gvCrews: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvCrewsID: TcxGridDBColumn;
    gvCrewsEmployeeName: TcxGridDBColumn;
    gvCrewsSubDept: TcxGridDBColumn;
    gvCrewsCrew: TcxGridDBColumn;
    gvCrewsSort: TcxGridDBColumn;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnGoldenKey: TToolButton;
    ToolButton3: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvCrewsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvCrewsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure gvCrewsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvCrewsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure gvCrewsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure gvCrewsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnGoldenKeyClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String ;
  private
    { Private declarations }
  public
    { Public declarations }
    sACrew : String;
    bAdmin : Boolean;
  end;

var
  frmCrews: TfrmCrews;

implementation
uses ufrmInstallSchedule, uGASBinder;

{$R *.dfm}

procedure TfrmCrews.btnGoldenKeyClick(Sender: TObject);
begin
  inherited;
  bAdmin := True;
end;

procedure TfrmCrews.FormCreate(Sender: TObject);
begin
  FormRev := '0.0e';
  inherited;

end;

procedure TfrmCrews.FormShow(Sender: TObject);
var bAllow : Boolean;
begin
  inherited;
  Toolbar1.SetFocus;
  screen.cursor := crArrow;

  with frmInstallSchedule.qryCrews do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * ');
    sql.Add('FROM Install_Employees ');
    sql.Add('WHERE SubDept = ''Install'' AND EmployeeName <> '''' ');
    Open;
  end;

    //New Golden Key Method
  with frmInstallSchedule.qryAllowCrew do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * ');
    Sql.Add('FROM Users ');
    Sql.Add('WHERE UserID = '''+gasBinder.UserID+''' ');
    Open;
    sACrew := VarNullToString(FieldValues['AllowCrew']);
    if sACrew = 'True' then bAllow := True;
  end;

  if bAllow then btnGoldenKey.Enabled := True else btnGoldenKey.Enabled := False;

  bAdmin := False;

end;

procedure TfrmCrews.gvCrewsCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  inherited;
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmCrews.gvCrewsColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  inherited;
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmCrews.gvCrewsCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCrews.gvCrewsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := True;

  if gvCrews.DataController.FocusedRowIndex = -1 then AAllow := True;
  if ((gvCrews.DataController.FocusedRowIndex > -1) AND (AItem = gvCrewsEmployeeName) OR
      (gvCrews.DataController.FocusedRowIndex > -1) AND (AItem = gvCrewsSubDept)) then AAllow := False;

  if bAdmin then AAllow := True;

end;

procedure TfrmCrews.gvCrewsEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
//    if (key = VK_DOWN) or (key = VK_UP) then
//    Abort;
end;

procedure TfrmCrews.gvCrewsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
//  if gvCrews.Controller.FocusedRowIndex = -1 then
//    if (key = VK_DOWN) or (key = VK_UP) then
//      Abort;
end;

function TfrmCrews.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.
