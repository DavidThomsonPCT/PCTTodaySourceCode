unit ufrmFinishesGroup;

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
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmFinishesGroup = class(TForm)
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
    tvFinishesGroup: TcxGridDBTableView;
    lvFinishesGroup: TcxGridLevel;
    grdFinishesGroup: TcxGrid;
    dsFinishesGroup: TDataSource;
    tvFinishesGroupID: TcxGridDBColumn;
    tvFinishesGroupDescription: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    datFinishesGroup: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvFinishesGroupCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datFinishesGroupBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmFinishesGroup: TfrmFinishesGroup;

implementation

uses udmOptionChoices;

{$R *.dfm}

procedure TfrmFinishesGroup.acCancelExecute(Sender: TObject);
begin
  datFinishesGroup.Cancel;
end;

procedure TfrmFinishesGroup.acNewExecute(Sender: TObject);
begin
  if datFinishesGroup.State in [dsEdit, dsInsert] then datFinishesGroup.Post;
  datFinishesGroup.Append;
end;

procedure TfrmFinishesGroup.acPostExecute(Sender: TObject);
begin
  if datFinishesGroup.State in [dsEdit, dsInsert] then datFinishesGroup.Post;
  datFinishesGroup.Close;
  datFinishesGroup.Open;
end;

procedure TfrmFinishesGroup.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datFinishesGroup.Active and (datFinishesGroup.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmFinishesGroup.AlreadyExists(const aDescription: String): boolean;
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

procedure TfrmFinishesGroup.datFinishesGroupBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Finish Group already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmFinishesGroup.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datFinishesGroup.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datFinishesGroup.Post
    else
      datFinishesGroup.Cancel;
  end;
end;

procedure TfrmFinishesGroup.FormShow(Sender: TObject);
begin
  datFinishesGroup.Close;
  datFinishesGroup.Open;
end;

procedure TfrmFinishesGroup.tvFinishesGroupCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
