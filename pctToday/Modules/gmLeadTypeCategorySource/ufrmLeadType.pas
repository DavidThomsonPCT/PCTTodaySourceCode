unit ufrmLeadType;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxCurrencyEdit, cxTextEdit;

type
  TfrmLeadType = class(TForm)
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
    datTypes: TFDQuery;
    dsTypes: TDataSource;
    tvTypes: TcxGridDBTableView;
    lvTypes: TcxGridLevel;
    grdTypes: TcxGrid;
    tvTypesTypeID: TcxGridDBColumn;
    tvTypesName: TcxGridDBColumn;
    tvTypesUsed: TcxGridDBColumn;
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure tvTypesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    FTypeID: integer;
    { Private declarations }
  public
    { Public declarations }
    property TypeID: integer read FTypeID write FTypeID;
  end;

var
  frmLeadType: TfrmLeadType;

implementation

{$R *.dfm}

uses udmLeadTypeCategorySource;

procedure TfrmLeadType.acCancelExecute(Sender: TObject);
begin
  datTypes.Cancel;
end;

procedure TfrmLeadType.acNewExecute(Sender: TObject);
begin
  if datTypes.State in [dsEdit, dsInsert] then datTypes.Post;
  datTypes.Insert;
end;

procedure TfrmLeadType.acSaveExecute(Sender: TObject);
begin
  if datTypes.State in [dsEdit, dsInsert] then datTypes.Post;
end;

procedure TfrmLeadType.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datTypes.Active and (datTypes.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmLeadType.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datTypes.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datTypes.Post;
    end;
  end;
end;

procedure TfrmLeadType.FormShow(Sender: TObject);
begin
  datTypes.Close;
  datTypes.Open;
end;

procedure TfrmLeadType.tvTypesCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
