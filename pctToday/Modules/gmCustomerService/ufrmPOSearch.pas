unit ufrmPOSearch;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StdCtrls, ToolWin,
  dxSkinsCore, cxControls, cxContainer, cxEdit, cxTextEdit, cxGraphics,
  cxLookAndFeels, cxLookAndFeelPainters, Vcl.AppEvnts;

type
  TfrmPOSearch = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnSearch: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    Label1: TLabel;
    edPONum: TcxTextEdit;
    Label2: TLabel;
    edWONum: TcxTextEdit;
    procedure btnSearchClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
  private
    { Private declarations }
  public
    { Public declarations }

  end;

var
  frmPOSearch: TfrmPOSearch;

implementation
uses udmWorkOrder, ufrmWorkOrder;

{$R *.dfm}

procedure TfrmPOSearch.btnCancelClick(Sender: TObject);
begin
  inherited;
  edPONum.Clear;
end;

procedure TfrmPOSearch.btnSearchClick(Sender: TObject);
var sPONum, sWONum : String;
begin
  inherited;               
  sPONum := edPONum.Text;

  with dmWorkorder.qryPONum do begin
    Close;
    sql.Clear;
    sql.Add('SELECT Door_PONum, Remake_WO FROM DoorOrders WHERE Door_PONum = ''' + sPONum + ''' ');
    Open;
  end;

  sWONum := VarNullToString(dmWorkorder.dsPONum.DataSet.FieldValues['Remake_WO']);

  edWONum.Text := sWONum;

end;

procedure TfrmPOSearch.FormCreate(Sender: TObject);
begin
  FormRev := '0.0';
  inherited;

end;
function TfrmPOSearch.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.
