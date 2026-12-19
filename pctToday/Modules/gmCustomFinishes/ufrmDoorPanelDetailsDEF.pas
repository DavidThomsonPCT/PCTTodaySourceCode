unit ufrmDoorPanelDetailsDEF;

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
  TfrmDoorPanelDetailsDEF = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    dsDoorPanelDetails: TDataSource;
    pnlMain: TPanel;
    tvDoorPanelDetails: TcxGridDBTableView;
    lvDoorPanelDetails: TcxGridLevel;
    grdDoorPanelDetails: TcxGrid;
    tvDoorPanelDetailsID: TcxGridDBColumn;
    tvDoorPanelDetailsDescription: TcxGridDBColumn;
    datDoorPanelDetails: TFDQuery;
    qryAlreadyExists: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvDoorPanelDetailsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datDoorPanelDetailsBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDoorPanelDetailsDEF: TfrmDoorPanelDetailsDEF;

implementation

uses udmCustomFinishes;

{$R *.dfm}

procedure TfrmDoorPanelDetailsDEF.acCancelExecute(Sender: TObject);
begin
  datDoorPanelDetails.Cancel;
end;

procedure TfrmDoorPanelDetailsDEF.acNewExecute(Sender: TObject);
begin
  if datDoorPanelDetails.State in [dsEdit, dsInsert] then datDoorPanelDetails.Post;
  datDoorPanelDetails.Append;
end;

procedure TfrmDoorPanelDetailsDEF.acPostExecute(Sender: TObject);
begin
  if datDoorPanelDetails.State in [dsEdit, dsInsert] then datDoorPanelDetails.Post;
  datDoorPanelDetails.Close;
  datDoorPanelDetails.Open;
end;

procedure TfrmDoorPanelDetailsDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datDoorPanelDetails.Active and (datDoorPanelDetails.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled
end;

function TfrmDoorPanelDetailsDEF.AlreadyExists(const aDescription: String): boolean;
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

procedure TfrmDoorPanelDetailsDEF.datDoorPanelDetailsBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Panel Detail already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmDoorPanelDetailsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datDoorPanelDetails.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datDoorPanelDetails.Post
    else
      datDoorPanelDetails.Cancel;
  end;
end;

procedure TfrmDoorPanelDetailsDEF.FormShow(Sender: TObject);
begin
  datDoorPanelDetails.Close;
  datDoorPanelDetails.Open;
end;

procedure TfrmDoorPanelDetailsDEF.tvDoorPanelDetailsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
