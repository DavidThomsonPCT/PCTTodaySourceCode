unit ufrmLeadSource;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.Grids, Vcl.DBGrids,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxCurrencyEdit,
  cxDBLookupComboBox, cxTextEdit;

type
  TfrmLeadSource = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    datSources: TFDQuery;
    dsSources: TDataSource;
    qryCategories: TFDQuery;
    dsCategories: TDataSource;
    qryTypes: TFDQuery;
    dsTypes: TDataSource;
    pnlSources: TJvCaptionPanel;
    grdSources: TcxGrid;
    tvSources: TcxGridDBTableView;
    tvSourcesSrcID: TcxGridDBColumn;
    tvSourcesCatID: TcxGridDBColumn;
    tvSourcesName: TcxGridDBColumn;
    lvSources: TcxGridLevel;
    tvSourcesUsedCount: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datSourcesNewRecord(DataSet: TDataSet);
    procedure tvSourcesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
  private
    FCategoryID: Integer;
    FTypeID: integer;
    { Private declarations }
  public
    { Public declarations }
    property TypeID: integer read FTypeID write FTypeID;
    property CategoryID: Integer read FCategoryID write FCategoryID;
  end;

var
  frmLeadSource: TfrmLeadSource;

implementation

{$R *.dfm}

uses udmLeadTypeCategorySource;

procedure TfrmLeadSource.acCancelExecute(Sender: TObject);
begin
  datSources.Cancel;
end;

procedure TfrmLeadSource.acNewExecute(Sender: TObject);
begin
  if datSources.State in [dsEdit, dsInsert] then datSources.Post;
  datSources.Insert;
end;

procedure TfrmLeadSource.acSaveExecute(Sender: TObject);
begin
  if datSources.State in [dsEdit, dsInsert] then datSources.Post;
end;

procedure TfrmLeadSource.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datSources.Active and (datSources.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmLeadSource.datSourcesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('CatID').AsInteger := FCategoryID;
end;

procedure TfrmLeadSource.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datSources.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datSources.Post;
    end;
  end;
end;

procedure TfrmLeadSource.FormShow(Sender: TObject);
begin
  qryTypes.Close;
  qryTypes.ParamByName('TypeID').AsInteger := FTypeID;
  qryTypes.Open;

  pnlSources.Caption := 'Lead Type: '+qryTypes.FieldByName('Name').AsString;

  qryCategories.Close;
  qryCategories.ParamByName('TypeID').AsInteger := FTypeID;
  qryCategories.Open;

  datSources.Close;
  datSources.ParamByName('CatID').AsInteger := FCategoryID;
  datSources.Open;
end;

procedure TfrmLeadSource.tvSourcesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
