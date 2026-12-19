unit ufrmOptionsImport;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxCore,
  cxDateUtils, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit,
  cxLabel, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, Data.Win.ADODB, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, System.UITypes, dxmdaset, System.StrUtils;

type
  TfrmOptionsImport = class(TForm)
    ActionList1: TActionList;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    acSave: TAction;
    acCancel: TAction;
    pnlProjectInfo: TJvCaptionPanel;
    JvCaptionPanel1: TJvCaptionPanel;
    qryProjectInfo: TFDQuery;
    dsProjectInfo: TDataSource;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    edtBuilder: TcxDBTextEdit;
    edtProjectName: TcxDBTextEdit;
    edtLoggedDate: TcxDateEdit;
    edtLoggedBy: TcxTextEdit;
    tvImport: TcxGridDBTableView;
    lvImport: TcxGridLevel;
    grdImport: TcxGrid;
    conImport: TADOConnection;
    qryImport: TADODataSet;
    dsImport: TDataSource;
    tvImportOptionCode: TcxGridDBColumn;
    tvImportOptionCategory: TcxGridDBColumn;
    tvImportDescription: TcxGridDBColumn;
    tvImportChoice1Name: TcxGridDBColumn;
    tvImportChoice2Name: TcxGridDBColumn;
    mImport: TdxMemData;
    datOptionsCabinets: TFDQuery;
    qryOptionsCategories: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure tvImportEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FProjectID: integer;
    FUserID: String;
    FFileName: String;
    FDataChanged: boolean;
    { Private declarations }
    procedure TransferToMem(ado: TADODataSet);
    function GetOptionsCategoryID(const aOptionsCategory: String): integer;
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
    property FileName: String read FFileName write FFileName;
  end;

var
  frmOptionsImport: TfrmOptionsImport;

implementation

{$R *.dfm}

uses udmOptions;

procedure TfrmOptionsImport.acCancelExecute(Sender: TObject);
begin
  conImport.Close;
  qryImport.Close;
  mImport.Close;
  Close;
end;

procedure TfrmOptionsImport.acSaveExecute(Sender: TObject);
begin
  datOptionsCabinets.Close;
  datOptionsCabinets.Open();
  mImport.First;
  while not mImport.eof do
  begin
    datOptionsCabinets.Insert;
    datOptionsCabinets.FieldByName('ProjectID').AsInteger := FProjectID;
   	datOptionsCabinets.FieldByName('OptionsCategoryID').AsInteger := GetOptionsCategoryID(mImport.FieldByName('Option Category').AsString);
	  datOptionsCabinets.FieldByName('OptionCode').AsString := mImport.FieldByName('Option Code').AsString;
    datOptionsCabinets.FieldByName('Description').AsString := mImport.FieldByName('Description').AsString;
    datOptionsCabinets.FieldByName('Choice1').AsString := mImport.FieldByName('Choice 1 Name').AsString;
    datOptionsCabinets.FieldByName('Choice2').AsString := mImport.FieldByName('Choice 2 Name').AsString;
    datOptionsCabinets.FieldByName('LoggedBy').AsString := FUserID;
    datOptionsCabinets.FieldByName('LoggedDate').AsDateTime := Now;
    datOptionsCabinets.FieldByName('InActiveDate').Clear;
    datOptionsCabinets.Post;
    mImport.Next;
  end;
  MessageDlg('Options Imported.', mtConfirmation, [mbOK], 0);
  FDataChanged := False;
  Close;
end;

procedure TfrmOptionsImport.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := mImport.Active and ((mImport.State in [dsInsert, dsEdit]) or FDataChanged);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmOptionsImport.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if FDataChanged or (mImport.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then acSave.Execute;
  end;
end;

procedure TfrmOptionsImport.FormShow(Sender: TObject);
begin
  qryOptionsCategories.Close;
  qryOptionsCategories.Open();

  qryProjectInfo.Close;
  qryProjectInfo.ParamByName('ProjectID').AsInteger := FProjectID;
  qryProjectInfo.Open();

  edtLoggedDate.Date := Now;
  edtLoggedBy.Text := FUserID;

  if FileExists(FFileName) then
  begin
    conImport.Close;
    qryImport.Close;

    if ContainsText(FFileName,'xlsx') then
    begin
      conImport.ConnectionString :=
        'Provider=Microsoft.ACE.OLEDB.12.0;'+
        'Data Source='+FFilename+';'+
        'Extended Properties="Excel 12.0 Xml;HDR=YES;IMEX=1";';

      qryImport.Open;
      TransferToMem(qryImport);
      tvImport.Controller.FocusedRowIndex := 0;
    end
    else
    if ContainsText(FFileName,'xls') then
    begin
      conImport.ConnectionString :=
        'Provider=Microsoft.Jet.OLEDB.4.0;'+
        'Data Source='+FFilename+';'+
        'Extended Properties="Excel 8.0;HDR=Yes";';

      qryImport.Open;
      TransferToMem(qryImport);
      tvImport.Controller.FocusedRowIndex := 0;
    end;
  end
  else
    MessageDlg('Cannot find file.', mtError, [mbOK], 0);
end;

function TfrmOptionsImport.GetOptionsCategoryID(
  const aOptionsCategory: String): integer;
begin
  Result := 0;
  if qryOptionsCategories.Locate('Description',aOptionsCategory,[]) then
  begin
    Result := qryOptionsCategories.FieldByName('ID').AsInteger;
  end;
end;

procedure TfrmOptionsImport.TransferToMem(ado: TADODataSet);
var
  i, j: Integer;
begin
  FDataChanged := False;
  // Set up Columns
  mImport.Close;
  mImport.Fields.Clear;
  mImport.FieldDefs.Clear;
  for i := 0 to ado.FieldCount - 1 do
  begin
    with mImport.FieldDefs.AddFieldDef do
    begin
      Name := ado.Fields[i].FieldName;
      DataType := ftString;
      Size := 250;
      Required := False;
      CreateField(mImport);
    end;
  end;

  // Set up Copy data
  mImport.Open;
  ado.First;
  FDataChanged := True;
  while not ado.eof do
  begin
    mImport.Append;
    for j := 0 to ado.FieldCount - 1 do
    begin
      mImport.Fields[j].Value := ado.Fields[j].Value;
    end;
    mImport.Post;
    ado.Next;
  end;

  dsImport.DataSet := mImport;
  qryImport.Close;
end;

procedure TfrmOptionsImport.tvImportEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
