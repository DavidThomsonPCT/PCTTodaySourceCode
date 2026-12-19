unit ufrmShowroomLocationsDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxCurrencyEdit, cxDBLookupComboBox, dxUIAClasses;

type
  TfrmShowroomLocationsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsLocations: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlShowroomLocations: TJvCaptionPanel;
    datLocations: TFDQuery;
    qryRooms: TFDQuery;
    qryWalls: TFDQuery;
    qrySections: TFDQuery;
    qrySlots: TFDQuery;
    dsRooms: TDataSource;
    dsWalls: TDataSource;
    dsSection: TDataSource;
    dsSlots: TDataSource;
    tvLocations: TcxGridDBTableView;
    lvLocations: TcxGridLevel;
    grdLocations: TcxGrid;
    tvLocationsID: TcxGridDBColumn;
    tvLocationsRoomID: TcxGridDBColumn;
    tvLocationsWallID: TcxGridDBColumn;
    tvLocationsSectionID: TcxGridDBColumn;
    tvLocationsSlotID: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datBeforePost(DataSet: TDataSet);
  private
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmShowroomLocationsDEF: TfrmShowroomLocationsDEF;

implementation

uses udmShowroomLocations;

{$R *.dfm}

procedure TfrmShowroomLocationsDEF.acCancelExecute(Sender: TObject);
begin
  datLocations.Cancel;
end;

procedure TfrmShowroomLocationsDEF.acNewExecute(Sender: TObject);
begin
  if datLocations.State in [dsEdit, dsInsert] then datLocations.Post;
  datLocations.Insert;
end;

procedure TfrmShowroomLocationsDEF.acSaveExecute(Sender: TObject);
begin
  if datLocations.State in [dsEdit, dsInsert] then datLocations.Post;
end;

procedure TfrmShowroomLocationsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datLocations.Active and (datLocations.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmShowroomLocationsDEF.datBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('ClosedDate').IsNull then
    DataSet.FieldByName('ClosedBy').Clear;
end;

procedure TfrmShowroomLocationsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datLocations.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datLocations.Post
    else
      datLocations.Cancel;
  end;
end;

procedure TfrmShowroomLocationsDEF.FormShow(Sender: TObject);
begin
  qryRooms.Close;
  qryRooms.Open();

  qryWalls.Close;
  qryWalls.Open();

  qrySections.Close;
  qrySections.Open();

  qrySlots.Close;
  qrySlots.Open();

  datLocations.Close;
  datLocations.Open;
end;

end.


