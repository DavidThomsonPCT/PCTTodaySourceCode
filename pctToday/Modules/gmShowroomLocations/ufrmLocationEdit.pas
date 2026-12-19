unit ufrmLocationEdit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxCurrencyEdit, cxDBEdit, cxTextEdit, cxLabel, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, System.Actions, Vcl.ActnList,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, System.UITypes;

type
  TfrmLocationEdit = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlHotSpot: TJvCaptionPanel;
    datHotSpot: TFDQuery;
    dsHotSpot: TDataSource;
    qryLocations: TFDQuery;
    dsLocations: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    edtName: TcxDBTextEdit;
    edtX: TcxDBCurrencyEdit;
    edtY: TcxDBCurrencyEdit;
    edtWidth: TcxDBCurrencyEdit;
    edtHeight: TcxDBCurrencyEdit;
    tvLocations: TcxGridDBTableView;
    lvLocations: TcxGridLevel;
    grdLocations: TcxGrid;
    tvLocationsHotSpotID: TcxGridDBColumn;
    tvLocationsShowroomLocationID: TcxGridDBColumn;
    tvLocationsRoom: TcxGridDBColumn;
    tvLocationsWallDirection: TcxGridDBColumn;
    tvLocationsSection: TcxGridDBColumn;
    tvLocationsSlot: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FHotSpotID: integer;
    { Private declarations }
  public
    { Public declarations }
    constructor Create(aHotSpotID: Integer);
  end;

var
  frmLocationEdit: TfrmLocationEdit;

implementation

{$R *.dfm}

uses udmShowroomLocations;

procedure TfrmLocationEdit.acCancelExecute(Sender: TObject);
begin
  datHotSpot.Cancel;
end;

procedure TfrmLocationEdit.acSaveExecute(Sender: TObject);
begin
  if datHotSpot.State in [dsEdit, dsinsert] then datHotSpot.Post;
end;

procedure TfrmLocationEdit.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datHotSpot.Active and (datHotSpot.State in [dsEdit, dsinsert]));
  acCancel.Enabled := acSave.Enabled;
end;

constructor TfrmLocationEdit.Create(aHotSpotID: Integer);
begin
  inherited Create(Application);
  FHotSpotID := aHotSpotID;
end;

procedure TfrmLocationEdit.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datHotSpot.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datHotSpot.Post;
    end
    else
    begin
      datHotSpot.Cancel;
    end;
  end;
end;

procedure TfrmLocationEdit.FormShow(Sender: TObject);
begin
  datHotSpot.Close;
  datHotSpot.ParamByName('HotSpotID').AsInteger := FHotSpotID;
  datHotSpot.Open();

  qryLocations.Close;
  qryLocations.ParamByName('HotSpotID').AsInteger := FHotSpotID;
  qryLocations.Open();
end;

end.
