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
  cxDBLookupComboBox, cxCurrencyEdit;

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
    tvHardwareFinishes: TcxGridDBTableView;
    lvHardwareFinishes: TcxGridLevel;
    grdHardwareFinishes: TcxGrid;
    dsHardwareFinishes: TDataSource;
    tvHardwareFinishesID: TcxGridDBColumn;
    tvHardwareFinishesDescription: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    datHardwareFinishes: TFDQuery;
    tvHardwareFinishesGroupID: TcxGridDBColumn;
    qryGroups: TFDQuery;
    dsGroups: TDataSource;
    tvHardwareFinishesUsedCount: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvHardwareFinishesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datHardwareFinishesBeforePost(DataSet: TDataSet);
    procedure tvHardwareFinishesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    function AlreadyExists(const aDescription: String; aGroupID: Integer): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmHardwareFinishes: TfrmHardwareFinishes;

implementation

uses udmOptionChoices;

{$R *.dfm}

procedure TfrmHardwareFinishes.acCancelExecute(Sender: TObject);
begin
  datHardwareFinishes.Cancel;
end;

procedure TfrmHardwareFinishes.acNewExecute(Sender: TObject);
begin
  if datHardwareFinishes.State in [dsEdit, dsInsert] then datHardwareFinishes.Post;
  datHardwareFinishes.Append;
end;

procedure TfrmHardwareFinishes.acPostExecute(Sender: TObject);
begin
  if datHardwareFinishes.State in [dsEdit, dsInsert] then datHardwareFinishes.Post;
  datHardwareFinishes.Close;
  datHardwareFinishes.Open;
end;

procedure TfrmHardwareFinishes.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datHardwareFinishes.Active and (datHardwareFinishes.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmHardwareFinishes.AlreadyExists(const aDescription: String;
  aGroupID: Integer): boolean;
begin
  Result := True;
  qryAlreadyExists.CLose;
  qryAlreadyExists.ParamByName('Description').AsString := aDescription;
  qryAlreadyExists.ParamByName('GroupID').AsInteger := aGroupID;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmHardwareFinishes.datHardwareFinishesBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString, DataSet.FieldByName('GroupID').AsInteger) then
  begin
    MessageDlg('This Hardware Finish / Group already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmHardwareFinishes.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datHardwareFinishes.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datHardwareFinishes.Post
    else
      datHardwareFinishes.Cancel;
  end;
end;

procedure TfrmHardwareFinishes.FormShow(Sender: TObject);
begin
  qryGroups.Close;
  qryGroups.Open();

  datHardwareFinishes.Close;
  datHardwareFinishes.Open;
end;

procedure TfrmHardwareFinishes.tvHardwareFinishesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmHardwareFinishes.tvHardwareFinishesEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := True;
  if AItem = tvHardwareFinishesUsedCount then AAllow := False;
end;

end.
