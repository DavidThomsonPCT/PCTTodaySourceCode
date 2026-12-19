unit ufrmEmployeesDiscDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxUIAClasses, cxLabel, cxHyperLinkEdit, cxCurrencyEdit;

type
  TfrmEmployeesDiscDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsEmployeeDiscs: TDataSource;
    ToolButton1: TToolButton;
    datEmployeeDiscs: TFDQuery;
    Panel1: TPanel;
    qryEmployee: TFDQuery;
    dsEmployee: TDataSource;
    cxLabel1: TcxLabel;
    edtFullName: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edtDepartment: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    cxLabel6: TcxLabel;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    edtDominance: TcxDBCurrencyEdit;
    edtInfluence: TcxDBCurrencyEdit;
    edtSteadiness: TcxDBCurrencyEdit;
    edtConscientious: TcxDBCurrencyEdit;
    cxLabel9: TcxLabel;
    hlDoDontLink: TcxDBHyperLinkEdit;
    cxLabel3: TcxLabel;
    edtManager: TcxDBTextEdit;
    edtHireDate: TcxDBDateEdit;
    cxLabel4: TcxLabel;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datEmployeeDiscsNewRecord(DataSet: TDataSet);
  private
    FEmployeeID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property EmployeeID: integer read FEmployeeID write FEmployeeID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmEmployeesDiscDEF: TfrmEmployeesDiscDEF;

implementation

uses udmEmployeesDisc;

{$R *.dfm}

procedure TfrmEmployeesDiscDEF.acCancelExecute(Sender: TObject);
begin
  datEmployeeDiscs.Cancel;
end;

procedure TfrmEmployeesDiscDEF.acNewExecute(Sender: TObject);
begin
  if datEmployeeDiscs.State in [dsEdit, dsInsert] then datEmployeeDiscs.Post;
  datEmployeeDiscs.Insert;
end;

procedure TfrmEmployeesDiscDEF.acSaveExecute(Sender: TObject);
begin
  if datEmployeeDiscs.State in [dsEdit, dsInsert] then datEmployeeDiscs.Post;
end;

procedure TfrmEmployeesDiscDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datEmployeeDiscs.Active and (datEmployeeDiscs.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmEmployeesDiscDEF.datEmployeeDiscsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EmployeeID').AsInteger := FEmployeeID;
end;

procedure TfrmEmployeesDiscDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datEmployeeDiscs.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datEmployeeDiscs.Post
    else
      datEmployeeDiscs.Cancel;
  end;
end;

procedure TfrmEmployeesDiscDEF.FormShow(Sender: TObject);
begin
  qryEmployee.Close;
  qryEmployee.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  qryEmployee.Open();

  datEmployeeDiscs.Close;
  datEmployeeDiscs.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  datEmployeeDiscs.Open;
end;

end.




