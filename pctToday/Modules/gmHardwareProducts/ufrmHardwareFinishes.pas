unit ufrmHardwareFinishes;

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
  TfrmHardwareFinishes = class(TForm)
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
    tvFinishes: TcxGridDBTableView;
    lvFinishes: TcxGridLevel;
    grdFinishes: TcxGrid;
    dsFinishes: TDataSource;
    tvFinishesID: TcxGridDBColumn;
    tvFinishesDescription: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    datFinishes: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvFinishesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datFinishesBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmHardwareFinishes: TfrmHardwareFinishes;

implementation

uses udmHardwareProducts;

{$R *.dfm}

procedure TfrmHardwareFinishes.acCancelExecute(Sender: TObject);
begin
  datFinishes.Cancel;
end;

procedure TfrmHardwareFinishes.acNewExecute(Sender: TObject);
begin
  if datFinishes.State in [dsEdit, dsInsert] then datFinishes.Post;
  datFinishes.Append;
end;

procedure TfrmHardwareFinishes.acPostExecute(Sender: TObject);
begin
  if datFinishes.State in [dsEdit, dsInsert] then datFinishes.Post;
  datFinishes.Close;
  datFinishes.Open;
end;

procedure TfrmHardwareFinishes.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datFinishes.Active and (datFinishes.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmHardwareFinishes.AlreadyExists(const aDescription: String): boolean;
begin
  Result := True;
  qryAlreadyExists.CLose;
  qryAlreadyExists.ParamByName('Description').Value := aDescription;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmHardwareFinishes.datFinishesBeforePost(DataSet: TDataSet);
begin
//  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
//  begin
//    MessageDlg('This Hardware Finish already exists.', mtError, [mbOK], 0);
//    Abort;
//  end;
end;

procedure TfrmHardwareFinishes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datFinishes.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datFinishes.Post
    else
      datFinishes.Cancel;
  end;
end;

procedure TfrmHardwareFinishes.FormShow(Sender: TObject);
begin
  datFinishes.Close;
  datFinishes.Open();
end;

procedure TfrmHardwareFinishes.tvFinishesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
