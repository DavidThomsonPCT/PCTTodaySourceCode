unit ufrmProjectRoomsDEF;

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
  cxDBLookupComboBox, cxCurrencyEdit;

type
  TfrmProjectRoomsDEF = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    dsProjectRooms: TDataSource;
    pnlMain: TPanel;
    tvProjectRooms: TcxGridDBTableView;
    lvProjectRooms: TcxGridLevel;
    grdProjectRooms: TcxGrid;
    tvProjectRoomsID: TcxGridDBColumn;
    tvProjectRoomsDescription: TcxGridDBColumn;
    datProjectRooms: TFDQuery;
    qryAlreadyExists: TFDQuery;
    qryCompanyRooms: TFDQuery;
    dsCompanyRooms: TDataSource;
    tvProjectRoomsCompanyRoomID: TcxGridDBColumn;
    tvProjectRoomsProjectID: TcxGridDBColumn;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    RoomTypes1: TMenuItem;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvProjectRoomsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datProjectRoomsBeforePost(DataSet: TDataSet);
    procedure datProjectRoomsNewRecord(DataSet: TDataSet);
    procedure RoomTypes1Click(Sender: TObject);
  private
    FProjectID: integer;
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
  end;

var
  frmProjectRoomsDEF: TfrmProjectRoomsDEF;

implementation

uses udmProjectPlansAmendments, ufrmRoomTypesDEF;

{$R *.dfm}

procedure TfrmProjectRoomsDEF.acCancelExecute(Sender: TObject);
begin
  datProjectRooms.Cancel;
end;

procedure TfrmProjectRoomsDEF.acNewExecute(Sender: TObject);
begin
  if datProjectRooms.State in [dsEdit, dsInsert] then datProjectRooms.Post;
  datProjectRooms.Append;
end;

procedure TfrmProjectRoomsDEF.acPostExecute(Sender: TObject);
begin
  if datProjectRooms.State in [dsEdit, dsInsert] then datProjectRooms.Post;
  datProjectRooms.Close;
  datProjectRooms.Open;
end;

procedure TfrmProjectRoomsDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datProjectRooms.Active and (datProjectRooms.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled
end;

function TfrmProjectRoomsDEF.AlreadyExists(const aDescription: String): boolean;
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

procedure TfrmProjectRoomsDEF.datProjectRoomsBeforePost(DataSet: TDataSet);
begin
//  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
//  begin
//    MessageDlg('This Room Type already exists.', mtError, [mbOK], 0);
//    Abort;
//  end;
end;

procedure TfrmProjectRoomsDEF.datProjectRoomsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ProjectID').AsInteger := FProjectID;
end;

procedure TfrmProjectRoomsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datProjectRooms.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datProjectRooms.Post
    else
      datProjectRooms.Cancel;
  end;
end;

procedure TfrmProjectRoomsDEF.FormShow(Sender: TObject);
begin
  qryCompanyRooms.Close;
  qryCompanyRooms.Open();

  datProjectRooms.Close;
  datProjectRooms.ParamByName('ProjectID').AsInteger := FProjectID;
  datProjectRooms.Open;
end;

procedure TfrmProjectRoomsDEF.RoomTypes1Click(Sender: TObject);
var
  frmRoomTypesDEF: TfrmRoomTypesDEF;
begin
  frmRoomTypesDEF := TfrmRoomTypesDEF.Create(Self);
  try
    frmRoomTypesDEF.ShowModal;
  finally
    frmRoomTypesDEF.Release;
  end;
end;

procedure TfrmProjectRoomsDEF.tvProjectRoomsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.


