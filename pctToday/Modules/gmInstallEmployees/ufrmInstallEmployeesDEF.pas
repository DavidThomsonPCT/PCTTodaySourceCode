unit ufrmInstallEmployeesDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit,
  cxImageComboBox, Vcl.StdCtrls, cxTextEdit, cxDBEdit, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Vcl.ExtCtrls, Data.DB, Datasnap.Provider,
  Datasnap.DBClient, Data.Win.ADODB, cxCheckBox, Vcl.ComCtrls, Vcl.ToolWin,
  System.Actions, Vcl.ActnList;

type
  TfrmInstallEmployeesDEF = class(TForm)
    pnlToolBar: TPanel;
    pnlInstaller: TJvCaptionPanel;
    cxDBTextEdit1: TcxDBTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    datInstaller: TADODataSet;
    cdsInstaller: TClientDataSet;
    dspInstaller: TDataSetProvider;
    dsInstaller: TDataSource;
    edtDriver: TcxDBCheckBox;
    edtHelper: TcxDBCheckBox;
    datInstallerEmployeeName: TWideStringField;
    datInstallerSubDept: TWideStringField;
    datInstallerHelper: TIntegerField;
    datInstallerDriver: TIntegerField;
    updInstallEmployees: TADOCommand;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    ToolButton2: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    procedure FormShow(Sender: TObject);
    procedure cdsInstallerNewRecord(DataSet: TDataSet);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
  private
    FEmployeeName: String;
    procedure SetEmployeeName(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property EmployeeName: String read FEmployeeName write SetEmployeeName;
  end;

var
  frmInstallEmployeesDEF: TfrmInstallEmployeesDEF;

implementation

{$R *.dfm}

uses udmInstallEmployees;

{ TfrmInstallEmployeesDEF }

procedure TfrmInstallEmployeesDEF.acCancelExecute(Sender: TObject);
begin
  if cdsInstaller.State in [dsInsert, dsEdit] then cdsInstaller.Cancel;

  cdsInstaller.Close;
  datInstaller.Parameters.ParamByName('EmployeeName').Value := FEmployeeName;
  cdsInstaller.Open;
end;

procedure TfrmInstallEmployeesDEF.acNewExecute(Sender: TObject);
begin
  acSaveExecute(self);

  cdsInstaller.Close;
  datInstaller.Parameters.ParamByName('EmployeeName').Value := '';
  cdsInstaller.Open;
end;

procedure TfrmInstallEmployeesDEF.acSaveExecute(Sender: TObject);
begin
  if cdsInstaller.State in [dsInsert, dsEdit] then cdsInstaller.Post;

  FEmployeeName := cdsInstaller.FieldByName('EmployeeName').AsString;

  updInstallEmployees.Parameters.ParamByName('EmployeeName').Value := cdsInstaller.FieldByName('EmployeeName').AsString;
  updInstallEmployees.Parameters.ParamByName('Driver').Value := cdsInstaller.FieldByName('Driver').AsString;
  updInstallEmployees.Parameters.ParamByName('Helper').Value := cdsInstaller.FieldByName('Helper').AsString;
  updInstallEmployees.Execute;

  cdsInstaller.Close;
  datInstaller.Parameters.ParamByName('EmployeeName').Value := FEmployeeName;
  cdsInstaller.Open;
end;

procedure TfrmInstallEmployeesDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := cdsInstaller.Active and
    ((cdsInstaller.State in [dsEdit, dsInsert]) or (cdsInstaller.ChangeCount > 0));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmInstallEmployeesDEF.cdsInstallerNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Driver').AsString := '0';
  DataSet.FieldByName('Helper').AsString := '0';
end;

procedure TfrmInstallEmployeesDEF.FormShow(Sender: TObject);
begin
  cdsInstaller.Close;
  datInstaller.Parameters.ParamByName('EmployeeName').Value := FEmployeeName;
  cdsInstaller.Open;
end;

procedure TfrmInstallEmployeesDEF.SetEmployeeName(const Value: String);
begin
  FEmployeeName := Value;
end;

end.
