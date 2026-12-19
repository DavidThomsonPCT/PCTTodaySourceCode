unit ufrmDoorAppliedMoldingsDEF;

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
  dxScrollbarAnnotations, Vcl.AppEvnts, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxContainer, cxLabel,
  cxDBLookupComboBox, System.UITypes;

type
  TfrmDoorAppliedMoldingsDEF = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    dsDoorAppliedMoldings: TDataSource;
    pnlMain: TPanel;
    tvDoorAppliedMoldings: TcxGridDBTableView;
    lvDoorAppliedMoldings: TcxGridLevel;
    grdDoorAppliedMoldings: TcxGrid;
    tvDoorAppliedMoldingsID: TcxGridDBColumn;
    tvDoorAppliedMoldingsDescription: TcxGridDBColumn;
    datDoorAppliedMoldings: TFDQuery;
    qryAlreadyExists: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvDoorAppliedMoldingsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datDoorAppliedMoldingsBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDoorAppliedMoldingsDEF: TfrmDoorAppliedMoldingsDEF;

implementation

uses udmCustomFinishes;

{$R *.dfm}

procedure TfrmDoorAppliedMoldingsDEF.acCancelExecute(Sender: TObject);
begin
  datDoorAppliedMoldings.Cancel;
end;

procedure TfrmDoorAppliedMoldingsDEF.acNewExecute(Sender: TObject);
begin
  if datDoorAppliedMoldings.State in [dsEdit, dsInsert] then datDoorAppliedMoldings.Post;
  datDoorAppliedMoldings.Append;
end;

procedure TfrmDoorAppliedMoldingsDEF.acPostExecute(Sender: TObject);
begin
  if datDoorAppliedMoldings.State in [dsEdit, dsInsert] then datDoorAppliedMoldings.Post;
  datDoorAppliedMoldings.Close;
  datDoorAppliedMoldings.Open;
end;

procedure TfrmDoorAppliedMoldingsDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datDoorAppliedMoldings.Active and (datDoorAppliedMoldings.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled
end;

function TfrmDoorAppliedMoldingsDEF.AlreadyExists(const aDescription: String): boolean;
begin
  Result := True;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Description').AsString := aDescription;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('RecordCount').AsInteger > 0;
  end;
end;

procedure TfrmDoorAppliedMoldingsDEF.datDoorAppliedMoldingsBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Applied Molding already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmDoorAppliedMoldingsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datDoorAppliedMoldings.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datDoorAppliedMoldings.Post
    else
      datDoorAppliedMoldings.Cancel;
  end;
end;

procedure TfrmDoorAppliedMoldingsDEF.FormShow(Sender: TObject);
begin
  datDoorAppliedMoldings.Close;
  datDoorAppliedMoldings.Open;
end;

procedure TfrmDoorAppliedMoldingsDEF.tvDoorAppliedMoldingsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
