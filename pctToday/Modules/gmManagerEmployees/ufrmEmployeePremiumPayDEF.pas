unit ufrmEmployeePremiumPayDEF;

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
  Datasnap.Provider, cxContainer, cxTextEdit, cxDBEdit, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxDropDownEdit, cxMaskEdit, cxLookupEdit,
  cxDBLookupEdit, Vcl.StdCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxMemo, System.UITypes, dxUIAClasses;

type
  TfrmEmployeePremiumPayDEF = class(TForm)
    dsEmpPremiumPays: TDataSource;
    pnlToolBar: TPanel;
    dsReasons: TDataSource;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    edtFullName: TcxDBTextEdit;
    Label1: TLabel;
    dsEmployee: TDataSource;
    datEmpPremiumPays: TFDQuery;
    qryReasons: TFDQuery;
    qryEmployee: TFDQuery;
    pnlEmpPoints: TJvCaptionPanel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label2: TLabel;
    edtIssuedDate: TcxDBDateEdit;
    edtLoggedDate: TcxDBDateEdit;
    edtLoggedby: TcxDBTextEdit;
    mNotes: TcxDBMemo;
    cbReasonID: TcxDBLookupComboBox;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datEmpPremiumPaysNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
    FEmployeeID: integer;
    FUserID: String;
    FID: integer;
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property EmployeeID: integer read FEmployeeID write FEmployeeID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmEmployeePremiumPayDEF: TfrmEmployeePremiumPayDEF;

implementation

{$R *.dfm}

uses udmManagerEmployees;

{ TfrmEmployeePoints }

procedure TfrmEmployeePremiumPayDEF.acCancelExecute(Sender: TObject);
begin
  datEmpPremiumPays.Cancel;
  Close
end;

procedure TfrmEmployeePremiumPayDEF.acNewExecute(Sender: TObject);
begin
  if datEmpPremiumPays.State in [dsEdit, dsinsert] then datEmpPremiumPays.Post;
  datEmpPremiumPays.Insert;
end;

procedure TfrmEmployeePremiumPayDEF.acSaveExecute(Sender: TObject);
begin
  if datEmpPremiumPays.State in [dsEdit, dsinsert] then datEmpPremiumPays.Post;
end;

procedure TfrmEmployeePremiumPayDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datEmpPremiumPays.Active and (datEmpPremiumPays.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmEmployeePremiumPayDEF.datEmpPremiumPaysNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EmployeeID').AsInteger := FEmployeeID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmEmployeePremiumPayDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datEmpPremiumPays.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datEmpPremiumPays.Post
    else
      datEmpPremiumPays.Cancel;
  end;
end;

procedure TfrmEmployeePremiumPayDEF.FormShow(Sender: TObject);
begin
  qryReasons.Close;
  qryReasons.Open;

  qryEmployee.Close;
  qryEmployee.ParamByName('EmployeeID').Value := FEmployeeID;
  qryEmployee.Open;

  datEmpPremiumPays.Close;
  datEmpPremiumPays.ParamByName('ID').Value := FID;
  datEmpPremiumPays.Open;
end;

end.
