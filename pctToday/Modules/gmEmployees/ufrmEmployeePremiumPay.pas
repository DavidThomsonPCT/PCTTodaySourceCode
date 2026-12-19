unit ufrmEmployeePremiumPay;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxDBLookupComboBox, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls,
  Vcl.ComCtrls, Vcl.ToolWin, System.Actions, Vcl.ActnList, Datasnap.DBClient,
  Datasnap.Provider, cxContainer, cxTextEdit, cxDBEdit, Vcl.StdCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxUIAClasses, Vcl.Menus;

type
  TfrmEmployeePremiumPay = class(TForm)
    dsEmpPremiumPays: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnNew: TToolButton;
    edtFullName: TcxDBTextEdit;
    Label1: TLabel;
    dsEmployee: TDataSource;
    tvPremiumPays: TcxGridDBTableView;
    lvPremiumPays: TcxGridLevel;
    grdPremiumPays: TcxGrid;
    tvPremiumPaysID: TcxGridDBColumn;
    tvPremiumPaysEmployeeID: TcxGridDBColumn;
    tvPremiumPaysFullName: TcxGridDBColumn;
    tvPremiumPaysNotes: TcxGridDBColumn;
    tvPremiumPaysIssuedDate: TcxGridDBColumn;
    tvPremiumPaysLoggedBy: TcxGridDBColumn;
    tvPremiumPaysLoggedDate: TcxGridDBColumn;
    qryEmpPremiumPays: TFDQuery;
    qryEmployee: TFDQuery;
    tvPremiumPaysReason: TcxGridDBColumn;
    pmDelete: TPopupMenu;
    cmdDeletePremium: TFDCommand;
    Delete1: TMenuItem;
    procedure FormShow(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure tvPremiumPaysEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPremiumPaysDblClick(Sender: TObject);
    procedure Delete1Click(Sender: TObject);
  private
    { Private declarations }
    FEmployeeID: integer;
    FUserID: String;
    procedure SetEmployeeID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure GetData;
  public
    { Public declarations }
    property EmployeeID: integer read FEmployeeID write SetEmployeeID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmEmployeePremiumPay: TfrmEmployeePremiumPay;

implementation

{$R *.dfm}

uses udmEmployees, ufrmEmployeePremiumPayDEF;

{ TfrmEmployeePoints }

procedure TfrmEmployeePremiumPay.btnNewClick(Sender: TObject);
var
  frmEmployeePremiumPayDEF: TfrmEmployeePremiumPayDEF;
begin
  Screen.Cursor := crHourGlass;
  frmEmployeePremiumPayDEF := TfrmEmployeePremiumPayDEF.Create(self);
  try
    frmEmployeePremiumPayDEF.ID := 0;
    frmEmployeePremiumPayDEF.EmployeeID := FEmployeeID;
    frmEmployeePremiumPayDEF.UserID := FUserID;
    frmEmployeePremiumPayDEF.ShowModal;
  finally
    frmEmployeePremiumPayDEF.Release;
    GetData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmEmployeePremiumPay.Delete1Click(Sender: TObject);
var
  iRecordID, iID : integer;
begin
  inherited;
  if tvPremiumPays.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;

  iRecordID := tvPremiumPays.Controller.SelectedRecords[0].RecordIndex;
  iID := StrToIntDef(VarToStr(tvPremiumPays.DataController.GetValue(iRecordID, tvPremiumPaysID.Index)),-1);
  if (MessageDlg('Delete Record.'+#13+#10+'Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    cmdDeletePremium.ParamByName('ID').AsInteger := iID;
    cmdDeletePremium.Execute();

    qryEmpPremiumPays.Close;
    qryEmpPremiumPays.ParamByName('EmployeeID').Value := FEmployeeID;
    qryEmpPremiumPays.Open;
  end;
end;

procedure TfrmEmployeePremiumPay.FormShow(Sender: TObject);
begin
  GetData;
end;

procedure TfrmEmployeePremiumPay.GetData;
begin
  qryEmployee.Close;
  qryEmployee.ParamByName('EmployeeID').Value := FEmployeeID;
  qryEmployee.Open;

  qryEmpPremiumPays.Close;
  qryEmpPremiumPays.ParamByName('EmployeeID').Value := FEmployeeID;
  qryEmpPremiumPays.Open;
end;

procedure TfrmEmployeePremiumPay.SetEmployeeID(const Value: integer);
begin
  FEmployeeID := Value;
end;

procedure TfrmEmployeePremiumPay.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmEmployeePremiumPay.tvPremiumPaysDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID, sEmployeeID: String;
  frmEmployeePremiumPayDEF: TfrmEmployeePremiumPayDEF;
begin
  Screen.Cursor := crHourGlass;
  iRecordID := tvPremiumPays.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvPremiumPays.DataController.GetValue(iRecordID, tvPremiumPaysID.Index));
  sEmployeeID := VarToStr(tvPremiumPays.DataController.GetValue(iRecordID, tvPremiumPaysEmployeeID.Index));

  frmEmployeePremiumPayDEF := TfrmEmployeePremiumPayDEF.Create(self);
  try
    frmEmployeePremiumPayDEF.EmployeeID := StrToIntDef(sEmployeeID,0);
    frmEmployeePremiumPayDEF.ID := StrToIntDef(sID,0);
    frmEmployeePremiumPayDEF.UserID := FUserID;
    frmEmployeePremiumPayDEF.ShowModal;
  finally
    frmEmployeePremiumPayDEF.Release;
  end;
  GetData;
  Screen.Cursor := crDefault;
end;

procedure TfrmEmployeePremiumPay.tvPremiumPaysEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
