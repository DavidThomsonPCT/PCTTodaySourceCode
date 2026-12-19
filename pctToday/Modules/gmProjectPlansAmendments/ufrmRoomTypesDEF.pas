unit ufrmRoomTypesDEF;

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
  cxDBLookupComboBox;

type
  TfrmRoomTypesDEF = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    dsRoomTypes: TDataSource;
    pnlMain: TPanel;
    tvRoomTypes: TcxGridDBTableView;
    lvRoomTypes: TcxGridLevel;
    grdRoomTypes: TcxGrid;
    tvRoomTypesID: TcxGridDBColumn;
    tvRoomTypesDescription: TcxGridDBColumn;
    datRoomTypes: TFDQuery;
    qryAlreadyExists: TFDQuery;
    qryInstallRoomTypes: TFDQuery;
    dsInstallRoomTypes: TDataSource;
    tvRoomTypesInstallRoomTypeID: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure tvRoomTypesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure datRoomTypesBeforePost(DataSet: TDataSet);
  private
    function AlreadyExists(const aDescription: String): boolean;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmRoomTypesDEF: TfrmRoomTypesDEF;

implementation

uses udmProjectPlansAmendments;

{$R *.dfm}

procedure TfrmRoomTypesDEF.acCancelExecute(Sender: TObject);
begin
  datRoomTypes.Cancel;
end;

procedure TfrmRoomTypesDEF.acNewExecute(Sender: TObject);
begin
  if datRoomTypes.State in [dsEdit, dsInsert] then datRoomTypes.Post;
  datRoomTypes.Append;
end;

procedure TfrmRoomTypesDEF.acPostExecute(Sender: TObject);
begin
  if datRoomTypes.State in [dsEdit, dsInsert] then datRoomTypes.Post;
  datRoomTypes.Close;
  datRoomTypes.Open;
end;

procedure TfrmRoomTypesDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acPost.Enabled := datRoomTypes.Active and (datRoomTypes.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acPost.Enabled
end;

function TfrmRoomTypesDEF.AlreadyExists(const aDescription: String): boolean;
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

procedure TfrmRoomTypesDEF.datRoomTypesBeforePost(DataSet: TDataSet);
begin
//  if AlreadyExists(DataSet.FieldByName('Description').AsString) then
//  begin
//    MessageDlg('This Room Type already exists.', mtError, [mbOK], 0);
//    Abort;
//  end;
end;

procedure TfrmRoomTypesDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datRoomTypes.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?',
            mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datRoomTypes.Post
    else
      datRoomTypes.Cancel;
  end;
end;

procedure TfrmRoomTypesDEF.FormShow(Sender: TObject);
begin
  qryInstallRoomTypes.Close;
  qryInstallRoomTypes.Open();

  datRoomTypes.Close;
  datRoomTypes.Open;
end;

procedure TfrmRoomTypesDEF.tvRoomTypesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
