unit ufrmAddEmployee;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.Menus,
  System.Actions, Vcl.ActnList, Vcl.StdCtrls, cxButtons, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, Data.DB,
  Data.Win.ADODB, cxLabel, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, System.UITypes, Vcl.Grids, Vcl.DBGrids, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmAddEmployee = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    dsCrossTrained: TDataSource;
    dsEmployees: TDataSource;
    cbEmployeeID: TcxDBLookupComboBox;
    ActionList1: TActionList;
    cxButton1: TcxButton;
    acSave: TAction;
    acCancel: TAction;
    cxButton2: TcxButton;
    datCrossTrained: TFDQuery;
    qryEmployees: TFDQuery;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datCrossTrainedNewRecord(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAddEmployee: TfrmAddEmployee;

implementation

{$R *.dfm}

uses udmShopStaffing;

procedure TfrmAddEmployee.acCancelExecute(Sender: TObject);
begin
  datCrossTrained.Cancel;
end;

procedure TfrmAddEmployee.acSaveExecute(Sender: TObject);
begin
  if datCrossTrained.State in [dsInsert,dsEdit] then datCrossTrained.Post;
end;

procedure TfrmAddEmployee.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datCrossTrained.Active and (datCrossTrained.State in [dsInsert,dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmAddEmployee.datCrossTrainedNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('CrossDepartment').AsString := 'Engineering';
end;

procedure TfrmAddEmployee.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datCrossTrained.State in [dsInsert,dsEdit] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datCrossTrained.Post
    else
      datCrossTrained.Cancel;
  end;
end;

procedure TfrmAddEmployee.FormShow(Sender: TObject);
begin
  qryEmployees.Close;
  qryEmployees.Open;

  datCrossTrained.Close;
  datCrossTrained.Open;
end;

end.
