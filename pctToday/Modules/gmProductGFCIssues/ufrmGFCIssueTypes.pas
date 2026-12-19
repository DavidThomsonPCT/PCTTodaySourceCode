unit ufrmGFCIssueTypes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, System.Actions,
  Vcl.ActnList, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, System.ImageList,
  Vcl.ImgList, dxmdaset, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCurrencyEdit, cxTextEdit,
  Vcl.StdCtrls, Datasnap.DBClient, Datasnap.Provider, System.UITypes,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxDBLookupComboBox, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.StrUtils;

type
  TfrmGFCIssueTypes = class(TForm)
    img: TImageList;
    pnlToolbar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsTypes: TDataSource;
    tvTypes: TcxGridDBTableView;
    lvTypes: TcxGridLevel;
    grdTypes: TcxGrid;
    datTypes: TFDQuery;
    tvTypesID: TcxGridDBColumn;
    tvTypesProductLineID: TcxGridDBColumn;
    tvTypesDescription: TcxGridDBColumn;
    qryProductLines: TFDQuery;
    dsProductLines: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure tvTypesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvTypesProductLineIDStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    { Private declarations }
    procedure GetData();
  public
    { Public declarations }
  end;

var
  frmGFCIssueTypes: TfrmGFCIssueTypes;

implementation

{$R *.dfm}

uses udmProductGFCIssues, ugasBinder;

{ TfrmYellow }

procedure TfrmGFCIssueTypes.acCancelExecute(Sender: TObject);
begin
  datTypes.Cancel;
  GetData();
end;

procedure TfrmGFCIssueTypes.acSaveExecute(Sender: TObject);
begin
  if datTypes.State in [dsInsert,dsEdit] then datTypes.Post;
  GetData();
end;

procedure TfrmGFCIssueTypes.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    (datTypes.Active) and (datTypes.State in [dsInsert,dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmGFCIssueTypes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datTypes.State in [dsInsert,dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datTypes.Post
    else
      datTypes.Cancel;
  end;
end;

procedure TfrmGFCIssueTypes.FormShow(Sender: TObject);
begin
  qryProductLines.Close;
  qryProductLines.Open();
  GetData();
end;

procedure TfrmGFCIssueTypes.GetData();
begin
  datTypes.Close;
  datTypes.Open;
end;

procedure TfrmGFCIssueTypes.tvTypesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := True;
  if (AItem = tvTypesID) then AAllow := False;
end;

procedure TfrmGFCIssueTypes.tvTypesProductLineIDStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[AItem.Index]));
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := gasBinder.styAppliance;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
end;

end.
