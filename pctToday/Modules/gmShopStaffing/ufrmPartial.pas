unit ufrmPartial;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, System.Actions,
  Vcl.ActnList, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxLabel, cxDBEdit,
  cxMemo, cxMaskEdit, cxDropDownEdit, cxCalendar, System.UITypes,
  FireDAC.UI.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys,
  FireDAC.Phys.MSSQL, FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, Vcl.StdCtrls,
  Vcl.Grids, Vcl.DBGrids, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridCustomTableView, cxGridCardView, cxGridDBCardView, cxGridCustomView,
  cxGridCustomLayoutView, cxClasses, cxGridLevel, cxGrid, cxGridTableView,
  cxGridDBTableView, dxCore, cxDateUtils;

type
  TfrmPartial = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    cxTextEdit1: TcxTextEdit;
    cxTextEdit2: TcxTextEdit;
    cxLabel6: TcxLabel;
    qryEmployee: TFDQuery;
    dsEmployee: TDataSource;
    edtName: TcxDBTextEdit;
    edtDept: TcxDBTextEdit;
    qryEmployeePTO: TFDQuery;
    dsEmployeePTO: TDataSource;
    updEmployeePTO: TFDCommand;
    cxMemo1: TcxMemo;
    cxDateEdit1: TcxDateEdit;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure qryEmployeePTOAfterOpen(DataSet: TDataSet);
    procedure cxMemo1Enter(Sender: TObject);
  private
    FEmployeeID: integer;
    FUserID: string;
    Changed: boolean;
    { Private declarations }
  public
    { Public declarations }
    property EmployeeID: integer read FEmployeeID write FEmployeeID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmPartial: TfrmPartial;

implementation

{$R *.dfm}

uses udmShopStaffing;

procedure TfrmPartial.acCancelExecute(Sender: TObject);
begin
  cxMemo1.Lines.Clear;
  CHanged := False;
  Close;
end;

procedure TfrmPartial.acSaveExecute(Sender: TObject);
begin
  updEmployeePTO.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  updEmployeePTO.ParamByName('Date').AsDateTime := Now;
  updEmployeePTO.ParamByName('Comments').AsString := cxMemo1.Text;
  updEmployeePTO.Execute();
  Changed := False;
  Close;
end;

procedure TfrmPartial.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := Changed;
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmPartial.cxMemo1Enter(Sender: TObject);
begin
  Changed := True;
end;

procedure TfrmPartial.qryEmployeePTOAfterOpen(DataSet: TDataSet);
begin
  cxMemo1.Lines.Clear;
  cxMemo1.Text := DataSet.FieldByName('Comments').AsString;
  cxDateEdit1.Date := DataSet.FieldByName('PTODate').AsDateTime;
end;

procedure TfrmPartial.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if Changed then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      updEmployeePTO.ParamByName('EmployeeID').AsInteger := FEmployeeID;
      updEmployeePTO.ParamByName('Date').AsDateTime := Now;
      updEmployeePTO.ParamByName('Comments').AsString := cxMemo1.Text;
      updEmployeePTO.Execute();
    end;
  end;
end;

procedure TfrmPartial.FormShow(Sender: TObject);
begin
  Changed := False;
  qryEmployee.Close;
  qryEmployee.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  qryEmployee.Open();

  qryEmployeePTO.Close;
  qryEmployeePTO.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  qryEmployeePTO.ParamByName('Date').AsDateTime := Now;
  qryEmployeePTO.Open();

  cxDateEdit1.Date := Now;

  toolbar1.SetFocus;
end;

end.
