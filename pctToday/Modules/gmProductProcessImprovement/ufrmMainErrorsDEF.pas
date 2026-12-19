unit ufrmMainErrorsDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.Actions,
  Vcl.ActnList, cxCurrencyEdit, cxTextEdit, cxDBLookupComboBox, System.UITypes,
  dxUIAClasses, cxContainer, Vcl.StdCtrls, cxDBEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit;

type
  TfrmMainErrorsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlLookups: TJvCaptionPanel;
    tvLookups: TcxGridDBTableView;
    lvLookups: TcxGridLevel;
    grdLookups: TcxGrid;
    datProductMainErrors: TFDQuery;
    dsProductMainErrors: TDataSource;
    qrySubDepartments: TFDQuery;
    dsSubDepartments: TDataSource;
    qryDepartments: TFDQuery;
    dsDepartments: TDataSource;
    Panel1: TPanel;
    qryROProductMainErrors: TFDQuery;
    dsROProductMainErrors: TDataSource;
    ToolButton2: TToolButton;
    acNew: TAction;
    tvLookupsID: TcxGridDBColumn;
    tvLookupsError: TcxGridDBColumn;
    tvLookupsMainDepartment: TcxGridDBColumn;
    tvLookupsSubDepartmentID: TcxGridDBColumn;
    tvLookupsSubDepartment: TcxGridDBColumn;
    tvLookupsMainDepartmentID: TcxGridDBColumn;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    cxDBLookupComboBox2: TcxDBLookupComboBox;
    cxDBTextEdit1: TcxDBTextEdit;
    Button1: TButton;
    Button2: TButton;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datProductMainErrorsBeforePost(DataSet: TDataSet);
    procedure acNewExecute(Sender: TObject);
    procedure datProductMainErrorsAfterPost(DataSet: TDataSet);
    procedure tvLookupsDblClick(Sender: TObject);
    procedure tvLookupsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FTableName: String;
    { Private declarations }
  public
    { Public declarations }
    property TableName: String read FTableName write FTableName;
  end;

var
  frmMainErrorsDEF: TfrmMainErrorsDEF;

implementation

{$R *.dfm}

uses udmProductReWorks;

procedure TfrmMainErrorsDEF.acCancelExecute(Sender: TObject);
begin
  datProductMainErrors.Cancel;
  datProductMainErrors.Close;
  datProductMainErrors.ParamByName('ID').AsInteger := -1;
  datProductMainErrors.Open();
end;

procedure TfrmMainErrorsDEF.acNewExecute(Sender: TObject);
begin
  datProductMainErrors.Close;
  datProductMainErrors.ParamByName('ID').AsInteger := -1;
  datProductMainErrors.Open();
end;

procedure TfrmMainErrorsDEF.acSaveExecute(Sender: TObject);
begin
  if datProductMainErrors.State in [dsEdit, dsInsert] then datProductMainErrors.Post;
  datProductMainErrors.Close;
  datProductMainErrors.ParamByName('ID').AsInteger := -1;
  datProductMainErrors.Open();
end;

procedure TfrmMainErrorsDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := ((datProductMainErrors.Active) and (datProductMainErrors.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmMainErrorsDEF.datProductMainErrorsAfterPost(DataSet: TDataSet);
begin
  qryROProductMainErrors.Close;
  qryROProductMainErrors.Open();
end;

procedure TfrmMainErrorsDEF.datProductMainErrorsBeforePost(DataSet: TDataSet);
begin
//  if AlreadyExists(DataSet.FieldByName('Description').AsString, DataSet.FieldByName('ID').AsInteger) then
//  begin
//    MessageDlg('This Main Error already exists.', mtError, [mbOK], 0);
//    Abort;
//  end;
end;

procedure TfrmMainErrorsDEF.FormShow(Sender: TObject);
begin
  qryDepartments.Close;
  qryDepartments.Open();

  qrySubDepartments.Close;
  qrySubDepartments.Open();

  qryROProductMainErrors.Close;
  qryROProductMainErrors.Open();

  datProductMainErrors.Close;
  datProductMainErrors.ParamByName('ID').AsInteger := -1;
  datProductMainErrors.Open();
end;

procedure TfrmMainErrorsDEF.tvLookupsDblClick(Sender: TObject);
var
  iRecordID : integer;
  iID: integer;
begin
  if tvLookups.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvLookups.Controller.SelectedRecords[0].RecordIndex;
  iID := StrToIntDef(VarToStr(tvLookups.DataController.GetValue(iRecordID, tvLookupsID.Index)),0);

  datProductMainErrors.Close;
  datProductMainErrors.ParamByName('ID').AsInteger := iID;
  datProductMainErrors.Open();
  datProductMainErrors.Edit;

end;

procedure TfrmMainErrorsDEF.tvLookupsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
