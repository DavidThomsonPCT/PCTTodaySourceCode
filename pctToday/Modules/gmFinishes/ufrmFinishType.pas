unit ufrmFinishType;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, DB, DBClient,
  Provider, ActnList, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxTextEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, udmFinishes,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations, Vcl.AppEvnts, System.UITypes, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmFinishType = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    dsFinishType: TDataSource;
    pnlMain: TPanel;
    tvFinishType: TcxGridDBTableView;
    lvFinishType: TcxGridLevel;
    grdFinishType: TcxGrid;
    tvFinishTypeFinishTypeID: TcxGridDBColumn;
    tvFinishTypeDescription: TcxGridDBColumn;
    datFinishType: TFDQuery;
    qryAlreadyExists: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvFinishTypeCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datFinishTypeBeforePost(DataSet: TDataSet);
  private
    FdmFinishes: TdmFinishes;
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property dmFinishes: TdmFinishes read FdmFinishes write FdmFinishes;
  end;

var
  frmFinishType: TfrmFinishType;

implementation

{$R *.dfm}

procedure TfrmFinishType.acCancelExecute(Sender: TObject);
begin
  datFinishType.Cancel;
end;

procedure TfrmFinishType.acNewExecute(Sender: TObject);
begin
  if datFinishType.State in [dsEdit, dsInsert] then datFinishType.Post;
  datFinishType.Append;
end;

procedure TfrmFinishType.acPostExecute(Sender: TObject);
begin
  if datFinishType.State in [dsEdit, dsInsert] then datFinishType.Post;
  datFinishType.Close;
  datFinishType.Open;
end;

procedure TfrmFinishType.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datFinishType.Active and (datFinishType.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled
end;

function TfrmFinishType.AlreadyExists(const aDescription: String): boolean;
begin
  Result := True;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Description').AsString := aDescription;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('TypeCount').AsInteger > 0;
  end;
end;

procedure TfrmFinishType.datFinishTypeBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Wood Type already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmFinishType.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datFinishType.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datFinishType.Post
    else
      datFinishType.Cancel;
  end;
end;

procedure TfrmFinishType.FormShow(Sender: TObject);
begin
  datFinishType.Close;
  datFinishType.Open;
end;

procedure TfrmFinishType.tvFinishTypeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
