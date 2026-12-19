unit ufrmSalesTerritories;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, DB, DBClient,
  Provider, ActnList, ADODB, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxTextEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations, Vcl.AppEvnts, System.UITypes, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxDBLookupComboBox;

type
  TfrmSalesTerritories = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    pnlMain: TPanel;
    tvSalesTerritories: TcxGridDBTableView;
    lvSalesTerritories: TcxGridLevel;
    grdSalesTerritories: TcxGrid;
    dsSalesTerritories: TDataSource;
    tvSalesTerritoriesID: TcxGridDBColumn;
    tvSalesTerritoriesSalesTerritory: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    datSalesTerritories: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvSalesTerritoriesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datSalesTerritoriesBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aSalesTerritory: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSalesTerritories: TfrmSalesTerritories;

implementation

uses udmCities;

{$R *.dfm}

procedure TfrmSalesTerritories.acCancelExecute(Sender: TObject);
begin
  datSalesTerritories.Cancel;
end;

procedure TfrmSalesTerritories.acNewExecute(Sender: TObject);
begin
  if datSalesTerritories.State in [dsEdit, dsInsert] then datSalesTerritories.Post;
  datSalesTerritories.Append;
end;

procedure TfrmSalesTerritories.acPostExecute(Sender: TObject);
begin
  if datSalesTerritories.State in [dsEdit, dsInsert] then datSalesTerritories.Post;
  datSalesTerritories.Close;
  datSalesTerritories.Open;
end;

procedure TfrmSalesTerritories.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datSalesTerritories.Active and (datSalesTerritories.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmSalesTerritories.AlreadyExists(const aSalesTerritory: String): boolean;
begin
  Result := True;
  qryAlreadyExists.CLose;
  qryAlreadyExists.ParamByName('SalesTerritory').Value := aSalesTerritory;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmSalesTerritories.datSalesTerritoriesBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('SalesTerritory').AsString) then
  begin
    MessageDlg('This Sales Territory already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmSalesTerritories.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datSalesTerritories.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datSalesTerritories.Post
    else
      datSalesTerritories.Cancel;
  end;
end;

procedure TfrmSalesTerritories.FormShow(Sender: TObject);
begin
  datSalesTerritories.Close;
  datSalesTerritories.Open();
end;

procedure TfrmSalesTerritories.tvSalesTerritoriesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
