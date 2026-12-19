unit ufrmDataDump;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, Data.DB, cxDBData,
  cxTextEdit, cxCurrencyEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.StdCtrls, Vcl.ExtCtrls,
  cxButtonEdit, System.ImageList, Vcl.ImgList, cxImageList, cxGridExportLink,
  dxScrollbarAnnotations, cxContainer, cxMaskEdit, cxDropDownEdit;

type
  TfrmDataDump = class(TForm)
    Panel2: TPanel;
    Panel3: TPanel;
    conMPCS: TFDConnection;
    qryTableInfo: TFDQuery;
    tvTableInfo: TcxGridDBTableView;
    lvTableInfo: TcxGridLevel;
    grdTableInfo: TcxGrid;
    dsTableInfo: TDataSource;
    tvTableInfoTableName: TcxGridDBColumn;
    tvTableInfoColumnCount: TcxGridDBColumn;
    tvTableInfoRowCount: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
    styHeader: TcxStyle;
    tvTableInfoThisOne: TcxGridDBColumn;
    qryData: TFDQuery;
    dsData: TDataSource;
    tvData: TcxGridDBTableView;
    lvData: TcxGridLevel;
    grdData: TcxGrid;
    Splitter1: TSplitter;
    Panel4: TPanel;
    btnExportData: TButton;
    cxImageList1: TcxImageList;
    Panel1: TPanel;
    Label1: TLabel;
    edtTablename: TEdit;
    SaveDialog1: TSaveDialog;
    lvMeta: TcxGridLevel;
    tvMeta: TcxGridDBTableView;
    qryMeta: TFDQuery;
    dsMeta: TDataSource;
    tvMetaTableName: TcxGridDBColumn;
    tvMetaColumnName: TcxGridDBColumn;
    tvMetaPositionInTable: TcxGridDBColumn;
    tvMetaDataType: TcxGridDBColumn;
    tvMetaDescription: TcxGridDBColumn;
    tvMetaIsComputed: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    tvTableInfoTableView: TcxGridDBColumn;
    qryDatabases: TFDQuery;
    cbDataBases: TcxComboBox;
    cmdSwitchDatabase: TFDCommand;
    procedure FormShow(Sender: TObject);
    procedure tvTableInfoEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvTableInfoCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvTableInfoThisOnePropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure btnExportDataClick(Sender: TObject);
    procedure edtTablenameKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbDataBasesPropertiesChange(Sender: TObject);
  private
    procedure GetMetaData;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDataDump: TfrmDataDump;

implementation

{$R *.dfm}

procedure TfrmDataDump.btnExportDataClick(Sender: TObject);
begin
  if SaveDialog1.Execute then
  begin
    ExportGridToXLSX(SaveDialog1.FileName, grdData, False, True, True, 'xlsx');
  end;
end;

procedure TfrmDataDump.cbDataBasesPropertiesChange(Sender: TObject);
begin
  with conMPCS do
  begin
    Close;
    Connected := False;
    Params.Values['Database'] := cbDataBases.Text;
  end;
  GetMetaData;
end;

procedure TfrmDataDump.edtTablenameKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  qryTableInfo.Filtered := False;
  if Key = VK_RETURN then
  begin
    if Length(Trim(edtTablename.Text)) > 0 then
    begin
      qryTableInfo.Filter := 'Upper(Tablename) LIKE '+QuotedStr('%'+UpperCase(edtTablename.Text)+'%');
      qryTableInfo.Filtered := True;
    end;
  end;
end;

procedure TfrmDataDump.FormShow(Sender: TObject);
begin
  tvData.DataController.DataSource := dsData;
  GetMetaData;

  cbDataBases.Properties.Items.Clear;
  qryDatabases.Close;
  qryDatabases.Open;
  while not qryDatabases.eof do
  begin
    cbDataBases.Properties.Items.Append(qryDatabases.FieldByName('DatabaseName').AsString);
    qryDatabases.Next;
  end;
  qryDatabases.Close;
  cbDataBases.ItemIndex := cbDataBases.Properties.Items.IndexOf('mpcs');
end;

procedure TfrmDataDump.GetMetaData;
begin
  qryTableInfo.Close;
  qryTableInfo.Open();
  qryMeta.Close;
  qryMeta.Open();
end;

procedure TfrmDataDump.tvTableInfoCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmDataDump.tvTableInfoEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvTableInfoThisOne then AAllow := True;
end;

procedure TfrmDataDump.tvTableInfoThisOnePropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  iRecordID : Integer;
  sTableName : String;
  I: Integer;
begin
  qryData.Close;
  iRecordID := tvTableInfo.Controller.SelectedRecords[0].RecordIndex;
  sTableName := tvTableInfo.DataController.GetValue(iRecordID, tvTableInfoTablename.Index);

  qryData.SQL.Clear;
  qryData.SQL.Add('SELECT * FROM '+sTableName);
  qryData.Open();

  grdData.BeginUpdate;

  tvData.DataController.ClearDetails;
  tvData.ClearItems;
  for I := tvData.ColumnCount - 1 downto 0 do
  begin
    tvData.Columns[I].Free
  end;

  tvData.DataController.DataSource := dsData;
  tvData.DataController.CreateAllItems;

  for I := 0 to tvData.ColumnCount - 1 do
  begin
    tvData.Columns[i].Width := 100;
  end;
  grdData.EndUpdate;
end;

end.
