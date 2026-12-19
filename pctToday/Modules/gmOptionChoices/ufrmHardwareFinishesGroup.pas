unit ufrmHardwareFinishesGroup;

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
  TfrmHardwareFinishesGroup = class(TForm)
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
    tvHardwareFinishesGroup: TcxGridDBTableView;
    lvHardwareFinishesGroup: TcxGridLevel;
    grdHardwareFinishesGroup: TcxGrid;
    dsHardwareFinishesGroup: TDataSource;
    tvHardwareFinishesGroupID: TcxGridDBColumn;
    tvHardwareFinishesGroupDescription: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    datHardwareFinishesGroup: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvHardwareFinishesGroupCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datHardwareFinishesGroupBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmHardwareFinishesGroup: TfrmHardwareFinishesGroup;

implementation

uses udmOptionChoices;

{$R *.dfm}

procedure TfrmHardwareFinishesGroup.acCancelExecute(Sender: TObject);
begin
  datHardwareFinishesGroup.Cancel;
end;

procedure TfrmHardwareFinishesGroup.acNewExecute(Sender: TObject);
begin
  if datHardwareFinishesGroup.State in [dsEdit, dsInsert] then datHardwareFinishesGroup.Post;
  datHardwareFinishesGroup.Append;
end;

procedure TfrmHardwareFinishesGroup.acPostExecute(Sender: TObject);
begin
  if datHardwareFinishesGroup.State in [dsEdit, dsInsert] then datHardwareFinishesGroup.Post;
  datHardwareFinishesGroup.Close;
  datHardwareFinishesGroup.Open;
end;

procedure TfrmHardwareFinishesGroup.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datHardwareFinishesGroup.Active and (datHardwareFinishesGroup.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled;
end;

function TfrmHardwareFinishesGroup.AlreadyExists(const aDescription: String): boolean;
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

procedure TfrmHardwareFinishesGroup.datHardwareFinishesGroupBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Hardware Finish already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmHardwareFinishesGroup.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datHardwareFinishesGroup.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datHardwareFinishesGroup.Post
    else
      datHardwareFinishesGroup.Cancel;
  end;
end;

procedure TfrmHardwareFinishesGroup.FormShow(Sender: TObject);
begin
  datHardwareFinishesGroup.Close;
  datHardwareFinishesGroup.Open;
end;

procedure TfrmHardwareFinishesGroup.tvHardwareFinishesGroupCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
