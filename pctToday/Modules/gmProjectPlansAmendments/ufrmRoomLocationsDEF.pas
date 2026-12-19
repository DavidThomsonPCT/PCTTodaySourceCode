unit ufrmRoomLocationsDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ComCtrls, ToolWin, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, JvExControls, JvGradient, DB, DBClient,
  Provider, ActnList, ADODB, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxTextEdit, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, System.UITypes,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations, Vcl.AppEvnts, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxContainer, cxLabel;

type
  TfrmRoomLocationsDEF = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    dsRoomLocations: TDataSource;
    pnlMain: TPanel;
    tvRoomLocations: TcxGridDBTableView;
    lvRoomLocations: TcxGridLevel;
    grdRoomLocations: TcxGrid;
    tvRoomLocationsID: TcxGridDBColumn;
    tvRoomLocationsDescription: TcxGridDBColumn;
    datRoomLocations: TFDQuery;
    qryAlreadyExists: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvRoomLocationsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datRoomLocationsBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRoomLocationsDEF: TfrmRoomLocationsDEF;

implementation

uses udmProjectPlansAmendments;

{$R *.dfm}

procedure TfrmRoomLocationsDEF.acCancelExecute(Sender: TObject);
begin
  datRoomLocations.Cancel;
end;

procedure TfrmRoomLocationsDEF.acNewExecute(Sender: TObject);
begin
  if datRoomLocations.State in [dsEdit, dsInsert] then datRoomLocations.Post;
  datRoomLocations.Append;
end;

procedure TfrmRoomLocationsDEF.acPostExecute(Sender: TObject);
begin
  if datRoomLocations.State in [dsEdit, dsInsert] then datRoomLocations.Post;
  datRoomLocations.Close;
  datRoomLocations.Open;
end;

procedure TfrmRoomLocationsDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datRoomLocations.Active and (datRoomLocations.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled
end;

function TfrmRoomLocationsDEF.AlreadyExists(const aDescription: String): boolean;
begin
  Result := True;
  qryAlreadyExists.CLose;
  qryAlreadyExists.ParamByName('Description').AsString := aDescription;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('RoomCount').AsInteger > 0;
  end;
end;

procedure TfrmRoomLocationsDEF.datRoomLocationsBeforePost(DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
  begin
    MessageDlg('This Room Location already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmRoomLocationsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datRoomLocations.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datRoomLocations.Post
    else
      datRoomLocations.Cancel;
  end;
end;

procedure TfrmRoomLocationsDEF.FormShow(Sender: TObject);
begin
  datRoomLocations.Close;
  datRoomLocations.Open;
end;

procedure TfrmRoomLocationsDEF.tvRoomLocationsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
