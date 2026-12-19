unit ufrmPhoneListDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxDBEdit,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.StdCtrls, Vcl.ExtCtrls, System.Actions,
  Vcl.ActnList, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxMaskEdit, cxSpinEdit, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCurrencyEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, System.UITypes, dxUIAClasses;

type
  TfrmPhoneListDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    Label1: TLabel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    edtFullName: TcxDBTextEdit;
    datPhoneList: TFDQuery;
    dsPhoneList: TDataSource;
    qryEmployee: TFDQuery;
    dsEmployee: TDataSource;
    pnlPhoneListInfo: TJvCaptionPanel;
    datPhoneListEmployeeID: TIntegerField;
    datPhoneListLocationID: TIntegerField;
    datPhoneListSpeedDial: TStringField;
    datPhoneListDeskPhone: TStringField;
    datPhoneListExtension: TStringField;
    datPhoneListCellPhone: TStringField;
    qryLocations: TFDQuery;
    dsLocations: TDataSource;
    tvPhoneList: TcxGridDBTableView;
    lvPhoneList: TcxGridLevel;
    grdPhoneList: TcxGrid;
    tvPhoneListEmployeeID: TcxGridDBColumn;
    tvPhoneListLocationID: TcxGridDBColumn;
    tvPhoneListDeskPhone: TcxGridDBColumn;
    tvPhoneListExtension: TcxGridDBColumn;
    tvPhoneListCellPhone: TcxGridDBColumn;
    qryDepartments: TFDQuery;
    dsDepartments: TDataSource;
    tvPhoneListDepartmentID: TcxGridDBColumn;
    datPhoneListDepartmentID: TIntegerField;
    updPhones: TFDCommand;
    delPhones: TFDCommand;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure datPhoneListNewRecord(DataSet: TDataSet);
    procedure datPhoneListAfterPost(DataSet: TDataSet);
    procedure datPhoneListBeforePost(DataSet: TDataSet);
    procedure datPhoneListAfterDelete(DataSet: TDataSet);
  private
    FUserID: String;
    FEmployeeID: integer;
    FMoveID: integer;
    { Private declarations }
  public
    { Public declarations }
    property EmployeeID: integer read FEmployeeID write FEmployeeID;
    property MoveID: integer read FMoveID write FMoveID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmPhoneListDEF: TfrmPhoneListDEF;

implementation

{$R *.dfm}

uses udmEmployees;

procedure TfrmPhoneListDEF.acCancelExecute(Sender: TObject);
begin
  datPhoneList.Cancel;
end;

procedure TfrmPhoneListDEF.acNewExecute(Sender: TObject);
begin
  if datPhoneList.State in [dsEdit, dsinsert] then datPhoneList.Post;
  datPhoneList.Insert;
end;

procedure TfrmPhoneListDEF.acSaveExecute(Sender: TObject);
begin
  if datPhoneList.State in [dsEdit, dsinsert] then datPhoneList.Post;
end;

procedure TfrmPhoneListDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datPhoneList.Active and (datPhoneList.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmPhoneListDEF.datPhoneListAfterDelete(DataSet: TDataSet);
begin
  delPhones.ParamByName('MoveID').AsInteger := FMoveID;
  delPhones.Execute();
end;

procedure TfrmPhoneListDEF.datPhoneListAfterPost(DataSet: TDataSet);
begin
  updPhones.ParamByName('EmployeeID').AsInteger := FEmployeeID;
  updPhones.ParamByName('MoveID').AsInteger := FMoveID;
  updPhones.Execute();
end;

procedure TfrmPhoneListDEF.datPhoneListBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('LocationID').IsNull then
  begin
    MessageDlg('Please select a Location.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmPhoneListDEF.datPhoneListNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EmployeeID').AsInteger := FEmployeeID;
end;

procedure TfrmPhoneListDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datPhoneList.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datPhoneList.Post
    else
      datPhoneList.Cancel;
  end;
end;

procedure TfrmPhoneListDEF.FormShow(Sender: TObject);
begin
  qryLocations.Close;
  qryLocations.Open();

  qryDepartments.Close;
  qryDepartments.Open();

  qryEmployee.Close;
  qryEmployee.ParamByName('EmployeeID').Value := FEmployeeID;
  qryEmployee.Open;

  datPhoneList.Close;
  datPhoneList.ParamByName('EmployeeID').Value := FEmployeeID;
  datPhoneList.Open;
end;

end.
