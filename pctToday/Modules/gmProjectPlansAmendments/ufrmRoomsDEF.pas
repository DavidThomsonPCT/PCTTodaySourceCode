unit ufrmRoomsDEF;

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
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxContainer, cxLabel,
  cxDBLookupComboBox, Vcl.StdCtrls, cxButtons;

type
  TfrmRoomsDEF = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    dsRooms: TDataSource;
    pnlMain: TPanel;
    tvProjectRooms: TcxGridDBTableView;
    lvProjectRooms: TcxGridLevel;
    grdProjectRooms: TcxGrid;
    tvProjectRoomsID: TcxGridDBColumn;
    tvProjectRoomsDescription: TcxGridDBColumn;
    datRooms: TFDQuery;
    qryAlreadyExists: TFDQuery;
    qryRoomTypes: TFDQuery;
    dsRoomTypes: TDataSource;
    tvProjectRoomsRoomTypeID: TcxGridDBColumn;
    btnRoomTypes: TcxButton;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvProjectRoomsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datRoomsBeforePost(DataSet: TDataSet);
    procedure btnRoomTypesClick(Sender: TObject);
  private
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRoomsDEF: TfrmRoomsDEF;

implementation

uses udmProjectPlansAmendments, ufrmRoomTypesDEF;

{$R *.dfm}

procedure TfrmRoomsDEF.acCancelExecute(Sender: TObject);
begin
  datRooms.Cancel;
end;

procedure TfrmRoomsDEF.acNewExecute(Sender: TObject);
begin
  if datRooms.State in [dsEdit, dsInsert] then datRooms.Post;
  datRooms.Append;
end;

procedure TfrmRoomsDEF.acPostExecute(Sender: TObject);
begin
  if datRooms.State in [dsEdit, dsInsert] then datRooms.Post;
  datRooms.Close;
  datRooms.Open;
end;

procedure TfrmRoomsDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datRooms.Active and (datRooms.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled
end;

function TfrmRoomsDEF.AlreadyExists(const aDescription: String): boolean;
begin
  Result := True;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('Description').AsString := aDescription;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result := qryAlreadyExists.FieldByName('RoomCount').AsInteger > 0;
  end;
end;

procedure TfrmRoomsDEF.btnRoomTypesClick(Sender: TObject);
var
  frmRoomTypesDEF : TfrmRoomTypesDEF;
begin
  frmRoomTypesDEF := TfrmRoomTypesDEF.Create(Self);
  try
    frmRoomTypesDEF.ShowModal;
  finally
    frmRoomTypesDEF.Release;
  end;
  qryRoomTypes.Close;
  qryRoomTypes.Open();

  datRooms.Close;
  datRooms.Open;
end;

procedure TfrmRoomsDEF.datRoomsBeforePost(DataSet: TDataSet);
begin
//  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
//  begin
//    MessageDlg('This Room Type already exists.', mtError, [mbOK], 0);
//    Abort;
//  end;
end;

procedure TfrmRoomsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datRooms.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datRooms.Post
    else
      datRooms.Cancel;
  end;
end;

procedure TfrmRoomsDEF.FormShow(Sender: TObject);
begin
  qryRoomTypes.Close;
  qryRoomTypes.Open();

  datRooms.Close;
  datRooms.Open;
end;

procedure TfrmRoomsDEF.tvProjectRoomsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
